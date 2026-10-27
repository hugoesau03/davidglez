import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Avisos que el planeador publica en el portal de un evento (módulo
/// "Avisos", ver CLAUDE.md sección 7). El coordinador solo los de sus eventos.
class AvisosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Announcement>> listar(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return Announcement.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<Announcement> crear(
    Session session,
    UuidValue eventId,
    String title,
    String body,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);

    final titulo = title.trim();
    final texto = body.trim();
    if (titulo.isEmpty || texto.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El aviso necesita título y mensaje.',
      );
    }

    return session.db.transaction((tx) async {
      final aviso = await Announcement.db.insertRow(
        session,
        Announcement(
          tenantId: ctx.tenantId,
          eventId: eventId,
          title: titulo,
          body: texto,
          createdByUserId: ctx.userId,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'announcement',
        entityId: aviso.id!,
        action: 'create',
        after: {'eventId': eventId.toString(), 'title': titulo},
        transaction: tx,
      );
      return aviso;
    });
  }

  Future<void> eliminar(Session session, UuidValue announcementId) async {
    final ctx = await requerirEquipo(session);
    final aviso = await Announcement.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(announcementId) & t.tenantId.equals(ctx.tenantId),
    );
    if (aviso == null) {
      throw AetherException(code: 'not_found', message: 'El aviso no existe.');
    }
    await eventoOperable(session, ctx, aviso.eventId);

    await session.db.transaction((tx) async {
      await Announcement.db.deleteRow(session, aviso, transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'announcement',
        entityId: aviso.id!,
        action: 'delete',
        before: {'title': aviso.title, 'body': aviso.body},
        transaction: tx,
      );
    });
  }
}
