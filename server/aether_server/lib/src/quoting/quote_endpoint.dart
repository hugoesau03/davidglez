import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../portal/portal_tokens.dart';
import '../whatsapp/cola_whatsapp.dart';
import 'cotizaciones.dart';

/// Cotizaciones desde el panel del planeador. Requiere sesión del equipo; el
/// tenant sale de la sesión. Los coordinadores solo operan sus eventos
/// asignados y no ven costos (ver CLAUDE.md sección 4).
class QuoteEndpoint extends Endpoint {
  static const _cotizaciones = Cotizaciones();

  @override
  bool get requireLogin => true;

  /// Precio en vivo, sin guardar nada.
  Future<QuoteResult> calcular(
    Session session,
    QuoteCalculationRequest request,
  ) async {
    final ctx = await requerirEquipo(session);
    return _cotizaciones.calcular(
      session,
      ctx.tenantId,
      request,
      veCostos: ctx.veCostos,
    );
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
    return detalles;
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
    await _verificarCotizacionOperable(session, ctx, quoteId);
    return _cotizaciones.enviar(
      session,
      ctx.tenantId,
      quoteId,
      actor: Actor.equipo(ctx.userId),
      veCostos: ctx.veCostos,
    );
  }

  /// Avisa al cliente por WhatsApp que su cotización está lista, con un link
  /// nuevo a su portal (el anterior deja de servir). La cotización debe estar
  /// enviada o aceptada y el cliente tener teléfono.
  Future<void> enviarPorWhatsApp(Session session, UuidValue quoteId) async {
    final ctx = await requerirEquipo(session);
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

  Future<QuoteDetail> _resolver(
    Session session,
    UuidValue quoteId,
    EstadoCotizacion estado,
  ) async {
    final ctx = await requerirEquipo(session);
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
