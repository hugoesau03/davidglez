import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Eventos del planeador para el panel (ver CLAUDE.md sección 8).
class EventosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Eventos del tenant de la sesión, del más próximo al más lejano. El
  /// coordinador solo ve los que tiene asignados.
  Future<List<EventSummary>> listar(Session session) async {
    final ctx = await requerirEquipo(session);
    final soloAsignados = ctx.usuario.role == Role.coordinador;

    final eventos = await Event.db.find(
      session,
      where: (t) => soloAsignados
          ? t.tenantId.equals(ctx.tenantId) &
                t.coordinatorUserId.equals(ctx.userId)
          : t.tenantId.equals(ctx.tenantId),
      orderBy: (t) => t.date,
      include: Event.include(client: EventClient.include()),
    );

    return [
      for (final e in eventos)
        EventSummary(
          id: e.id!,
          type: e.type,
          date: e.date,
          place: e.place,
          status: e.status,
          clientName: e.client?.name ?? '',
        ),
    ];
  }
}
