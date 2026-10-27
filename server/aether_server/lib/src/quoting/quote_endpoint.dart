import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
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
