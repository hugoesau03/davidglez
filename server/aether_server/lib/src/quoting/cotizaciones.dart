import 'package:cotizador/cotizador.dart' as cot;
import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';
import 'formulario_arbol.dart';
import 'fotos_opcion.dart';

/// Reglas de negocio de cotizaciones, compartidas por el panel del equipo
/// (QuoteEndpoint) y el portal del cliente (PortalEndpoint). Ver CLAUDE.md
/// sección 6.
///
/// Todo recibe el `tenantId` ya resuelto por quien llama (sesión o link del
/// portal) y filtra cada consulta por él. El servidor siempre recalcula con
/// `packages/cotizador`; nunca confía en un total del cliente (principio 3).
class Cotizaciones {
  const Cotizaciones();

  Future<T> _transaccion<T>(
    Session session,
    Transaction? tx,
    Future<T> Function(Transaction) operacion,
  ) => tx == null ? session.db.transaction(operacion) : operacion(tx);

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
    // Los ajustes manuales solo los pone el planeador, nunca el cliente.
    return request.copyWith(
      eventId: evento.id,
      formId: evento.quoteFormId,
      eventDate: evento.date,
      eventType: evento.type,
      offeredAmounts: permitirAjustesManuales ? request.offeredAmounts : null,
      ivaIncluido: permitirAjustesManuales ? request.ivaIncluido : null,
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
    Transaction? transaction,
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

    return _transaccion(session, transaction, (tx) async {
      await Event.db.findById(
        session,
        evento.id!,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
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
            customizationNotes: solicitud.customizationNotes,
            inspirationPhotos: solicitud.inspirationPhotos,
            customerBudgets: solicitud.customerBudgets,
            offeredAmounts: solicitud.offeredAmounts,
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
    Transaction? transaction,
    required Actor actor,
    required bool veCostos,
    bool avisarCliente = false,
  }) async {
    return _transaccion(session, transaction, (tx) async {
      final quote = await _bloquear(session, tenantId, quoteId, tx);
      if (quote.status != EstadoCotizacion.borrador) {
        throw AetherException(
          code: 'invalid_transition',
          message: 'Solo se puede enviar una cotización en borrador.',
        );
      }

      final (cotizacion, _) = await _cotizar(
        session,
        tenantId,
        _solicitudDe(quote),
      );

      for (final linea in cotizacion.lineas.where((l) => l.pidePresupuesto)) {
        final precio = quote.offeredAmounts?[linea.opcionId];
        if (precio == null || precio <= 0 || precio > 2147483647) {
          throw AetherException(
            code: 'invalid_request',
            message:
                'Indica el precio de la oferta para ${linea.opcionNombre}.',
          );
        }
      }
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
      if (avisarCliente) {
        await Announcement.db.insertRow(
          session,
          Announcement(
            tenantId: tenantId,
            eventId: enviada.eventId,
            title: 'Nueva cotización',
            body:
                'Tu planeador te envió la versión ${enviada.version}. '
                'Puedes revisarla en la sección Cotización de tu portal.',
            createdByUserId: actor.userId,
            createdAt: ahora,
            updatedAt: ahora,
          ),
          transaction: tx,
        );
      }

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
        lockMode: LockMode.forUpdate,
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

  /// Cambia el estado sin recalcular los precios que se congelaron al enviar.
  /// Con [eventId], la cotización debe pertenecer al evento del portal.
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
          nuevoEstado == EstadoCotizacion.rechazada ||
          nuevoEstado == EstadoCotizacion.enviada,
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
      final reapertura = nuevoEstado == EstadoCotizacion.enviada;
      if (reapertura && quote.status == EstadoCotizacion.borrador) {
        throw AetherException(
          code: 'invalid_transition',
          message: 'Solo se puede reabrir una cotización vencida o rechazada.',
        );
      }

      final ahora = DateTime.now().toUtc();
      if (nuevoEstado == EstadoCotizacion.aceptada) {
        final posterior = await Quote.db.findFirstRow(
          session,
          where: (t) =>
              t.tenantId.equals(tenantId) &
              t.eventId.equals(quote.eventId) &
              (t.version > quote.version) &
              t.status.inSet({
                EstadoCotizacion.enviada,
                EstadoCotizacion.aceptada,
              }),
          transaction: tx,
        );
        if (posterior != null) {
          throw AetherException(
            code: 'invalid_transition',
            message: 'Revisa la versión más reciente antes de aceptar.',
          );
        }
        final solicitudes = await QuoteChangeRequest.db.find(
          session,
          where: (t) =>
              t.tenantId.equals(tenantId) &
              t.eventId.equals(quote.eventId) &
              t.status.equals(EstadoCambio.pendiente),
          transaction: tx,
        );
        for (final solicitud in solicitudes) {
          await QuoteChangeRequest.db.updateRow(
            session,
            solicitud.copyWith(
              status: EstadoCambio.reemplazado,
              resolvedAt: ahora,
              updatedAt: ahora,
            ),
            transaction: tx,
          );
        }
      }
      if (reapertura) await _reactivarEvento(session, quote, actor, ahora, tx);
      final actualizada = await Quote.db.updateRow(
        session,
        quote.copyWith(
          status: nuevoEstado,
          sentAt: reapertura ? ahora : quote.sentAt,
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
        action: reapertura ? 'reopen' : 'status_change',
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

  Future<void> _reactivarEvento(
    Session session,
    Quote quote,
    Actor actor,
    DateTime ahora,
    Transaction tx,
  ) async {
    final evento = await Event.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(quote.eventId) & t.tenantId.equals(quote.tenantId),
      transaction: tx,
      lockMode: LockMode.forUpdate,
    );
    final posteriores = await Quote.db.count(
      session,
      where: (t) =>
          t.eventId.equals(quote.eventId) &
          t.tenantId.equals(quote.tenantId) &
          (t.version > quote.version) &
          t.status.inSet({EstadoCotizacion.enviada, EstadoCotizacion.aceptada}),
      transaction: tx,
    );
    if (posteriores > 0) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Ya hay una versión posterior disponible para el cliente.',
      );
    }
    if (evento == null ||
        (evento.status != EstadoEvento.perdido &&
            evento.status != EstadoEvento.prospecto)) {
      return;
    }
    await Event.db.updateRow(
      session,
      evento.copyWith(status: EstadoEvento.cotizado, updatedAt: ahora),
      transaction: tx,
    );
    await registrarAuditoria(
      session,
      tenantId: quote.tenantId,
      actor: actor,
      entity: 'event',
      entityId: evento.id!,
      action: 'status_change',
      before: {'status': evento.status.name},
      after: {'status': EstadoEvento.cotizado.name},
      transaction: tx,
    );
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
      QuoteDetail(
        quote: quote,
        lines: lineas,
        costsHidden: false,
        optionPhotos: await fotosDeLineas(session, evento.tenantId, lineas),
      ),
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
      optionPhotos: detalle.optionPhotos,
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

    // Con evento: su plantilla o, si no tiene, los valores base. Sin evento
    // ("Probar como cliente"): la plantilla pedida.
    final eventoId = request.eventId;
    final evento = eventoId == null
        ? null
        : await Event.db.findFirstRow(
            session,
            where: (t) => t.id.equals(eventoId) & t.tenantId.equals(tenantId),
          );
    final formId = request.formId;
    final form = evento != null
        ? await formularioDelEvento(session, evento)
        : formId == null
        ? null
        : await QuoteForm.db.findFirstRow(
            session,
            where: (t) => t.id.equals(formId) & t.tenantId.equals(tenantId),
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

    // Lo que el planeador armó para el evento (o la plantilla).
    final categorias = await _cargarCategorias(
      session,
      form,
      evento == null ? null : await seleccionDelEvento(session, evento, form),
    );
    _validarMaximos(categorias, request);

    final reglasDb = await PricingRule.db.find(
      session,
      where: (t) => t.tenantId.equals(tenantId) & t.active.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    final ivaIncluido = request.ivaIncluido ?? tenant.ivaIncluido;
    final cotizacion = cot.cotizar(
      formulario: cot.FormularioCotizacion(
        id: form.id?.toString() ?? 'evento',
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
      importesOfertados: request.offeredAmounts ?? const {},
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
    );
    if (quote == null) {
      throw AetherException(
        code: 'not_found',
        message: 'La cotización no existe.',
      );
    }
    await Event.db.findById(
      session,
      quote.eventId,
      transaction: tx,
      lockMode: LockMode.forUpdate,
    );
    return (await Quote.db.findById(
      session,
      quoteId,
      transaction: tx,
      lockMode: LockMode.forUpdate,
    ))!;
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
    customizationNotes: quote.customizationNotes,
    inspirationPhotos: quote.inspirationPhotos,
    customerBudgets: quote.customerBudgets,
    offeredAmounts: quote.offeredAmounts,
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

  /// Las categorías del motor a partir de la plantilla (catálogo + lo que
  /// eligió el planeador, con lo fijo ya respondido).
  Future<List<cot.CategoriaCotizacion>> _cargarCategorias(
    Session session,
    QuoteForm form,
    List<SeleccionCampo>? items,
  ) async {
    final arbol = await construirFormularioCompleto(
      session,
      form,
      items: items,
    );
    return [
      for (final c in arbol.categories)
        if (c.category.active)
          cot.CategoriaCotizacion(
            id: c.category.id!.toString(),
            nombre: c.category.name,
            orden: c.category.orderIndex,
            campos: [
              for (final f in c.fields)
                cot.CampoCotizacion(
                  id: f.field.id!.toString(),
                  etiqueta: f.field.label,
                  tipo: _aTipoCampoCotizador(f.field.type),
                  rol: _aRolCampoCotizador(f.field.role),
                  orden: f.field.orderIndex,
                  opciones: f.options.map(_aOpcionCotizador).toList(),
                  fijo: respuestaFija(f),
                ),
            ],
          ),
    ];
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
        obligatoria: opcion.requiredInQuote,
        pidePresupuesto: opcion.acceptsBudget,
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
          acceptsBudget: l.pidePresupuesto,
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

/// La respuesta fija de un campo para el motor, o nulo si el cliente elige.
Object? respuestaFija(CampoCompleto f) {
  if (f.fixedSingle != null) return f.fixedSingle.toString();
  if (f.fixedMultiple != null) {
    return [for (final id in f.fixedMultiple!) id.toString()];
  }
  if (f.fixedQuantities != null) return Map<String, int>.of(f.fixedQuantities!);
  return null;
}

/// Si el evento ya tiene una cotización aceptada (habilita Invitados en el
/// portal del cliente).
Future<bool> tieneCotizacionAceptada(Session session, Event evento) async =>
    await Quote.db.count(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId) &
          t.status.equals(EstadoCotizacion.aceptada),
    ) >
    0;

/// Fotos de los productos de unas líneas de cotización (id → fotos), incluso
/// de los que ya se desactivaron en el catálogo.
Future<Map<String, List<String>>> fotosDeLineas(
  Session session,
  UuidValue tenantId,
  Iterable<QuoteLine> lineas,
) async {
  final ids = {for (final l in lineas) l.optionId};
  if (ids.isEmpty) return const {};
  final opciones = await QuoteOption.db.find(
    session,
    where: (t) => t.id.inSet(ids) & t.tenantId.equals(tenantId),
  );
  return {
    for (final o in opciones)
      if (fotosDeOpcion(o).isNotEmpty) o.id!.toString(): fotosDeOpcion(o),
  };
}
