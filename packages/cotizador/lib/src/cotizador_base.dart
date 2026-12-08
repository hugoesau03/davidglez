import 'dart:math' as math;

import 'models.dart';
import 'pricing_rule.dart';
import 'resultado.dart';
import 'respuestas.dart';

const double _tasaIva = 0.16;
const int _capacidadMesaPorDefecto = 10;

/// Motor de cotización. Función pura: mismo input, mismo output.
///
/// Corre igual en la app (precio en vivo) y en el servidor (precio oficial,
/// que siempre recalcula y nunca confía en un total enviado por el cliente).
/// Ver CLAUDE.md sección 6.
Cotizacion cotizar({
  required FormularioCotizacion formulario,
  required RespuestasCotizacion respuestas,
  required DateTime fechaEvento,
  required String tipoEvento,
  required List<PricingRule> reglas,
  required bool ivaIncluido,
  Map<String, int> importesOfertados = const {},
  List<Ajuste> ajustesManuales = const [],
}) {
  final capacidadMesa = _capacidadMesaElegida(formulario, respuestas);
  final mesas = (respuestas.invitados / capacidadMesa).ceil();

  final lineas = <LineaCotizacion>[];
  final grupos = <GrupoCategoria>[];

  for (final categoria in formulario.categorias) {
    // Lo fijo del planeador siempre se cotiza, aunque el cliente no haya
    // elegido su categoría.
    final conFijos = categoria.campos.any(
      (c) => c.fijo != null || c.obligatorias.isNotEmpty,
    );
    if (!conFijos &&
        !respuestas.categoriasSeleccionadas.contains(categoria.id)) {
      continue;
    }
    final soloFijos = !respuestas.categoriasSeleccionadas.contains(
      categoria.id,
    );

    final lineasCategoria = <LineaCotizacion>[];
    for (final campo in categoria.campos) {
      lineasCategoria.addAll(
        _lineasDeCampo(
          categoria: categoria,
          campo: campo,
          respuestas: respuestas,
          mesas: mesas,
          incluirOpcionales: !soloFijos,
          importesOfertados: importesOfertados,
        ),
      );
    }

    lineas.addAll(lineasCategoria);
    grupos.add(
      GrupoCategoria(
        categoriaId: categoria.id,
        nombre: categoria.nombre,
        subtotal: _sumaImportes(lineasCategoria),
      ),
    );
  }

  final subtotal = _sumaImportes(lineas);
  final costoEstimado = lineas.fold<int>(0, (acc, l) => acc + l.costoTotal);

  final ajustes = <Ajuste>[];
  var acumulado = subtotal;
  final reglasAplicables =
      reglas
          .where(
            (r) => r.aplicaA(fechaEvento: fechaEvento, tipoEvento: tipoEvento),
          )
          .toList()
        ..sort((a, b) => a.orden.compareTo(b.orden));

  for (final regla in reglasAplicables) {
    final importeAjuste = switch (regla.tipo) {
      TipoPricingRule.recargoPorcentaje => _redondear(
        acumulado * (regla.valorPorcentaje ?? 0),
      ),
      TipoPricingRule.descuentoPorcentaje => -_redondear(
        acumulado * (regla.valorPorcentaje ?? 0),
      ),
      TipoPricingRule.descuentoFijo => -math.min(
        regla.valorFijo ?? 0,
        acumulado,
      ),
      TipoPricingRule.minimoCompra =>
        acumulado < (regla.valorFijo ?? 0)
            ? (regla.valorFijo ?? 0) - acumulado
            : 0,
    };

    if (importeAjuste == 0) continue;
    acumulado += importeAjuste;
    ajustes.add(Ajuste(nombre: regla.nombre, importe: importeAjuste));
  }

  // Ajustes que el planeador agrega a mano (líneas libres, descuentos con
  // motivo). Van después de las reglas y antes del IVA; un descuento nunca
  // deja el acumulado debajo de cero.
  for (final manual in ajustesManuales) {
    final importe = math.max(manual.importe, -acumulado);
    if (importe == 0) continue;
    acumulado += importe;
    ajustes.add(Ajuste(nombre: manual.nombre, importe: importe));
  }

  final int base;
  final int iva;
  final int total;
  if (ivaIncluido) {
    total = acumulado;
    base = _redondear(total / (1 + _tasaIva));
    iva = total - base;
  } else {
    base = acumulado;
    iva = _redondear(base * _tasaIva);
    total = base + iva;
  }

  return Cotizacion(
    lineas: lineas,
    grupos: grupos,
    ajustes: ajustes,
    subtotal: subtotal,
    base: base,
    iva: iva,
    total: total,
    costoEstimado: costoEstimado,
    mesas: mesas,
    capacidadMesa: capacidadMesa,
  );
}

