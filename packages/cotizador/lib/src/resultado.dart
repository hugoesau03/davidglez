import 'models.dart';

class LineaCotizacion {
  const LineaCotizacion({
    required this.categoriaId,
    required this.categoriaNombre,
    required this.campoId,
    required this.campoEtiqueta,
    required this.opcionId,
    required this.opcionNombre,
    required this.unidad,
    required this.cantidad,
    required this.precioUnitario,
    required this.importe,
    required this.costoUnitario,
    required this.costoTotal,
    this.inventoryItemId,
    this.pidePresupuesto = false,
  });

  final String categoriaId;
  final String categoriaNombre;
  final String campoId;
  final String campoEtiqueta;
  final String opcionId;
  final String opcionNombre;
  final UnidadCobro unidad;
  final int cantidad;

  /// Centavos.
  final int precioUnitario;

  /// Centavos.
  final int importe;

  /// Centavos.
  final int costoUnitario;

  /// Centavos.
  final int costoTotal;
  final String? inventoryItemId;
  final bool pidePresupuesto;
}

class GrupoCategoria {
  const GrupoCategoria({
    required this.categoriaId,
    required this.nombre,
    required this.subtotal,
  });

  final String categoriaId;
  final String nombre;

  /// Centavos.
  final int subtotal;
}

class Ajuste {
  const Ajuste({required this.nombre, required this.importe});

  final String nombre;

  /// Centavos. Negativo para descuentos.
  final int importe;
}

class Cotizacion {
  const Cotizacion({
    required this.lineas,
    required this.grupos,
    required this.ajustes,
    required this.subtotal,
    required this.base,
    required this.iva,
    required this.total,
    required this.costoEstimado,
    required this.mesas,
    required this.capacidadMesa,
  });

  final List<LineaCotizacion> lineas;
  final List<GrupoCategoria> grupos;
  final List<Ajuste> ajustes;

  /// Suma de líneas antes de recargos, descuentos e IVA. Centavos.
  final int subtotal;

  /// Subtotal + ajustes, sin IVA. Centavos.
  final int base;

  /// Centavos.
  final int iva;

  /// Centavos.
  final int total;

  /// Centavos.
  final int costoEstimado;
  final int mesas;
  final int capacidadMesa;
}
