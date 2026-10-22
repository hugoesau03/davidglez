import 'package:cotizador/cotizador.dart' as cot;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Calcula cotizaciones por categoría (ver CLAUDE.md sección 6).
///
/// El servidor siempre recalcula a partir de `packages/cotizador`: nunca
/// confía en un total que llegue del cliente (ver CLAUDE.md sección 1,
/// principio 3). Toda consulta se filtra por `tenantId`.
class QuoteEndpoint extends Endpoint {
  /// Calcula el precio oficial de una cotización para el [request].
  Future<QuoteResult> calcular(Session session, QuoteCalculationRequest request) async {
    final tenant = await Tenant.db.findFirstRow(
      session,
      where: (t) => t.id.equals(request.tenantId),
    );
    if (tenant == null) {
      throw Exception('Tenant ${request.tenantId} no existe.');
    }

    final form = await QuoteForm.db.findFirstRow(
      session,
      where: (t) => t.id.equals(request.formId) & t.tenantId.equals(request.tenantId),
    );
    if (form == null) {
      throw Exception('El formulario ${request.formId} no existe para este tenant.');
    }

    final categorias = await _cargarCategorias(session, request.tenantId, form.id!);

    final reglasDb = await PricingRule.db.find(
      session,
      where: (t) => t.tenantId.equals(request.tenantId) & t.active.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    final formulario = cot.FormularioCotizacion(
      id: form.id!.toString(),
      invitados: cot.CampoInvitados(
        etiqueta: form.guestsLabel,
        minimo: form.guestsMin,
        maximo: form.guestsMax,
        paso: form.guestsStep,
      ),
      categorias: categorias,
    );

    final respuestas = _construirRespuestas(request);

    final reglas = reglasDb.map(_aReglaCotizador).toList();

    final resultado = cot.cotizar(
      formulario: formulario,
      respuestas: respuestas,
      fechaEvento: request.eventDate,
      tipoEvento: request.eventType,
      reglas: reglas,
      ivaIncluido: request.ivaIncluido ?? tenant.ivaIncluido,
    );

    return _aQuoteResult(resultado);
  }

  Future<List<cot.CategoriaCotizacion>> _cargarCategorias(
    Session session,
    UuidValue tenantId,
    UuidValue formId,
  ) async {
    final categoriasDb = await QuoteCategory.db.find(
      session,
      where: (t) => t.formId.equals(formId) & t.tenantId.equals(tenantId) & t.active.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    final categorias = <cot.CategoriaCotizacion>[];
    for (final categoria in categoriasDb) {
      final camposDb = await QuoteField.db.find(
        session,
        where: (t) => t.categoryId.equals(categoria.id!) & t.tenantId.equals(tenantId),
        orderBy: (t) => t.orderIndex,
      );

      final campos = <cot.CampoCotizacion>[];
      for (final campo in camposDb) {
        final opcionesDb = await QuoteOption.db.find(
          session,
          where: (t) => t.fieldId.equals(campo.id!) & t.tenantId.equals(tenantId),
        );

        campos.add(
          cot.CampoCotizacion(
            id: campo.id!.toString(),
            etiqueta: campo.label,
            tipo: _aTipoCampoCotizador(campo.type),
            rol: _aRolCampoCotizador(campo.role),
            orden: campo.orderIndex,
            opciones: opcionesDb.map(_aOpcionCotizador).toList(),
          ),
        );
      }

      categorias.add(
        cot.CategoriaCotizacion(
          id: categoria.id!.toString(),
          nombre: categoria.name,
          orden: categoria.orderIndex,
          campos: campos,
        ),
      );
    }
    return categorias;
  }

  cot.RespuestasCotizacion _construirRespuestas(QuoteCalculationRequest request) {
    final porCampo = <String, cot.RespuestaCampo>{};

    for (final entry in request.singleAnswers.entries) {
      porCampo[entry.key] = entry.value.toString();
    }
    for (final entry in request.multipleAnswers.entries) {
      porCampo[entry.key] = entry.value.map((id) => id.toString()).toList();
    }
    for (final entry in request.quantityAnswers.entries) {
      porCampo[entry.key] = entry.value.map((opcionId, cantidad) => MapEntry(opcionId, cantidad));
    }

    return cot.RespuestasCotizacion(
      invitados: request.guests,
      categoriasSeleccionadas: request.selectedCategoryIds.map((id) => id.toString()).toSet(),
      porCampo: porCampo,
    );
  }

  cot.OpcionCotizacion _aOpcionCotizador(QuoteOption opcion) {
    return cot.OpcionCotizacion(
      id: opcion.id!.toString(),
      nombre: opcion.name,
      precio: opcion.price,
      costo: opcion.cost,
      unidad: _aUnidadCobroCotizador(opcion.unit),
      capacidad: opcion.capacity,
      inventoryItemId: opcion.inventoryItemId?.toString(),
      maximo: opcion.maxQuantity,
      activo: opcion.active,
    );
  }

  cot.PricingRule _aReglaCotizador(PricingRule regla) {
    return cot.PricingRule(
      id: regla.id!.toString(),
      nombre: regla.name,
      tipo: _aTipoPricingRuleCotizador(regla.type),
      orden: regla.orderIndex,
      valorPorcentaje: regla.percentageValue,
      valorFijo: regla.fixedValue,
      diasSemana: regla.weekdays?.toSet(),
      tiposEvento: regla.eventTypes?.toSet(),
      vigenciaInicio: regla.validFrom,
      vigenciaFin: regla.validUntil,
    );
  }

  QuoteResult _aQuoteResult(cot.Cotizacion resultado) {
    return QuoteResult(
      lines: resultado.lineas.map(_aQuoteResultLine).toList(),
      groups: resultado.grupos
          .map(
            (g) => QuoteResultGroup(
              categoryId: UuidValue.fromString(g.categoriaId),
              name: g.nombre,
              subtotal: g.subtotal,
            ),
          )
          .toList(),
      adjustments: resultado.ajustes
          .map((a) => QuoteResultAdjustment(name: a.nombre, amount: a.importe))
          .toList(),
      subtotal: resultado.subtotal,
      base: resultado.base,
      iva: resultado.iva,
      total: resultado.total,
      estimatedCost: resultado.costoEstimado,
      tables: resultado.mesas,
      tableCapacity: resultado.capacidadMesa,
    );
  }

  QuoteResultLine _aQuoteResultLine(cot.LineaCotizacion linea) {
    return QuoteResultLine(
      categoryId: UuidValue.fromString(linea.categoriaId),
      categoryName: linea.categoriaNombre,
      fieldId: UuidValue.fromString(linea.campoId),
      fieldLabel: linea.campoEtiqueta,
      optionId: UuidValue.fromString(linea.opcionId),
      optionName: linea.opcionNombre,
      unit: _aUnidadCobroProtocolo(linea.unidad),
      quantity: linea.cantidad,
      unitPrice: linea.precioUnitario,
      amount: linea.importe,
      unitCost: linea.costoUnitario,
      totalCost: linea.costoTotal,
      inventoryItemId: linea.inventoryItemId != null
          ? UuidValue.fromString(linea.inventoryItemId!)
          : null,
    );
  }

  cot.TipoCampo _aTipoCampoCotizador(TipoCampo tipo) => switch (tipo) {
    TipoCampo.unica => cot.TipoCampo.unica,
    TipoCampo.multiple => cot.TipoCampo.multiple,
    TipoCampo.cantidad => cot.TipoCampo.cantidad,
  };

  cot.RolCampo _aRolCampoCotizador(RolCampo rol) => switch (rol) {
    RolCampo.ninguno => cot.RolCampo.ninguno,
    RolCampo.mesa => cot.RolCampo.mesa,
  };

  cot.UnidadCobro _aUnidadCobroCotizador(UnidadCobro unidad) => switch (unidad) {
    UnidadCobro.fijo => cot.UnidadCobro.fijo,
    UnidadCobro.invitado => cot.UnidadCobro.invitado,
    UnidadCobro.mesa => cot.UnidadCobro.mesa,
    UnidadCobro.pieza => cot.UnidadCobro.pieza,
    UnidadCobro.hora => cot.UnidadCobro.hora,
  };

  UnidadCobro _aUnidadCobroProtocolo(cot.UnidadCobro unidad) => switch (unidad) {
    cot.UnidadCobro.fijo => UnidadCobro.fijo,
    cot.UnidadCobro.invitado => UnidadCobro.invitado,
    cot.UnidadCobro.mesa => UnidadCobro.mesa,
    cot.UnidadCobro.pieza => UnidadCobro.pieza,
    cot.UnidadCobro.hora => UnidadCobro.hora,
  };

  cot.TipoPricingRule _aTipoPricingRuleCotizador(TipoPricingRule tipo) => switch (tipo) {
    TipoPricingRule.recargoPorcentaje => cot.TipoPricingRule.recargoPorcentaje,
    TipoPricingRule.descuentoPorcentaje => cot.TipoPricingRule.descuentoPorcentaje,
    TipoPricingRule.descuentoFijo => cot.TipoPricingRule.descuentoFijo,
    TipoPricingRule.minimoCompra => cot.TipoPricingRule.minimoCompra,
  };
}
