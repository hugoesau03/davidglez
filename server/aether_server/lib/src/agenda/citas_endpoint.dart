import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../whatsapp/cola_whatsapp.dart';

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

/// Citas que necesitan recordatorio: las que empiezan dentro de las próximas
/// 24 h, siguen vivas y aún no lo reciben. Función pura.
bool necesitaRecordatorio(Appointment c, DateTime ahora) {
  if (c.status == EstadoCita.cancelada ||
      c.status == EstadoCita.realizada ||
      c.reminderSentAt != null) {
    return false;
  }
  final falta = c.startsAt.difference(ahora);
  return falta > Duration.zero && falta <= const Duration(hours: 24);
}

String _etiquetaTipo(TipoCita t) => switch (t) {
  TipoCita.visita => 'visita',
  TipoCita.degustacion => 'degustación',
  TipoCita.prueba => 'prueba',
  TipoCita.junta => 'junta',
};

String _cuando(DateTime t) {
  // Zona America/Mexico_City (UTC-6 sin horario de verano desde 2022).
  final l = t.toUtc().subtract(const Duration(hours: 6));
  String d2(int n) => n.toString().padLeft(2, '0');
  return '${d2(l.day)}/${d2(l.month)}/${l.year} ${d2(l.hour)}:${d2(l.minute)}';
}

/// Encola el WhatsApp de confirmación o recordatorio al cliente del evento
/// de la cita. Devuelve falso si no hay a quién escribirle.
Future<bool> encolarAvisoDeCita(
  Session session,
  Appointment cita, {
  required bool recordatorio,
  Transaction? transaction,
}) async {
  if (cita.eventId == null) return false;
  final evento = await Event.db.findById(
    session,
    cita.eventId!,
    transaction: transaction,
  );
  if (evento == null) return false;
  final cliente = await EventClient.db.findById(
    session,
    evento.clientId,
    transaction: transaction,
  );
  final telefono = cliente?.phone;
  if (cliente == null || telefono == null || telefono.isEmpty) return false;
  await encolarWhatsapp(
    session,
    tenantId: cita.tenantId,
    telefono: telefono,
    plantilla: recordatorio ? 'cita_recordatorio' : 'cita_confirmacion',
    parametros: [
      cliente.name,
      _etiquetaTipo(cita.type),
      _cuando(cita.startsAt),
      cita.place ?? 'por confirmar',
    ],
    eventId: evento.id,
    transaction: transaction,
  );
  return true;
}

/// Manda el recordatorio de 24 h a las citas que ya les toca. Devuelve
/// cuántas encoló.
Future<int> enviarRecordatoriosDeCitas(Session session, DateTime ahora) async {
  final proximas = await Appointment.db.find(
    session,
    where: (t) =>
        (t.startsAt > ahora.toUtc()) &
        (t.startsAt <= ahora.toUtc().add(const Duration(hours: 24))) &
        t.reminderSentAt.equals(null),
  );
  var n = 0;
  for (final c in proximas.where((c) => necesitaRecordatorio(c, ahora))) {
    await session.db.transaction((tx) async {
      final encolado = await encolarAvisoDeCita(
        session,
        c,
        recordatorio: true,
        transaction: tx,
      );
      await Appointment.db.updateRow(
        session,
        c.copyWith(
          reminderSentAt: ahora.toUtc(),
          confirmation: encolado
              ? ConfirmacionCita.recordatorioEnviado
              : c.confirmation,
          updatedAt: ahora.toUtc(),
        ),
        transaction: tx,
      );
      if (encolado) n++;
    });
  }
  return n;
}

