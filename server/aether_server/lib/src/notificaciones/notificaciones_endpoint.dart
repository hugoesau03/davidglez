import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// La campana del panel: los avisos de quien hace la petición.
class NotificacionesEndpoint extends Endpoint {
  static const _maximo = 50;

  @override
  bool get requireLogin => true;

  /// Las más recientes primero.
  Future<List<Notificacion>> listar(Session session) async {
    final ctx = await requerirEquipo(session);
    return Notificacion.db.find(
      session,
      where: (t) => t.userId.equals(ctx.userId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: _maximo,
    );
  }

  /// Cuántas no ha leído (el número de la campana).
  Future<int> noLeidas(Session session) async {
    final ctx = await requerirEquipo(session);
    return Notificacion.db.count(
      session,
      where: (t) => t.userId.equals(ctx.userId) & t.readAt.equals(null),
    );
  }

  Future<void> marcarLeida(Session session, UuidValue id) async {
    final ctx = await requerirEquipo(session);
    final n = await Notificacion.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.userId.equals(ctx.userId),
    );
    if (n == null || n.readAt != null) return;
    await Notificacion.db.updateRow(
      session,
      n.copyWith(readAt: DateTime.now().toUtc()),
    );
  }

  Future<void> marcarTodas(Session session) async {
    final ctx = await requerirEquipo(session);
    final pendientes = await Notificacion.db.find(
      session,
      where: (t) => t.userId.equals(ctx.userId) & t.readAt.equals(null),
    );
    final ahora = DateTime.now().toUtc();
    await Notificacion.db.update(session, [
      for (final n in pendientes) n.copyWith(readAt: ahora),
    ]);
  }
}
