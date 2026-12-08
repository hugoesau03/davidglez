import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../portal/portal_tokens.dart';
import '../whatsapp/cola_whatsapp.dart';
import 'cotizaciones.dart';
import 'formulario_arbol.dart';

/// Cotizaciones desde el panel del planeador. Requiere sesión del equipo; el
/// tenant sale de la sesión. Los coordinadores solo operan sus eventos
/// asignados y no ven costos (ver CLAUDE.md sección 4).
class QuoteEndpoint extends Endpoint {
  static const _cotizaciones = Cotizaciones();

  @override
  bool get requireLogin => true;

  /// Precio en vivo, sin guardar nada. Con [QuoteCalculationRequest.eventId]
  /// usa lo que el planeador armó para ese evento.
  Future<QuoteResult> calcular(
    Session session,
    QuoteCalculationRequest request,
  ) async {
    final ctx = await requerirEquipo(session);
    final eventoId = request.eventId;
    final solicitud = eventoId == null
        ? request
        : _cotizaciones.paraEvento(
            await eventoOperable(session, ctx, eventoId),
            request,
            permitirAjustesManuales: true,
          );
    return _cotizaciones.calcular(
      session,
      ctx.tenantId,
      solicitud,
      veCostos: ctx.veCostos,
    );
  }

  /// Qué se cotiza en el evento: lo armado para él o su plantilla.
  Future<CotizacionDelEvento> armadoDelEvento(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    final form = await _plantilla(session, evento);
    final items = form == null
        ? evento.quoteItems ?? const <SeleccionCampo>[]
        : await seleccionDelEvento(session, evento, form);
    final rango = await formularioDelEvento(session, evento);
    return CotizacionDelEvento(
      formId: form?.id,
      items: ctx.veDinero ? items : [for (final i in items) _sinPrecios(i)],
      usesTemplate: evento.quoteItems == null,
      guestsMin: rango.guestsMin,
      guestsMax: rango.guestsMax,
      customGuests:
          evento.quoteGuestsMin != null || evento.quoteGuestsMax != null,
    );
  }

  /// Productos activos del catálogo para armar la cotización del evento.
  /// Sin costos; sin precios si el usuario no ve dinero.
  Future<List<CategoriaCompleta>> catalogoDelEvento(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    await eventoOperable(session, ctx, eventId);
    final catalogo = await cargarCatalogo(
      session,
      ctx.tenantId,
      soloActivo: true,
    );
    return [
      for (final c in catalogo)
        c.copyWith(
          fields: [
            for (final f in c.fields)
              f.copyWith(
                options: [
                  for (final o in f.options)
                    o.copyWith(
                      cost: 0,
                      inventoryItemId: null,
                      price: ctx.veDinero ? o.price : 0,
                    ),
                ],
              ),
          ],
        ),
    ];
  }

