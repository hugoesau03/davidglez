import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Línea de tiempo de un evento: lo que le pasó a él y a sus cotizaciones,
/// pagos, propuestas e invitados, con quién y cuándo (CLAUDE.md principio 5).
/// Los montos de pagos solo los ve el admin.
class HistorialEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<MovimientoHistorial>> delEvento(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);

    final ids = <UuidValue>{eventId};
    final quotes = await Quote.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
    );
    ids.addAll(quotes.map((q) => q.id!));
    final cambios = await QuoteChangeRequest.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
    );
    ids.addAll(cambios.map((c) => c.id!));
    final invitados = await Guest.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
    );
    ids.addAll(invitados.map((g) => g.id!));
    final financieros = <UuidValue>{};
    if (ctx.veCostos) {
      final pagos = await EventPayment.db.find(
        session,
        where: (t) =>
            t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      );
      financieros.addAll(pagos.map((p) => p.id!));
      final costos = await EventCost.db.find(
        session,
        where: (t) =>
            t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      );
      financieros.addAll(costos.map((c) => c.id!));
    }
    ids.addAll(financieros);

    final registros = await AuditLog.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId) & t.entityId.inSet(ids),
      orderByList: (t) => [t.createdAt.desc()],
      limit: 500,
    );
    final usuarioIds = {
      for (final r in registros)
        if (r.userId != null) r.userId!,
    };
    final usuarios = usuarioIds.isEmpty
        ? <AppUser>[]
        : await AppUser.db.find(
            session,
            where: (t) => t.id.inSet(usuarioIds),
          );
    final nombres = {for (final u in usuarios) u.id!: u.name};
    return [
      for (final r in registros)
        MovimientoHistorial(
          entity: r.entity,
          action: r.action,
          before: r.before,
          after: r.after,
          actor: r.actor,
          actorName: r.userId == null ? null : nombres[r.userId],
          createdAt: r.createdAt,
        ),
    ];
  }
}
