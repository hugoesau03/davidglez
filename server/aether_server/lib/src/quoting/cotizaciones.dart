import 'package:cotizador/cotizador.dart' as cot;
import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';

/// Reglas de negocio de cotizaciones, compartidas por el panel del equipo
/// (QuoteEndpoint) y el portal del cliente (PortalEndpoint). Ver CLAUDE.md
/// sección 6.
///
/// Todo recibe el `tenantId` ya resuelto por quien llama (sesión o link del
/// portal) y filtra cada consulta por él. El servidor siempre recalcula con
/// `packages/cotizador`; nunca confía en un total del cliente (principio 3).
class Cotizaciones {
  const Cotizaciones();

  /// Precio en vivo, sin guardar nada.
  Future<QuoteResult> calcular(
    Session session,
    UuidValue tenantId,
    QuoteCalculationRequest request, {
    required bool veCostos,
  }) async {
    final (cotizacion, _) = await _cotizar(session, tenantId, request);
    return _ocultarCostosDeResultado(_aQuoteResult(cotizacion), veCostos);
  }

  /// Respuestas del cliente con la fecha, el tipo y el formulario del evento
  /// guardado, para que nadie esquive reglas de precio cambiándolos.
  QuoteCalculationRequest paraEvento(
    Event evento,
    QuoteCalculationRequest request, {
    bool permitirAjustesManuales = false,
  }) {
    if (evento.quoteFormId != null && evento.quoteFormId != request.formId) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El evento usa otro formulario de cotización.',
      );
    }
    // Los ajustes manuales solo los pone el planeador, nunca el cliente.
    return request.copyWith(
      eventDate: evento.date,
      eventType: evento.type,
      manualAdjustments: permitirAjustesManuales
          ? request.manualAdjustments
          : null,
    );
  }

  /// Guarda una nueva versión en `borrador` para el evento.
  Future<QuoteDetail> crear(
    Session session,
    Event evento,
    QuoteCalculationRequest request, {
    required Actor actor,
    required bool veCostos,
  }) async {
    final tenantId = evento.tenantId;
    // `crear` solo lo llama el equipo (o la aprobación de un cambio, que ya
    // viene sin ajustes del cliente): ahí sí se aceptan ajustes manuales.
    final solicitud = paraEvento(
      evento,
      request,
      permitirAjustesManuales: true,
    );
    final (cotizacion, ivaIncluido) = await _cotizar(
      session,
      tenantId,
      solicitud,
    );

    return session.db.transaction((tx) async {
      final ultima = await Quote.db.findFirstRow(
        session,
        where: (t) =>
            t.eventId.equals(evento.id!) & t.tenantId.equals(tenantId),
        orderByList: (t) => [t.version.desc()],
        transaction: tx,
      );

      final quote = await Quote.db.insertRow(
        session,
        _conTotales(
          Quote(
            tenantId: tenantId,
            eventId: evento.id!,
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
            manualAdjustments: solicitud.manualAdjustments,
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
        tenantId: tenantId,
        actor: actor,
        entity: 'quote',
        entityId: quote.id!,
        action: 'create',
        after: _resumen(quote),
        transaction: tx,
      );

      return ocultarCostos(
        QuoteDetail(quote: quote, lines: lineas, costsHidden: false),
        veCostos,
      );
    });
  }

  /// `borrador → enviada`. Recalcula con el catálogo de este momento y
  /// congela líneas y totales, para que el cliente acepte exactamente lo que
  /// vio (principio 8). Si el evento era prospecto, pasa a cotizado
  /// (ver CLAUDE.md sección 5).
  Future<QuoteDetail> enviar(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId, {
    required Actor actor,
    required bool veCostos,
  }) async {
    return session.db.transaction((tx) async {
      final quote = await _bloquear(session, tenantId, quoteId, tx);
      _validarTransicion(quote.status, EstadoCotizacion.enviada);

      final (cotizacion, _) = await _cotizar(
        session,
        tenantId,
        _solicitudDe(quote),
      );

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
        actor: actor,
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
          actor: actor,
          entity: 'event',
          entityId: evento.id!,
          action: 'status_change',
          before: {'status': evento.status.name},
          after: {'status': EstadoEvento.cotizado.name},
          transaction: tx,
        );
      }

      return ocultarCostos(
        QuoteDetail(quote: enviada, lines: lineas, costsHidden: false),
        veCostos,
      );
    });
  }

  /// `enviada → aceptada` o `enviada → rechazada`. No recalcula: los precios
  /// ya se congelaron al enviar. Con [eventId], la cotización además debe
  /// pertenecer a ese evento (lo usa el portal del cliente).
  Future<QuoteDetail> resolver(
    Session session,
    UuidValue tenantId,
    UuidValue quoteId,
    EstadoCotizacion nuevoEstado, {
    required Actor actor,
    required bool veCostos,
    UuidValue? eventId,
  }) async {
    assert(
      nuevoEstado == EstadoCotizacion.aceptada ||
          nuevoEstado == EstadoCotizacion.rechazada,
    );
    return session.db.transaction((tx) async {
      final quote = await _bloquear(session, tenantId, quoteId, tx);
      if (eventId != null && quote.eventId != eventId) {
        throw AetherException(
          code: 'not_found',
          message: 'La cotización no existe.',
        );
      }
      _validarTransicion(quote.status, nuevoEstado);

      final ahora = DateTime.now().toUtc();
      final actualizada = await Quote.db.updateRow(
        session,
        quote.copyWith(
          status: nuevoEstado,
          acceptedAt: nuevoEstado == EstadoCotizacion.aceptada
              ? ahora
              : quote.acceptedAt,
          updatedAt: ahora,
        ),
        transaction: tx,
      );

      await registrarAuditoria(
        session,
        tenantId: tenantId,
        actor: actor,
        entity: 'quote',
        entityId: quote.id!,
        action: 'status_change',
        before: {'status': quote.status.name},
        after: {'status': actualizada.status.name},
        transaction: tx,
      );

      final lineas = await QuoteLine.db.find(
        session,
        where: (t) => t.quoteId.equals(quote.id!) & t.tenantId.equals(tenantId),
        transaction: tx,
      );
      return ocultarCostos(
        QuoteDetail(quote: actualizada, lines: lineas, costsHidden: false),
        veCostos,
      );
    });
  }

  /// Última versión enviada o aceptada del evento, para el portal.
  Future<QuoteDetail?> visibleParaCliente(Session session, Event evento) async {
    final quote = await Quote.db.findFirstRow(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId) &
          t.status.inSet({EstadoCotizacion.enviada, EstadoCotizacion.aceptada}),
      orderByList: (t) => [t.version.desc()],
    );
    if (quote == null) return null;
    final lineas = await QuoteLine.db.find(
      session,
      where: (t) =>
          t.quoteId.equals(quote.id!) & t.tenantId.equals(evento.tenantId),
    );
    return ocultarCostos(
      QuoteDetail(quote: quote, lines: lineas, costsHidden: false),
      false,
    );
  }

  /// Pone los costos en 0 para quien no puede verlos (coordinadores y
  /// clientes, ver CLAUDE.md secciones 4 y 13).
  QuoteDetail ocultarCostos(QuoteDetail detalle, bool veCostos) {
    if (veCostos) return detalle;
    return QuoteDetail(
      quote: detalle.quote.copyWith(estimatedCost: 0),
      lines: [
        for (final l in detalle.lines) l.copyWith(unitCost: 0, totalCost: 0),
      ],
      costsHidden: true,
    );
  }

  QuoteResult _ocultarCostosDeResultado(QuoteResult resultado, bool veCostos) {
    if (veCostos) return resultado;
    return resultado.copyWith(
      estimatedCost: 0,
      lines: [
        for (final l in resultado.lines) l.copyWith(unitCost: 0, totalCost: 0),
      ],
      costsHidden: true,
    );
  }

  Future<(cot.Cotizacion, bool)> _cotizar(
    Session session,
    UuidValue tenantId,
    QuoteCalculationRequest request,
  ) async {
    final tenant = await Tenant.db.findById(session, tenantId);
    if (tenant == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El planeador no existe.',
      );
    }

    final form = await QuoteForm.db.findFirstRow(
      session,
      where: (t) => t.id.equals(request.formId) & t.tenantId.equals(tenantId),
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

    final categorias = await _cargarCategorias(session, tenantId, form.id!);
    _validarMaximos(categorias, request);

    final reglasDb = await PricingRule.db.find(
      session,
      where: (t) => t.tenantId.equals(tenantId) & t.active.equals(true),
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
      ajustesManuales: [
        for (final a
            in request.manualAdjustments ?? const <QuoteResultAdjustment>[])
          cot.Ajuste(nombre: a.name, importe: a.amount),
      ],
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
            message: 'La cantidad elegida no está permitida (máximo $maximo).',
          );
        }
      }
    }
  }

  Future<Quote> _bloquear(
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

  QuoteCalculationRequest _solicitudDe(Quote quote) => QuoteCalculationRequest(
    formId: quote.formId,
    eventDate: quote.eventDate,
    eventType: quote.eventType,
    guests: quote.guests,
    selectedCategoryIds: quote.selectedCategoryIds,
    singleAnswers: quote.singleAnswers,
    multipleAnswers: quote.multipleAnswers,
    quantityAnswers: quote.quantityAnswers,
    ivaIncluido: quote.ivaIncluido,
    manualAdjustments: quote.manualAdjustments,
  );

  Quote _conTotales(Quote quote, cot.Cotizacion c) => quote.copyWith(
    adjustments: [
      for (final a in c.ajustes)
        QuoteResultAdjustment(name: a.nombre, amount: a.importe),
    ],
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
    adjustments: [
      for (final a in c.ajustes)
        QuoteResultAdjustment(name: a.nombre, amount: a.importe),
    ],
    subtotal: c.subtotal,
    base: c.base,
    iva: c.iva,
    total: c.total,
    estimatedCost: c.costoEstimado,
    tables: c.mesas,
    tableCapacity: c.capacidadMesa,
    costsHidden: false,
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
