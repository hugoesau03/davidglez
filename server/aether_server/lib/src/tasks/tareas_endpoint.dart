import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Checklist de pendientes de un evento (módulo "Checklist", ver CLAUDE.md
/// sección 7). El coordinador solo opera los de sus eventos.
class TareasEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<EventTask>> listar(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return ordenarPendientes(
      await EventTask.db.find(
        session,
        where: (t) =>
            t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      ),
    );
  }

  Future<EventTask> crear(
    Session session,
    UuidValue eventId,
    String title,
    DateTime? dueDate,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);

    final titulo = title.trim();
    if (titulo.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Escribe el pendiente.',
      );
    }

    return session.db.transaction((tx) async {
      final tarea = await EventTask.db.insertRow(
        session,
        EventTask(
          tenantId: ctx.tenantId,
          eventId: eventId,
          title: titulo,
          dueDate: dueDate == null
              ? null
              : DateTime.utc(dueDate.year, dueDate.month, dueDate.day),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_task',
        entityId: tarea.id!,
        action: 'create',
        after: {'eventId': eventId.toString(), 'title': titulo},
        transaction: tx,
      );
      return tarea;
    });
  }

  Future<EventTask> marcar(
    Session session,
    UuidValue taskId,
    bool done,
  ) async {
    final ctx = await requerirEquipo(session);
    final tarea = await _tareaOperable(session, ctx, taskId);
    if (tarea.done == done) return tarea;

    final ahora = DateTime.now().toUtc();
    return session.db.transaction((tx) async {
      final actualizada = await EventTask.db.updateRow(
        session,
        tarea.copyWith(
          done: done,
          doneAt: done ? ahora : null,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_task',
        entityId: tarea.id!,
        action: done ? 'complete' : 'reopen',
        before: {'done': tarea.done},
        after: {'done': done},
        transaction: tx,
      );
      return actualizada;
    });
  }

  Future<void> eliminar(Session session, UuidValue taskId) async {
    final ctx = await requerirEquipo(session);
    final tarea = await _tareaOperable(session, ctx, taskId);

    await session.db.transaction((tx) async {
      await EventTask.db.deleteRow(session, tarea, transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_task',
        entityId: tarea.id!,
        action: 'delete',
        before: {'title': tarea.title, 'done': tarea.done},
        transaction: tx,
      );
    });
  }

  Future<EventTask> _tareaOperable(
    Session session,
    ContextoEquipo ctx,
    UuidValue taskId,
  ) async {
    final tarea = await EventTask.db.findFirstRow(
      session,
      where: (t) => t.id.equals(taskId) & t.tenantId.equals(ctx.tenantId),
    );
    if (tarea == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El pendiente no existe.',
      );
    }
    await eventoOperable(session, ctx, tarea.eventId);
    return tarea;
  }
}

/// Primero los que faltan, por fecha límite (los sin fecha al final de su
/// grupo); después los terminados.
List<EventTask> ordenarPendientes(List<EventTask> tareas) {
  final lista = [...tareas];
  lista.sort((a, b) {
    if (a.done != b.done) return a.done ? 1 : -1;
    final fa = a.dueDate;
    final fb = b.dueDate;
    if (fa != null && fb != null) return fa.compareTo(fb);
    if (fa != null) return -1;
    if (fb != null) return 1;
    return a.createdAt.compareTo(b.createdAt);
  });
  return lista;
}