/// Agenda de citas (CLAUDE.md sección 9). El coordinador solo ve las suyas y
/// las de sus eventos asignados; el admin ve todas.
class CitasEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<CitaInfo>> listar(
    Session session,
    DateTime desde,
    DateTime hasta,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('agenda'));
    var citas = await Appointment.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          (t.startsAt >= desde.toUtc()) &
          (t.startsAt < hasta.toUtc()),
      orderByList: (t) => [t.startsAt.asc()],
    );
    if (!ctx.esAdmin) {
      final mios = await Event.db.find(session, where: ctx.filtroEventos);
      final ids = mios.map((e) => e.id).toSet();
      citas = citas
          .where(
            (c) =>
                c.responsibleUserId == ctx.userId ||
                (c.eventId != null && ids.contains(c.eventId)),
          )
          .toList();
    }
    return _info(session, ctx.tenantId, citas);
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
    ctx.exigir(ctx.tieneSeccion('agenda'));
    ctx.exigir(ctx.permisos.agendarCitas);
    if (eventId != null) await eventoOperable(session, ctx, eventId);
    final titulo = title.trim();
    if (titulo.isEmpty) throw _invalida('Escribe el motivo de la cita.');
    _validarDuracion(durationMinutes);
    // Un usuario solo agenda para sí mismo; el admin, para cualquiera.
    final responsable = ctx.esAdmin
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
    await _exigirSinChoque(session, ctx, nueva);

    return session.db.transaction((tx) async {
      var cita = await Appointment.db.insertRow(
        session,
        nueva,
        transaction: tx,
      );
      final avisado = await encolarAvisoDeCita(
        session,
        cita,
        recordatorio: false,
        transaction: tx,
      );
      if (avisado) {
        cita = await Appointment.db.updateRow(
          session,
          cita.copyWith(confirmation: ConfirmacionCita.enviada),
          transaction: tx,
        );
      }
      await _auditar(session, ctx, tx, cita.id!, 'create', null, {
        'type': type.name,
        'title': titulo,
        'startsAt': nueva.startsAt.toIso8601String(),
      });
      return cita;
    });
  }

  /// Mueve la cita a otra fecha u hora. Vuelve a avisar al cliente y reinicia
  /// su recordatorio.
  Future<Appointment> reagendar(
    Session session,
    UuidValue appointmentId,
    DateTime startsAt,
    int durationMinutes,
    String? place,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('agenda'));
    ctx.exigir(ctx.permisos.agendarCitas);
    final cita = await _operable(session, ctx, appointmentId);
    _validarDuracion(durationMinutes);
    final movida = cita.copyWith(
      startsAt: startsAt.toUtc(),
      durationMinutes: durationMinutes,
      place: (place?.trim().isEmpty ?? true) ? null : place!.trim(),
      reminderSentAt: null,
      confirmation: ConfirmacionCita.sinConfirmar,
      status: cita.status == EstadoCita.cancelada
          ? EstadoCita.cancelada
          : EstadoCita.pendiente,
      updatedAt: DateTime.now().toUtc(),
    );
    await _exigirSinChoque(session, ctx, movida);
    return session.db.transaction((tx) async {
      var actualizada = await Appointment.db.updateRow(
        session,
        movida,
        transaction: tx,
      );
      if (await encolarAvisoDeCita(
        session,
        actualizada,
        recordatorio: false,
        transaction: tx,
      )) {
        actualizada = await Appointment.db.updateRow(
          session,
          actualizada.copyWith(confirmation: ConfirmacionCita.enviada),
          transaction: tx,
        );
      }
      await _auditar(
        session,
        ctx,
        tx,
        cita.id!,
        'reschedule',
        {'startsAt': cita.startsAt.toIso8601String()},
        {'startsAt': actualizada.startsAt.toIso8601String()},
      );
      return actualizada;
    });
  }

  /// Vuelve a mandar el WhatsApp de confirmación.
  Future<Appointment> reenviarConfirmacion(
    Session session,
    UuidValue appointmentId,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('agenda'));
    ctx.exigir(ctx.permisos.agendarCitas);
    final cita = await _operable(session, ctx, appointmentId);
    return session.db.transaction((tx) async {
      final enviado = await encolarAvisoDeCita(
        session,
        cita,
        recordatorio: false,
        transaction: tx,
      );
      if (!enviado) {
        throw _invalida(
          'Esta cita no tiene un cliente con WhatsApp para avisarle.',
        );
      }
      final actualizada = await Appointment.db.updateRow(
        session,
        cita.copyWith(
          confirmation: ConfirmacionCita.enviada,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, cita.id!, 'resend_confirmation', null, {
        'confirmation': 'enviada',
      });
      return actualizada;
    });
  }

  Future<Appointment> cambiarEstado(
    Session session,
    UuidValue appointmentId,
    EstadoCita status,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('agenda'));
    ctx.exigir(ctx.permisos.agendarCitas);
    final cita = await _operable(session, ctx, appointmentId);
    if (cita.status == status) return cita;
    return session.db.transaction((tx) async {
      final actualizada = await Appointment.db.updateRow(
        session,
        cita.copyWith(
          status: status,
          confirmation: status == EstadoCita.confirmada
              ? ConfirmacionCita.confirmada
              : cita.confirmation,
          updatedAt: DateTime.now().toUtc(),
        ),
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
    ctx.exigir(ctx.tieneSeccion('agenda'));
    ctx.exigir(ctx.permisos.agendarCitas);
    final cita = await _operable(session, ctx, appointmentId);
    await session.db.transaction((tx) async {
      await Appointment.db.deleteRow(session, cita, transaction: tx);
      await _auditar(session, ctx, tx, cita.id!, 'delete', {
        'title': cita.title,
      }, null);
    });
  }

  void _validarDuracion(int minutos) {
    if (minutos < 15 || minutos > 720) {
      throw _invalida('La duración debe ser de 15 minutos a 12 horas.');
    }
  }

  Future<void> _exigirSinChoque(
    Session session,
    ContextoEquipo ctx,
    Appointment cita,
  ) async {
    final delResponsable = await Appointment.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.responsibleUserId.equals(cita.responsibleUserId),
    );
    if (delResponsable.any((c) => c.id != cita.id && citasChocan(c, cita))) {
      throw AetherException(
        code: 'conflict',
        message: 'El responsable ya tiene una cita en ese horario.',
      );
    }
  }

  Future<List<CitaInfo>> _info(
    Session session,
    UuidValue tenantId,
    List<Appointment> citas,
  ) async {
    final eventoIds = {
      for (final c in citas)
        if (c.eventId != null) c.eventId!,
    };
    final eventos = eventoIds.isEmpty
        ? <Event>[]
        : await Event.db.find(
            session,
            where: (t) => t.id.inSet(eventoIds) & t.tenantId.equals(tenantId),
            include: Event.include(client: EventClient.include()),
          );
    final porEvento = {for (final e in eventos) e.id!: e};
    final userIds = {
      for (final c in citas)
        if (c.responsibleUserId != null) c.responsibleUserId!,
    };
    final usuarios = userIds.isEmpty
        ? <AppUser>[]
        : await AppUser.db.find(session, where: (t) => t.id.inSet(userIds));
    final nombres = {for (final u in usuarios) u.id!: u.name};
    return [
      for (final c in citas)
        CitaInfo(
          appointment: c,
          clientName: porEvento[c.eventId]?.client?.name,
          responsibleName: nombres[c.responsibleUserId],
          eventType: porEvento[c.eventId]?.type,
        ),
    ];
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
    if (!ctx.esAdmin) {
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
