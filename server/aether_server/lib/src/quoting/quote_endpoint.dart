import 'package:cotizador/cotizador.dart' as cot;
import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';

/// Cotizaciones por categoría (ver CLAUDE.md sección 6).
///
/// El servidor siempre recalcula a partir de `packages/cotizador`: nunca
/// confía en un total que llegue del cliente (principio 3). Toda consulta se
/// filtra por `tenantId`. Mientras no exista autenticación, el `tenantId`
/// llega en la petición; con auth saldrá de la sesión.
class QuoteEndpoint extends Endpoint {
  /// Precio en vivo, sin guardar nada.
  Future<QuoteResult> calcular(
    Session session,
    QuoteCalculationRequest request,
  ) async {
    final (cotizacion, _) = await _cotizar(session, request);
    return _aQuoteResult(cotizacion);
  }

  /// Guarda una nueva versión en `borrador` para el evento. La fecha y el
  /// tipo de evento salen del evento guardado, no del request, para que el
  /// cliente no pueda esquivar reglas de precio cambiándolos.
  Future<QuoteDetail> crear(
    Session session,
    UuidValue eventId,
    QuoteCalculationRequest request,
  ) async {
    final evento = await _eventoDelTenant(session, request.tenantId, eventId);
    if (evento.quoteFormId != null && evento.quoteFormId != request.formId) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El evento usa otro formulario de cotización.',
      );
    }

    final solicitud = request.copyWith(
      eventDate: evento.date,
      eventType: evento.type,
    );
    final (cotizacion, ivaIncluido) = await _cotizar(session, solicitud);

    return session.db.transaction((tx) async {
      final ultima = await Quote.db.findFirstRow(
        session,
        where: (t) =>
            t.eventId.equals(eventId) & t.tenantId.equals(request.tenantId),
        orderByList: (t) => [t.version.desc()],
        transaction: tx,
      );

      final quote = await Quote.db.insertRow(
        session,
        _conTotales(
          Quote(
            tenantId: request.tenantId,
            eventId: eventId,
            formId: solicitud.formId,
            version: (ultima?.version ?? 0) + 1,
            eventDate: solicitud.eventDate,
            eventType: solicitud.eventType,
            guests: solicitud.guests,
            selectedCategoryIds: solicitud.selectedCategoryIds,
            singleAnswers: solicitud.singleAnswers,
            multipleAnswers: solicitud.multipleAnswers,
            quantityAnswers: solicitud.quantityAnswers,
            ivaIncluido: ivaIncluido,
            adjustments: const [],
            subtotal: 0,
            base: 0,
            iva: 0,
            total: 0,
            estimatedCost: 0,
            tables: 0,
            tableCapacity: 0,
          ),
          cotizacion,
        ),
        transaction: tx,
      );

      final lineas = await QuoteLine.db.insert(
        session,
        _lineasDe(quote, cotizacion),
        transaction: tx,
      );

      await registrarAuditoria(
        session,
        tenantId: quote.tenantId,
        entity: 'quote',
        entityId: quote.id!,
        action: 'create',
        after: _resumen(quote),
        transaction: tx,
      );

      return QuoteDetail(quote: quote, lines: lineas);
    });
  }

  /// `borrador → enviada`. Recalcula con el catálogo de este momento y
  /// congela líneas y totales, para que el cliente acepte exactamente lo que
  /// vio (principio 8). Si el evento era prospecto, pasa a cotizado
  /// (ver CLAUDE.md sección 5).
  Future<QuoteDetail> enviar(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId,
  ) async {
    return session.db.transaction((tx) async {
      final quote = await _cotizacionDelTenant(session, tenantId, quoteId, tx);
      _validarTransicion(quote.status, EstadoCotizacion.enviada);

      final (cotizacion, _) = await _cotizar(session, _solicitudDe(quote));

      await QuoteLine.db.deleteWhere(
        session,
        where: (t) => t.quoteId.equals(quote.id!) & t.tenantId.equals(tenantId),
        transaction: tx,
      );

      final ahora = DateTime.now().toUtc();
      final enviada = await Quote.db.updateRow(
        session,
        _conTotales(quote, cotizacion).copyWith(
          status: EstadoCotizacion.enviada,
          sentAt: ahora,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      final lineas = await QuoteLine.db.insert(
        session,
        _lineasDe(enviada, cotizacion),
        transaction: tx,
      );

      await registrarAuditoria(
        session,
        tenantId: tenantId,
        entity: 'quote',
        entityId: quote.id!,
        action: 'send_and_freeze',
        before: _resumen(quote),
        after: _resumen(enviada),
        transaction: tx,
      );

      final evento = await Event.db.findFirstRow(
        session,
        where: (t) => t.id.equals(quote.eventId) & t.tenantId.equals(tenantId),
        transaction: tx,
      );
      if (evento != null && evento.status == EstadoEvento.prospecto) {
        await Event.db.updateRow(
          session,
          evento.copyWith(status: EstadoEvento.cotizado, updatedAt: ahora),
          transaction: tx,
        );
        await registrarAuditoria(
          session,
          tenantId: tenantId,
          entity: 'event',
          entityId: evento.id!,
          action: 'status_change',
          before: {'status': evento.status.name},
          after: {'status': EstadoEvento.cotizado.name},
          transaction: tx,
        );
      }

      return QuoteDetail(quote: enviada, lines: lineas);
    });
  }

  /// `enviada → aceptada`. No recalcula: los precios ya se congelaron al
  /// enviar.
  Future<QuoteDetail> aceptar(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId,
  ) async {
    return session.db.transaction((tx) async {
      final quote = await _cotizacionDelTenant(session, tenantId, quoteId, tx);
      _validarTransicion(quote.status, EstadoCotizacion.aceptada);

      final ahora = DateTime.now().toUtc();
      final aceptada = await Quote.db.updateRow(
        session,
        quote.copyWith(
          status: EstadoCotizacion.aceptada,
          acceptedAt: ahora,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      await _auditarCambioDeEstado(session, quote, aceptada, tx);

      return QuoteDetail(
        quote: aceptada,
        lines: await _lineasGuardadas(session, aceptada, tx),
      );
    });
  }

  /// `enviada → rechazada`.
  Future<QuoteDetail> rechazar(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId,
  ) async {
    return session.db.transaction((tx) async {
      final quote = await _cotizacionDelTenant(session, tenantId, quoteId, tx);
      _validarTransicion(quote.status, EstadoCotizacion.rechazada);

      final rechazada = await Quote.db.updateRow(
        session,
        quote.copyWith(
          status: EstadoCotizacion.rechazada,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditarCambioDeEstado(session, quote, rechazada, tx);

      return QuoteDetail(
        quote: rechazada,
        lines: await _lineasGuardadas(session, rechazada, tx),
      );
    });
  }

  Future<(cot.Cotizacion, bool)> _cotizar(
    Session session,
    QuoteCalculationRequest request,
  ) async {
    final tenant = await Tenant.db.findById(session, request.tenantId);
    if (tenant == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El planeador no existe.',
      );
    }

    final form = await QuoteForm.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(request.formId) & t.tenantId.equals(request.tenantId),
    );
    if (form == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El formulario de cotización no existe.',
      );
    }
    if (request.guests < form.guestsMin || request.guests > form.guestsMax) {
      throw AetherException(
        code: 'invalid_request',
        message:
            'El número de invitados debe estar entre ${form.guestsMin} y ${form.guestsMax}.',
      );
    }

    final categorias = await _cargarCategorias(
      session,
      request.tenantId,
      form.id!,
    );
    _validarMaximos(categorias, request);

    final reglasDb = await PricingRule.db.find(
      session,
      where: (t) => t.tenantId.equals(request.tenantId) & t.active.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    final ivaIncluido = request.ivaIncluido ?? tenant.ivaIncluido;
    final cotizacion = cot.cotizar(
      formulario: cot.FormularioCotizacion(
        id: form.id!.toString(),
        invitados: cot.CampoInvitados(
          etiqueta: form.guestsLabel,
          minimo: form.guestsMin,
          maximo: form.guestsMax,
          paso: form.guestsStep,
        ),
        categorias: categorias,
      ),
      respuestas: _construirRespuestas(request),
      fechaEvento: request.eventDate,
      tipoEvento: request.eventType,
      reglas: reglasDb.map(_aReglaCotizador).toList(),
      ivaIncluido: ivaIncluido,
    );
    return (cotizacion, ivaIncluido);
  }

  void _validarMaximos(
    List<cot.CategoriaCotizacion> categorias,
    QuoteCalculationRequest request,
  ) {
    final maximos = <String, int>{
      for (final categoria in categorias)
        for (final campo in categoria.campos)
          for (final opcion in campo.opciones)
            if (opcion.maximo != null) opcion.id: opcion.maximo!,
    };
    for (final cantidades in request.quantityAnswers.values) {
      for (final MapEntry(key: opcionId, value: cantidad)
          in cantidades.entries) {
        final maximo = maximos[opcionId];
        if (cantidad < 0 || (maximo != null && cantidad > maximo)) {
          throw AetherException(
            code: 'invalid_request',
            message:
                'La cantidad elegida excede el máximo permitido ($maximo).',
          );
        }
      }
    }
  }

  Future<Event> _eventoDelTenant(
    Session session,
    UuidValue tenantId,
    UuidValue eventId,
  ) async {
    final evento = await Event.db.findFirstRow(
      session,
      where: (t) => t.id.equals(eventId) & t.tenantId.equals(tenantId),
    );
    if (evento == null) {
      throw AetherException(code: 'not_found', message: 'El evento no existe.');
    }
    return evento;
  }

  Future<Quote> _cotizacionDelTenant(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId,
    Transaction tx,
  ) async {
    final quote = await Quote.db.findFirstRow(
      session,
      where: (t) => t.id.equals(quoteId) & t.tenantId.equals(tenantId),
      transaction: tx,
      lockMode: LockMode.forUpdate,
    );
    if (quote == null) {
      throw AetherException(
        code: 'not_found',
        message: 'La cotización no existe.',
      );
    }
    return quote;
  }

  void _validarTransicion(EstadoCotizacion desde, EstadoCotizacion hacia) {
    final permitida = dom.puedeCambiarCotizacion(
      dom.EstadoCotizacion.values.byName(desde.name),
      dom.EstadoCotizacion.values.byName(hacia.name),
    );
    if (!permitida) {
      throw AetherException(
        code: 'invalid_transition',
        message:
            'Una cotización en "${desde.name}" no puede pasar a "${hacia.name}".',
      );
    }
  }

  Future<void> _auditarCambioDeEstado(
    Session session,
    Quote antes,
    Quote despues,
    Transaction tx,
  ) {
    return registrarAuditoria(
      session,
      tenantId: antes.tenantId,
      entity: 'quote',
      entityId: antes.id!,
      action: 'status_change',
      before: {'status': antes.status.name},
      after: {'status': despues.status.name},
      transaction: tx,
    );
  }

  Future<List<QuoteLine>> _lineasGuardadas(
    Session session,
    Quote quote,
    Transaction tx,
  ) {
    return QuoteLine.db.find(
      session,
      where: (t) =>
          t.quoteId.equals(quote.id!) & t.tenantId.equals(quote.tenantId),
      transaction: tx,
    );
  }

  QuoteCalculationRequest _solicitudDe(Quote quote) => QuoteCalculationRequest(
    tenantId: quote.tenantId,
    formId: quote.formId,
    eventDate: quote.eventDate,
    eventType: quote.eventType,
    guests: quote.guests,
    selectedCategoryIds: quote.selectedCategoryIds,
    singleAnswers: quote.singleAnswers,
    multipleAnswers: quote.multipleAnswers,
    quantityAnswers: quote.quantityAnswers,
    ivaIncluido: quote.ivaIncluido,
  );

  Quote _conTotales(Quote quote, cot.Cotizacion c) => quote.copyWith(
    adjustments: c.ajustes
        .map((a) => QuoteResultAdjustment(name: a.nombre, amount: a.importe))
        .toList(),
    subtotal: c.subtotal,
    base: c.base,
    iva: c.iva,
    total: c.total,
    estimatedCost: c.costoEstimado,
    tables: c.mesas,
    tableCapacity: c.capacidadMesa,
  );

  List<QuoteLine> _lineasDe(Quote quote, cot.Cotizacion c) => [
    for (final l in c.lineas)
      QuoteLine(
        tenantId: quote.tenantId,
        quoteId: quote.id!,
        categoryId: UuidValue.fromString(l.categoriaId),
        categoryName: l.categoriaNombre,
        fieldId: UuidValue.fromString(l.campoId),
        fieldLabel: l.campoEtiqueta,
        optionId: UuidValue.fromString(l.opcionId),
        optionName: l.opcionNombre,
        unit: _aUnidadCobroProtocolo(l.unidad),
        quantity: l.cantidad,
        unitPrice: l.precioUnitario,
        amount: l.importe,
        unitCost: l.costoUnitario,
        totalCost: l.costoTotal,
        inventoryItemId: l.inventoryItemId == null
            ? null
            : UuidValue.fromString(l.inventoryItemId!),
      ),
  ];

  Map<String, Object?> _resumen(Quote q) => {
    'version': q.version,
    'status': q.status.name,
    'subtotal': q.subtotal,
    'total': q.total,
  };

  Future<List<cot.CategoriaCotizacion>> _cargarCategorias(
    Session session,
    UuidValue tenantId,
    UuidValue formId,
  ) async {
    final categoriasDb = await QuoteCategory.db.find(
      session,
      where: (t) =>
          t.formId.equals(formId) &
          t.tenantId.equals(tenantId) &
          t.active.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    final categorias = <cot.CategoriaCotizacion>[];
    for (final categoria in categoriasDb) {
      final camposDb = await QuoteField.db.find(
        session,
        where: (t) =>
            t.categoryId.equals(categoria.id!) & t.tenantId.equals(tenantId),
        orderBy: (t) => t.orderIndex,
      );

      final campos = <cot.CampoCotizacion>[];
      for (final campo in camposDb) {
        final opcionesDb = await QuoteOption.db.find(
          session,
          where: (t) =>
              t.fieldId.equals(campo.id!) & t.tenantId.equals(tenantId),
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

  cot.RespuestasCotizacion _construirRespuestas(
    QuoteCalculationRequest request,
  ) {
    final porCampo = <String, cot.RespuestaCampo>{
      for (final e in request.singleAnswers.entries) e.key: e.value.toString(),
      for (final e in request.multipleAnswers.entries)
        e.key: e.value.map((id) => id.toString()).toList(),
      for (final e in request.quantityAnswers.entries)
        e.key: Map<String, int>.of(e.value),
    };

    return cot.RespuestasCotizacion(
      invitados: request.guests,
      categoriasSeleccionadas: request.selectedCategoryIds
          .map((id) => id.toString())
          .toSet(),
      porCampo: porCampo,
    );
  }

  cot.OpcionCotizacion _aOpcionCotizador(QuoteOption opcion) =>
      cot.OpcionCotizacion(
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

  cot.PricingRule _aReglaCotizador(PricingRule regla) => cot.PricingRule(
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

  QuoteResult _aQuoteResult(cot.Cotizacion c) => QuoteResult(
    lines: [
      for (final l in c.lineas)
        QuoteResultLine(
          categoryId: UuidValue.fromString(l.categoriaId),
          categoryName: l.categoriaNombre,
          fieldId: UuidValue.fromString(l.campoId),
          fieldLabel: l.campoEtiqueta,
          optionId: UuidValue.fromString(l.opcionId),
          optionName: l.opcionNombre,
          unit: _aUnidadCobroProtocolo(l.unidad),
          quantity: l.cantidad,
          unitPrice: l.precioUnitario,
          amount: l.importe,
          unitCost: l.costoUnitario,
          totalCost: l.costoTotal,
          inventoryItemId: l.inventoryItemId == null
              ? null
              : UuidValue.fromString(l.inventoryItemId!),
        ),
    ],
    groups: [
      for (final g in c.grupos)
        QuoteResultGroup(
          categoryId: UuidValue.fromString(g.categoriaId),
          name: g.nombre,
          subtotal: g.subtotal,
        ),
    ],
    adjustments: c.ajustes
        .map((a) => QuoteResultAdjustment(name: a.nombre, amount: a.importe))
        .toList(),
    subtotal: c.subtotal,
    base: c.base,
    iva: c.iva,
    total: c.total,
    estimatedCost: c.costoEstimado,
    tables: c.mesas,
    tableCapacity: c.capacidadMesa,
  );

  cot.TipoCampo _aTipoCampoCotizador(TipoCampo tipo) => switch (tipo) {
    TipoCampo.unica => cot.TipoCampo.unica,
    TipoCampo.multiple => cot.TipoCampo.multiple,
    TipoCampo.cantidad => cot.TipoCampo.cantidad,
  };

  cot.RolCampo _aRolCampoCotizador(RolCampo rol) => switch (rol) {
    RolCampo.ninguno => cot.RolCampo.ninguno,
    RolCampo.mesa => cot.RolCampo.mesa,
  };

  cot.UnidadCobro _aUnidadCobroCotizador(UnidadCobro unidad) =>
      switch (unidad) {
        UnidadCobro.fijo => cot.UnidadCobro.fijo,
        UnidadCobro.invitado => cot.UnidadCobro.invitado,
        UnidadCobro.mesa => cot.UnidadCobro.mesa,
        UnidadCobro.pieza => cot.UnidadCobro.pieza,
        UnidadCobro.hora => cot.UnidadCobro.hora,
      };

  UnidadCobro _aUnidadCobroProtocolo(cot.UnidadCobro unidad) =>
      switch (unidad) {
        cot.UnidadCobro.fijo => UnidadCobro.fijo,
        cot.UnidadCobro.invitado => UnidadCobro.invitado,
        cot.UnidadCobro.mesa => UnidadCobro.mesa,
        cot.UnidadCobro.pieza => UnidadCobro.pieza,
        cot.UnidadCobro.hora => UnidadCobro.hora,
      };

  cot.TipoPricingRule _aTipoPricingRuleCotizador(TipoPricingRule tipo) =>
      switch (tipo) {
        TipoPricingRule.recargoPorcentaje =>
          cot.TipoPricingRule.recargoPorcentaje,
        TipoPricingRule.descuentoPorcentaje =>
          cot.TipoPricingRule.descuentoPorcentaje,
        TipoPricingRule.descuentoFijo => cot.TipoPricingRule.descuentoFijo,
        TipoPricingRule.minimoCompra => cot.TipoPricingRule.minimoCompra,
      };
}
