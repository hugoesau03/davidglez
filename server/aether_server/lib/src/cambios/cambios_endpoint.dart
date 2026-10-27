import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../quoting/cotizaciones.dart';

/// Texto legible de lo que eligió el cliente, para que el planeador lo revise
/// sin abrir el cotizador.
String describirPropuesta(int invitados, QuoteResult resultado) {
  final partes = [
    '$invitados invitados',
    for (final l in resultado.lines)
      l.quantity > 1 && l.unit != UnidadCobro.invitado
          ? '${l.optionName} × ${l.quantity}'
          : l.optionName,
  ];
  return partes.join(' · ');
}

/// El cliente propone una cotización desde el portal. Queda `pendiente` hasta
/// que el planeador la apruebe (ver CLAUDE.md sección 6 y principio 4).
Future<PortalCambio> proponerCambio(
  Session session,
  Event evento,
  QuoteCalculationRequest request,
) async {
  const cotizaciones = Cotizaciones();
  final solicitud = cotizaciones.paraEvento(evento, request);
  // El servidor recalcula: nunca se confía en un total del cliente.
  final resultado = await cotizaciones.calcular(
    session,
    evento.tenantId,
    solicitud,
    veCostos: false,
  );
  if (resultado.lines.isEmpty) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Elige al menos una opción para enviar tu cotización.',
    );
  }
  final descripcion = describirPropuesta(solicitud.guests, resultado);

  return session.db.transaction((tx) async {
    final anteriores = await QuoteChangeRequest.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.status.equals(EstadoCambio.pendiente),
      transaction: tx,
    );
    final ahora = DateTime.now().toUtc();
    for (final a in anteriores) {
      await QuoteChangeRequest.db.updateRow(
        session,
        a.copyWith(status: EstadoCambio.reemplazado, updatedAt: ahora),
        transaction: tx,
      );
    }
    final cambio = await QuoteChangeRequest.db.insertRow(
      session,
      QuoteChangeRequest(
        tenantId: evento.tenantId,
        eventId: evento.id!,
        proposal: jsonEncode(solicitud.toJson()),
        description: descripcion,
        total: resultado.total,
      ),
      transaction: tx,
    );
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: const Actor.cliente(),
      entity: 'quote_change_request',
      entityId: cambio.id!,
      action: 'create',
      after: {'description': descripcion, 'total': resultado.total},
      transaction: tx,
    );
    return PortalCambio(
      description: cambio.description,
      total: cambio.total,
      createdAt: cambio.createdAt,
    );
  });
}

/// La propuesta pendiente del evento, si hay una.
Future<PortalCambio?> cambioPendienteDelCliente(
  Session session,
  Event evento,
) async {
  final c = await QuoteChangeRequest.db.findFirstRow(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.status.equals(EstadoCambio.pendiente),
  );
  return c == null
      ? null
      : PortalCambio(
          description: c.description,
          total: c.total,
          createdAt: c.createdAt,
        );
}

/// Propuestas de cambio de cotización, del lado del planeador.
class CambiosEndpoint extends Endpoint {
  static const _cotizaciones = Cotizaciones();

  @override
  bool get requireLogin => true;

  Future<List<QuoteChangeRequest>> pendientes(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return QuoteChangeRequest.db.find(
      session,
      where: (t) =>
          t.eventId.equals(eventId) &
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCambio.pendiente),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  /// Crea una nueva versión de la cotización con lo que propuso el cliente y
  /// la envía, congelando precios al momento de aprobar.
  Future<QuoteDetail> aprobar(Session session, UuidValue changeId) async {
    final ctx = await requerirEquipo(session);
    final cambio = await _pendiente(session, ctx, changeId);
    final evento = await eventoOperable(session, ctx, cambio.eventId);

    final solicitud = QuoteCalculationRequest.fromJson(
      jsonDecode(cambio.proposal) as Map<String, dynamic>,
    );
    final actor = Actor.equipo(ctx.userId);
    final borrador = await _cotizaciones.crear(
      session,
      evento,
      solicitud,
      actor: actor,
      veCostos: ctx.veCostos,
    );
    final enviada = await _cotizaciones.enviar(
      session,
      ctx.tenantId,
      borrador.quote.id!,
      actor: actor,
      veCostos: ctx.veCostos,
    );

    await _cerrar(
      session,
      ctx,
      cambio,
      EstadoCambio.aprobado,
      quoteId: enviada.quote.id,
    );
    return enviada;
  }

  Future<void> rechazar(Session session, UuidValue changeId) async {
    final ctx = await requerirEquipo(session);
    final cambio = await _pendiente(session, ctx, changeId);
    await eventoOperable(session, ctx, cambio.eventId);
    await _cerrar(session, ctx, cambio, EstadoCambio.rechazado);
  }

  Future<QuoteChangeRequest> _pendiente(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final c = await QuoteChangeRequest.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (c == null) {
      throw AetherException(code: 'not_found', message: 'El cambio no existe.');
    }
    if (c.status != EstadoCambio.pendiente) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Este cambio ya fue resuelto.',
      );
    }
    return c;
  }

  Future<void> _cerrar(
    Session session,
    ContextoEquipo ctx,
    QuoteChangeRequest cambio,
    EstadoCambio estado, {
    UuidValue? quoteId,
  }) async {
    final ahora = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      await QuoteChangeRequest.db.updateRow(
        session,
        cambio.copyWith(
          status: estado,
          resolvedByUserId: ctx.userId,
          resolvedAt: ahora,
          quoteId: quoteId,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'quote_change_request',
        entityId: cambio.id!,
        action: estado == EstadoCambio.aprobado ? 'approve' : 'reject',
        before: {'status': cambio.status.name},
        after: {'status': estado.name},
        transaction: tx,
      );
    });
  }
}
