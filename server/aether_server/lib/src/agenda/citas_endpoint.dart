import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Dos citas del mismo responsable chocan si sus horarios se traslapan.
/// Las canceladas no cuentan.
bool citasChocan(Appointment a, Appointment b) {
  if (a.status == EstadoCita.cancelada || b.status == EstadoCita.cancelada) {
    return false;
  }
  if (a.responsibleUserId == null ||
      a.responsibleUserId != b.responsibleUserId) {
    return false;
  }
  final finA = a.startsAt.add(Duration(minutes: a.durationMinutes));
  final finB = b.startsAt.add(Duration(minutes: b.durationMinutes));
  return a.startsAt.isBefore(finB) && b.startsAt.isBefore(finA);
}

/// Agenda de citas (CLAUDE.md sección 9). El coordinador solo ve las suyas y
/// las de sus eventos asignados; el admin ve todas.
class CitasEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Appointment>> listar(
    Session session,
    DateTime desde,
    DateTime hasta,
  ) async {
    final ctx = await requerirEquipo(session);
    final citas = await Appointment.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          (t.startsAt >= desde.toUtc()) &
          (t.startsAt < hasta.toUtc()),
      orderByList: (t) => [t.startsAt.asc()],
    );
    if (ctx.veCostos) return citas;
    final mios = await Event.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.coordinatorUserId.equals(ctx.userId),
    );
    final ids = mios.map((e) => e.id).toSet();
    return citas
        .where(
          (c) =>
              c.responsibleUserId == ctx.userId ||
              (c.eventId != null && ids.contains(c.eventId)),
        )
        .toList();
  }

  Future<Appointment> crear(
    Session session,
    TipoCita type,
    String title,
    DateTime startsAt,
    int durationMinutes,
    String? place,
    UuidValue? eventId,
    UuidValue? responsibleUserId,
  ) async {
    final ctx = await requerirEquipo(session);
    if (eventId != null) await eventoOperable(session, ctx, eventId);
    final titulo = title.trim();
    if (titulo.isEmpty) throw _invalida('Escribe el motivo de la cita.');
    if (durationMinutes < 15 || durationMinutes > 720) {
      throw _invalida('La duración debe ser de 15 minutos a 12 horas.');
    }
    // Un coordinador solo agenda para sí mismo.
    final responsable = ctx.veCostos
        ? (responsibleUserId ?? ctx.userId)
        : ctx.userId;
    if (responsable != ctx.userId) {
      final r = await AppUser.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(responsable) & t.tenantId.equals(ctx.tenantId),
      );
      if (r == null) throw _invalida('El responsable no existe.');
    }

    final nueva = Appointment(
      tenantId: ctx.tenantId,
      eventId: eventId,
      responsibleUserId: responsable,
      type: type,
      title: titulo,
      startsAt: startsAt.toUtc(),
      durationMinutes: durationMinutes,
      place: (place?.trim().isEmpty ?? true) ? null : place!.trim(),
    );
    final delResponsable = await Appointment.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.responsibleUserId.equals(responsable),
    );
    if (delResponsable.any((c) => citasChocan(c, nueva))) {
      throw AetherException(
        code: 'conflict',
        message: 'El responsable ya tiene una cita en ese horario.',
      );
    }

    return session.db.transaction((tx) async {
      final cita = await Appointment.db.insertRow(
        session,
        nueva,
        transaction: tx,
      );
      await _auditar(session, ctx, tx, cita.id!, 'create', null, {
        'type': type.name,
        'title': titulo,
        'startsAt': nueva.startsAt.toIso8601String(),
      });
      return cita;
    });
  }

  Future<Appointment> cambiarEstado(
    Session session,
    UuidValue appointmentId,
    EstadoCita status,
  ) async {
    final ctx = await requerirEquipo(session);
    final cita = await _operable(session, ctx, appointmentId);
    if (cita.status == status) return cita;
    return session.db.transaction((tx) async {
      final actualizada = await Appointment.db.updateRow(
        session,
        cita.copyWith(status: status, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      await _auditar(
        session,
        ctx,
        tx,
        cita.id!,
        'status_change',
        {'status': cita.status.name},
        {'status': status.name},
      );
      return actualizada;
    });
  }

  Future<void> eliminar(Session session, UuidValue appointmentId) async {
    final ctx = await requerirEquipo(session);
    final cita = await _operable(session, ctx, appointmentId);
    await session.db.transaction((tx) async {
      await Appointment.db.deleteRow(session, cita, transaction: tx);
      await _auditar(session, ctx, tx, cita.id!, 'delete', {
        'title': cita.title,
      }, null);
    });
  }

  Future<Appointment> _operable(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final cita = await Appointment.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (cita == null) {
      throw AetherException(code: 'not_found', message: 'La cita no existe.');
    }
    if (!ctx.veCostos) {
      if (cita.eventId != null) {
        await eventoOperable(session, ctx, cita.eventId!);
      } else if (cita.responsibleUserId != ctx.userId) {
        throw AetherException(
          code: 'forbidden',
          message: 'No tienes permiso para esta acción.',
        );
      }
    }
    return cita;
  }

  Future<void> _auditar(
    Session session,
    ContextoEquipo ctx,
    Transaction tx,
    UuidValue id,
    String action,
    Map<String, Object?>? before,
    Map<String, Object?>? after,
  ) => registrarAuditoria(
    session,
    tenantId: ctx.tenantId,
    actor: Actor.equipo(ctx.userId),
    entity: 'appointment',
    entityId: id,
    action: action,
    before: before,
    after: after,
    transaction: tx,
  );

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);
}
