import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Por hora del día y, a igual hora, por orden de alta.
List<ProgramItem> ordenarPrograma(List<ProgramItem> items) {
  final lista = [...items];
  lista.sort((a, b) {
    final porHora = a.minuteOfDay.compareTo(b.minuteOfDay);
    return porHora != 0 ? porHora : a.createdAt.compareTo(b.createdAt);
  });
  return lista;
}

/// Programa del día de un evento (módulo "Programa del día"). El coordinador
/// solo toca el de sus eventos.
class ProgramaEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<ProgramItem>> listar(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return _lista(session, ctx.tenantId, eventId);
  }

  Future<List<ProgramItem>> agregar(
    Session session,
    UuidValue eventId,
    int minuteOfDay,
    String title,
    String? notes,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    final titulo = title.trim();
    if (titulo.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Escribe qué sucede en ese momento.',
      );
    }
    if (minuteOfDay < 0 || minuteOfDay > 1439) {
      throw AetherException(
        code: 'invalid_request',
        message: 'La hora no es válida.',
      );
    }
    await session.db.transaction((tx) async {
      final item = await ProgramItem.db.insertRow(
        session,
        ProgramItem(
          tenantId: ctx.tenantId,
          eventId: eventId,
          minuteOfDay: minuteOfDay,
          title: titulo,
          notes: (notes?.trim().isEmpty ?? true) ? null : notes!.trim(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'program_item',
        entityId: item.id!,
        action: 'create',
        after: {'eventId': eventId.toString(), 'title': titulo},
        transaction: tx,
      );
    });
    return _lista(session, ctx.tenantId, eventId);
  }

  Future<List<ProgramItem>> eliminar(Session session, UuidValue itemId) async {
    final ctx = await requerirEquipo(session);
    final item = await ProgramItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(itemId) & t.tenantId.equals(ctx.tenantId),
    );
    if (item == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El momento no existe.',
      );
    }
    await eventoOperable(session, ctx, item.eventId);
    await session.db.transaction((tx) async {
      await ProgramItem.db.deleteRow(session, item, transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'program_item',
        entityId: item.id!,
        action: 'delete',
        before: {'title': item.title},
        transaction: tx,
      );
    });
    return _lista(session, ctx.tenantId, item.eventId);
  }

  Future<List<ProgramItem>> _lista(
    Session session,
    UuidValue tenantId,
    UuidValue eventId,
  ) async => ordenarPrograma(
    await ProgramItem.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(tenantId),
    ),
  );
}
