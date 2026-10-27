import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Módulos del portal por evento (P10). El coordinador solo toca los suyos.
class ModulosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Los seis módulos del evento; los que no tienen fila vienen activos y sin
  /// fecha de cierre.
  Future<List<EventModule>> listar(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return _todos(session, evento);
  }

  Future<List<EventModule>> guardar(
    Session session,
    UuidValue eventId,
    ModuloPortal module,
    bool active,
    DateTime? closesAt,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    final cierre = closesAt == null
        ? null
        : DateTime.utc(closesAt.year, closesAt.month, closesAt.day, 23, 59, 59);

    await session.db.transaction((tx) async {
      final actual = await EventModule.db.findFirstRow(
        session,
        where: (t) => t.eventId.equals(eventId) & t.module.equals(module),
        transaction: tx,
      );
      final EventModule guardado;
      if (actual == null) {
        guardado = await EventModule.db.insertRow(
          session,
          EventModule(
            tenantId: ctx.tenantId,
            eventId: eventId,
            module: module,
            active: active,
            closesAt: cierre,
          ),
          transaction: tx,
        );
      } else {
        guardado = await EventModule.db.updateRow(
          session,
          actual.copyWith(
            active: active,
            closesAt: cierre,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: eventId,
        action: 'module_change',
        before: actual == null
            ? null
            : {
                'active': actual.active,
                'closesAt': actual.closesAt?.toIso8601String(),
              },
        after: {
          'module': module.name,
          'active': active,
          'closesAt': cierre?.toIso8601String(),
        },
        transaction: tx,
      );
      return guardado;
    });
    return _todos(session, evento);
  }

  Future<List<EventModule>> _todos(Session session, Event evento) async {
    final filas = await EventModule.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
    );
    final porModulo = {for (final f in filas) f.module: f};
    return [
      for (final m in ModuloPortal.values)
        porModulo[m] ??
            EventModule(
              tenantId: evento.tenantId,
              eventId: evento.id!,
              module: m,
            ),
    ];
  }
}
