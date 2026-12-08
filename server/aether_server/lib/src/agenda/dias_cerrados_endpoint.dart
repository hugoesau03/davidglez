import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Días cerrados de la agenda. Solo el planeador (admin) los cierra o abre;
/// el sistema nunca cierra un día por su cuenta.
class DiasCerradosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Días cerrados entre [desde] y [hasta], ambos inclusive.
  Future<List<ClosedDay>> listar(
    Session session,
    DateTime desde,
    DateTime hasta,
  ) async {
    final ctx = await requerirEquipo(session);
    final inicio = dom.fechaParaServidor(desde.toUtc());
    final fin = dom.fechaParaServidor(hasta.toUtc());
    if (fin.isBefore(inicio) || fin.difference(inicio).inDays > 400) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Consulta un rango de hasta un año.',
      );
    }
    return ClosedDay.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          (t.date >= inicio) &
          (t.date <= fin),
      orderBy: (t) => t.date,
    );
  }

  /// Cierra el día [fecha] (año/mes/día). Si ya estaba cerrado, actualiza
  /// la nota.
  Future<ClosedDay> cerrar(
    Session session,
    DateTime fecha,
    String? nota,
  ) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    final dia = dom.fechaParaServidor(fecha.toUtc());
    final texto = nota?.trim();
    final limpia = texto == null || texto.isEmpty ? null : texto;
    if (limpia != null && limpia.length > 200) {
      throw AetherException(
        code: 'invalid_request',
        message: 'La nota es de hasta 200 caracteres.',
      );
    }
    return session.db.transaction((tx) async {
      final previo = await ClosedDay.db.findFirstRow(
        session,
        where: (t) => t.tenantId.equals(ctx.tenantId) & t.date.equals(dia),
        transaction: tx,
      );
      final guardado = previo == null
          ? await ClosedDay.db.insertRow(
              session,
              ClosedDay(
                tenantId: ctx.tenantId,
                date: dia,
                note: limpia,
                closedByUserId: ctx.userId,
              ),
              transaction: tx,
            )
          : await ClosedDay.db.updateRow(
              session,
              previo.copyWith(note: limpia, updatedAt: DateTime.now().toUtc()),
              transaction: tx,
            );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'closed_day',
        entityId: guardado.id!,
        action: previo == null ? 'close' : 'update',
        before: previo == null ? null : {'note': previo.note},
        after: {'date': dia.toIso8601String(), 'note': limpia},
        transaction: tx,
      );
      return guardado;
    });
  }

  /// Vuelve a abrir el día [fecha]. No hace nada si no estaba cerrado.
  Future<void> abrir(Session session, DateTime fecha) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    final dia = dom.fechaParaServidor(fecha.toUtc());
    await session.db.transaction((tx) async {
      final previo = await ClosedDay.db.findFirstRow(
        session,
        where: (t) => t.tenantId.equals(ctx.tenantId) & t.date.equals(dia),
        transaction: tx,
      );
      if (previo == null) return;
      await ClosedDay.db.deleteRow(session, previo, transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'closed_day',
        entityId: previo.id!,
        action: 'open',
        before: {'date': dia.toIso8601String(), 'note': previo.note},
        transaction: tx,
      );
    });
  }
}