  /// Guarda lo que se cotiza en este evento (productos, fijos y precios
  /// especiales). Las cotizaciones ya enviadas no cambian: aplica a la
  /// siguiente versión y a lo que el cliente arme en su portal.
  Future<CotizacionDelEvento> guardarArmadoDelEvento(
    Session session,
    UuidValue eventId,
    List<SeleccionCampo> items,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    final form = await _plantilla(session, evento);
    // Quien no ve dinero no pone precios especiales: se conservan los que
    // ya había.
    final previos = form == null
        ? evento.quoteItems ?? const <SeleccionCampo>[]
        : await seleccionDelEvento(session, evento, form);
    final anteriores = {for (final i in previos) i.fieldId: i.prices};
    final limpios = [
      for (final i in items)
        SeleccionCampo(
          fieldId: i.fieldId,
          optionIds: [...i.optionIds],
          fixed: i.fixed,
          quantities: i.fixed && i.quantities != null
              ? Map<String, int>.of(i.quantities!)
              : null,
          prices: _preciosLimpios(
            ctx.veDinero ? i.prices : anteriores[i.fieldId],
            i.optionIds,
          ),
        ),
    ];
    final error = validarSeleccion(
      limpios,
      await cargarCatalogo(session, ctx.tenantId),
    );
    if (error != null) {
      throw AetherException(code: 'invalid_request', message: error);
    }
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(quoteItems: limpios, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'quote_items',
        before: {'items': evento.quoteItems?.length},
        after: {
          'items': limpios.length,
          'fixed': limpios.where((i) => i.fixed).length,
          'specialPrices': limpios.where((i) => i.prices != null).length,
        },
        transaction: tx,
      );
    });
    return armadoDelEvento(session, eventId);
  }

  /// Rango de invitados de la cotización de este evento (el cliente elige
  /// dentro de él). Manda sobre el de la plantilla.
  Future<CotizacionDelEvento> guardarInvitadosDelEvento(
    Session session,
    UuidValue eventId,
    int minimo,
    int maximo,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    if (minimo < 1 || maximo < minimo || maximo > 5000) {
      throw AetherException(
        code: 'invalid_request',
        message:
            'Los invitados van de 1 a 5000 y el mínimo no puede pasar '
            'del máximo.',
      );
    }
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          quoteGuestsMin: minimo,
          quoteGuestsMax: maximo,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'quote_guests',
        before: {'min': evento.quoteGuestsMin, 'max': evento.quoteGuestsMax},
        after: {'min': minimo, 'max': maximo},
        transaction: tx,
      );
    });
    return armadoDelEvento(session, eventId);
  }

  /// Plantillas que se pueden importar a un evento (solo nombre y tipos).
  Future<List<QuoteForm>> plantillasDelEvento(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    await eventoOperable(session, ctx, eventId);
    return QuoteForm.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  /// Copia al evento lo que trae una plantilla (productos y fijos) y toma
  /// de ella el rango de invitados. Reemplaza lo armado antes; después se
  /// edita libremente sin tocar la plantilla.
  Future<CotizacionDelEvento> importarPlantilla(
    Session session,
    UuidValue eventId,
    UuidValue formId,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    final form = await QuoteForm.db.findFirstRow(
      session,
      where: (t) => t.id.equals(formId) & t.tenantId.equals(ctx.tenantId),
    );
    if (form == null) {
      throw AetherException(
        code: 'not_found',
        message: 'No existe esa plantilla.',
      );
    }
    final items = await seleccionDe(session, form);
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          quoteFormId: form.id,
          quoteItems: items,
          // Toma el rango de invitados de la plantilla importada.
          quoteGuestsMin: null,
          quoteGuestsMax: null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'quote_import_template',
        before: {
          'formId': evento.quoteFormId?.toString(),
          'items': evento.quoteItems?.length,
        },
        after: {'formId': form.id.toString(), 'items': items.length},
        transaction: tx,
      );
    });
    return armadoDelEvento(session, eventId);
  }

  /// Vuelve a usar la plantilla del tipo de evento (descarta lo armado).
  Future<CotizacionDelEvento> usarPlantilla(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    final antes = evento.quoteItems;
    if (antes != null) {
      await session.db.transaction((tx) async {
        await Event.db.updateRow(
          session,
          evento.copyWith(quoteItems: null, updatedAt: DateTime.now().toUtc()),
          transaction: tx,
        );
        await registrarAuditoria(
          session,
          tenantId: ctx.tenantId,
          actor: Actor.equipo(ctx.userId),
          entity: 'event',
          entityId: evento.id!,
          action: 'quote_items_reset',
          before: {'items': antes.length},
          transaction: tx,
        );
      });
    }
    return armadoDelEvento(session, eventId);
  }

  Future<QuoteForm?> _plantilla(Session session, Event evento) async {
    final id = evento.quoteFormId;
    if (id == null) return null;
    return QuoteForm.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(evento.tenantId),
    );
  }

  SeleccionCampo _sinPrecios(SeleccionCampo i) => SeleccionCampo(
    fieldId: i.fieldId,
    optionIds: i.optionIds,
    fixed: i.fixed,
    quantities: i.quantities,
  );

  /// Solo precios de productos ofrecidos; nulo si no queda ninguno.
  Map<String, int>? _preciosLimpios(
    Map<String, int>? precios,
    List<UuidValue> ofrecidos,
  ) {
    if (precios == null) return null;
    final ids = {for (final id in ofrecidos) id.toString()};
    final limpios = {
      for (final e in precios.entries)
        if (ids.contains(e.key)) e.key: e.value,
    };
    return limpios.isEmpty ? null : limpios;
  }

  /// Todas las versiones de cotización del evento, la más reciente primero.
  Future<List<QuoteDetail>> delEvento(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    final quotes = await Quote.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.version.desc()],
    );
    final detalles = <QuoteDetail>[];
    for (final q in quotes) {
      final lineas = await QuoteLine.db.find(
        session,
        where: (t) => t.quoteId.equals(q.id!) & t.tenantId.equals(ctx.tenantId),
      );
      detalles.add(
        _cotizaciones.ocultarCostos(
          QuoteDetail(quote: q, lines: lineas, costsHidden: false),
          ctx.veCostos,
        ),
      );
    }
    // Fotos de lo elegido, para ver cada versión con sus productos (incluso
    // los que ya se desactivaron en el catálogo).
    final fotos = await fotosDeLineas(session, ctx.tenantId, [
      for (final d in detalles) ...d.lines,
    ]);
    return [for (final d in detalles) d.copyWith(optionPhotos: fotos)];
  }

  /// Nueva versión en borrador a partir de la última cotización del evento,
  /// con líneas libres o descuentos del planeador (el motor los suma antes del
  /// IVA). Los ajustes reemplazan a los de la versión anterior. Se envía con
  /// `enviar`, como cualquier borrador.
  Future<QuoteDetail> crearVersionConAjustes(
    Session session,
    UuidValue eventId,
    List<QuoteResultAdjustment> ajustes,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    if (ajustes.length > 10) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Agrega hasta 10 ajustes por versión.',
      );
    }
    for (final a in ajustes) {
      if (a.name.trim().isEmpty) {
        throw AetherException(
          code: 'invalid_request',
          message: 'Cada ajuste necesita un motivo o nombre.',
        );
      }
      if (a.amount == 0 || a.amount.abs() > 1000000000) {
        throw AetherException(
          code: 'invalid_request',
          message: 'El monto del ajuste no es válido.',
        );
      }
    }
    final ultima = await Quote.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.version.desc()],
    );
    if (ultima == null) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El evento aún no tiene cotización sobre la que ajustar.',
      );
    }
    return _cotizaciones.crear(
      session,
      evento,
      QuoteCalculationRequest(
        formId: ultima.formId,
        eventDate: evento.date,
        eventType: evento.type,
        guests: ultima.guests,
        selectedCategoryIds: ultima.selectedCategoryIds,
        singleAnswers: ultima.singleAnswers,
        multipleAnswers: ultima.multipleAnswers,
        quantityAnswers: ultima.quantityAnswers,
        customizationNotes: ultima.customizationNotes,
        inspirationPhotos: ultima.inspirationPhotos,
        customerBudgets: ultima.customerBudgets,
        offeredAmounts: ultima.offeredAmounts,
        ivaIncluido: ultima.ivaIncluido,
        manualAdjustments: [
          for (final a in ajustes)
            QuoteResultAdjustment(name: a.name.trim(), amount: a.amount),
        ],
      ),
      actor: Actor.equipo(ctx.userId),
      veCostos: ctx.veCostos,
    );
  }

  /// Guarda una nueva versión en borrador para el evento.
  Future<QuoteDetail> crear(
    Session session,
    UuidValue eventId,
    QuoteCalculationRequest request,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final evento = await eventoOperable(session, ctx, eventId);
    return _cotizaciones.crear(
      session,
      evento,
      request,
      actor: Actor.equipo(ctx.userId),
      veCostos: ctx.veCostos,
    );
  }

  /// `borrador → enviada`, congelando precios.
  Future<QuoteDetail> enviar(Session session, UuidValue quoteId) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    await _verificarCotizacionOperable(session, ctx, quoteId);
    return _cotizaciones.enviar(
      session,
      ctx.tenantId,
      quoteId,
      actor: Actor.equipo(ctx.userId),
      veCostos: ctx.veCostos,
      avisarCliente: true,
    );
  }

  /// Avisa al cliente por WhatsApp que su cotización está lista, con un link
  /// nuevo a su portal (el anterior deja de servir). La cotización debe estar
  /// enviada o aceptada y el cliente tener teléfono.
  Future<void> enviarPorWhatsApp(Session session, UuidValue quoteId) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    await _verificarCotizacionOperable(session, ctx, quoteId);
    final quote = (await Quote.db.findById(session, quoteId))!;
    if (quote.status != EstadoCotizacion.enviada &&
        quote.status != EstadoCotizacion.aceptada) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Primero envía la cotización al cliente.',
      );
    }
    final evento = (await Event.db.findById(session, quote.eventId))!;
    final cliente = await EventClient.db.findById(session, evento.clientId);
    final telefono = cliente?.phone;
    if (cliente == null || telefono == null || telefono.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El cliente no tiene WhatsApp registrado.',
      );
    }
    final link = emitirLinkDePortal(session, evento.date);
    final base = session.passwords['appBaseUrl'] ?? 'http://localhost:5000';
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          portalTokenHash: link.hash,
          portalTokenExpiresAt: link.expiresAt,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await encolarWhatsapp(
        session,
        tenantId: ctx.tenantId,
        telefono: telefono,
        plantilla: 'cotizacion_lista',
        parametros: [
          cliente.name,
          (quote.total / 100).toStringAsFixed(2),
          '$base/mi-evento/${link.token}',
        ],
        eventId: evento.id,
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'quote',
        entityId: quote.id!,
        action: 'whatsapp_queued',
        transaction: tx,
      );
    });
  }

  /// `enviada → aceptada`, cuando el cliente acepta fuera del portal.
  Future<QuoteDetail> aceptar(Session session, UuidValue quoteId) =>
      _resolver(session, quoteId, EstadoCotizacion.aceptada);

  /// `enviada → rechazada`.
  Future<QuoteDetail> rechazar(Session session, UuidValue quoteId) =>
      _resolver(session, quoteId, EstadoCotizacion.rechazada);

  /// Renueva la vigencia de una cotización vencida o rechazada.
  Future<QuoteDetail> reabrir(Session session, UuidValue quoteId) =>
      _resolver(session, quoteId, EstadoCotizacion.enviada);

  Future<QuoteDetail> _resolver(
    Session session,
    UuidValue quoteId,
    EstadoCotizacion estado,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    await _verificarCotizacionOperable(session, ctx, quoteId);
    return _cotizaciones.resolver(
      session,
      ctx.tenantId,
      quoteId,
      estado,
      actor: Actor.equipo(ctx.userId),
      veCostos: ctx.veCostos,
    );
  }

  Future<void> _verificarCotizacionOperable(
    Session session,
    ContextoEquipo ctx,
    UuidValue quoteId,
  ) async {
    final quote = await Quote.db.findFirstRow(
      session,
      where: (t) => t.id.equals(quoteId) & t.tenantId.equals(ctx.tenantId),
    );
    if (quote == null) {
      throw AetherException(
        code: 'not_found',
        message: 'La cotización no existe.',
      );
    }
    await eventoOperable(session, ctx, quote.eventId);
  }
}