int _capacidadMesaElegida(
  FormularioCotizacion formulario,
  RespuestasCotizacion respuestas,
) {
  for (final categoria in formulario.categorias) {
    for (final campo in categoria.campos) {
      if (campo.rol != RolCampo.mesa || campo.tipo != TipoCampo.unica) continue;
      final opcionId = _opcionUnica(campo, respuestas, incluirOpcionales: true);
      if (opcionId == null) continue;
      final opcion = campo.opcion(opcionId);
      if (opcion?.capacidad != null) return opcion!.capacidad!;
    }
  }
  return _capacidadMesaPorDefecto;
}

String? _opcionUnica(
  CampoCotizacion campo,
  RespuestasCotizacion respuestas, {
  required bool incluirOpcionales,
}) {
  final fija = campo.fijo;
  return campo.obligatorias.firstOrNull?.id ??
      (fija is String ? fija : null) ??
      (incluirOpcionales ? respuestas.respuestaUnica(campo.id) : null);
}

List<LineaCotizacion> _lineasDeCampo({
  required CategoriaCotizacion categoria,
  required CampoCotizacion campo,
  required RespuestasCotizacion respuestas,
  required int mesas,
  required Map<String, int> importesOfertados,
  required bool incluirOpcionales,
}) {
  // Si el planeador lo dejó fijo, cuenta su respuesta y no la del cliente.
  final fijo = campo.fijo;
  final r = fijo == null && incluirOpcionales
      ? respuestas
      : RespuestasCotizacion(
          invitados: respuestas.invitados,
          categoriasSeleccionadas: const {},
          porCampo: {campo.id: ?fijo},
        );
  final cantidades = r.respuestaCantidad(campo.id);
  final seleccionadas = switch (campo.tipo) {
    TipoCampo.unica => () {
      final id = _opcionUnica(
        campo,
        respuestas,
        incluirOpcionales: incluirOpcionales,
      );
      return id == null ? <String, int?>{} : {id: null};
    }(),
    TipoCampo.multiple => {
      for (final id in r.respuestaMultiple(campo.id)) id: null,
      for (final o in campo.obligatorias) o.id: null,
    },
    TipoCampo.cantidad => <String, int?>{
      ...cantidades,
      for (final o in campo.obligatorias)
        o.id: math.max(1, cantidades[o.id] ?? 0),
    },
  };

  final lineas = <LineaCotizacion>[];
  for (final entry in seleccionadas.entries) {
    final opcion = campo.opcion(entry.key);
    if (opcion == null || !opcion.activo) continue;
    if (opcion.precio == 0 && !opcion.obligatoria && !opcion.pidePresupuesto) {
      continue;
    }

    final cantidad = switch (opcion.unidad) {
      UnidadCobro.fijo => 1,
      UnidadCobro.invitado => respuestas.invitados,
      UnidadCobro.mesa => mesas,
      UnidadCobro.pieza || UnidadCobro.hora => entry.value ?? 1,
    };
    if (cantidad <= 0) continue;

    final importe = opcion.pidePresupuesto
        ? importesOfertados[opcion.id] ?? 0
        : opcion.precio * cantidad;
    lineas.add(
      LineaCotizacion(
        categoriaId: categoria.id,
        categoriaNombre: categoria.nombre,
        campoId: campo.id,
        campoEtiqueta: campo.etiqueta,
        opcionId: opcion.id,
        opcionNombre: opcion.nombre,
        unidad: opcion.unidad,
        cantidad: cantidad,
        pidePresupuesto: opcion.pidePresupuesto,
        precioUnitario: (importe / cantidad).round(),
        importe: importe,
        costoUnitario: opcion.costo,
        costoTotal: opcion.costo * cantidad,
        inventoryItemId: opcion.inventoryItemId,
      ),
    );
  }
  return lineas;
}

int _sumaImportes(List<LineaCotizacion> lineas) =>
    lineas.fold<int>(0, (acc, l) => acc + l.importe);

int _redondear(num valor) => valor.round();
