import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../events/tipos_evento.dart';
import '../notificaciones/notificar.dart';
import '../programa/programa_endpoint.dart' show ordenarPrograma;
import 'invitados.dart';
import 'invitados_servicio.dart';

/// Un invitado a cargar, sin id (alta manual o importación CSV).
Guest invitadoNuevo(
  UuidValue tenantId,
  UuidValue eventId,
  String name,
  String? phone,
  int seats,
  String? table, [
  String? personalMessage,
]) {
  final nombre = name.trim();
  final mensaje = personalMessage?.trim() ?? '';
  if (mensaje.length > 500) {
    throw AetherException(
      code: 'invalid_request',
      message: 'El texto para $nombre admite hasta 500 letras.',
    );
  }
  if (nombre.isEmpty) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Escribe el nombre del invitado.',
    );
  }
  if (seats < 1 || seats > 50) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Los lugares deben ser de 1 a 50.',
    );
  }
  final telefono = (phone == null || phone.trim().isEmpty)
      ? null
      : dom.normalizarTelefono(phone);
  if (phone != null && phone.trim().isNotEmpty && telefono == null) {
    throw AetherException(
      code: 'invalid_request',
      message: 'El teléfono de $nombre no es válido.',
    );
  }
  return Guest(
    tenantId: tenantId,
    eventId: eventId,
    name: nombre,
    phone: telefono,
    seatsAssigned: seats,
    tableLabel: (table?.trim().isEmpty ?? true) ? null : table!.trim(),
    personalMessage: mensaje.isEmpty ? null : mensaje,
  );
}

/// Lista de invitados del evento para el panel.
class InvitadosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<InvitadoInfo>> listar(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return infoDeInvitados(session, ctx.tenantId, eventId);
  }

  /// Agrega varios invitados de una vez (uno solo, o una importación CSV).
  /// Si alguno es inválido o repetido no se guarda ninguno.
  Future<List<InvitadoInfo>> agregar(
    Session session,
    UuidValue eventId,
    List<NuevoInvitado> invitados,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    await agregarInvitadosAlEvento(
      session,
      evento,
      invitados,
      Actor.equipo(ctx.userId),
    );
    return infoDeInvitados(session, ctx.tenantId, eventId);
  }

  /// Encola la invitación por WhatsApp para quienes tienen teléfono, no
  /// pidieron BAJA y aún no la reciben.
  Future<int> enviarInvitaciones(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return encolarInvitaciones(session, evento, Actor.equipo(ctx.userId));
  }

  /// Edita un invitado: nombre, teléfono, lugares y mesa.
  Future<InvitadoInfo> actualizar(
    Session session,
    UuidValue guestId,
    String name,
    String? phone,
    int seats,
    String? tableLabel, [
    String? personalMessage,
  ]) async {
    final ctx = await requerirEquipo(session);
    final evento = await _eventoDelInvitado(session, ctx, guestId);
    return actualizarInvitadoDelEvento(
      session,
      evento,
      guestId,
      name,
      phone,
      seats,
      tableLabel,
      Actor.equipo(ctx.userId),
      personalMessage: personalMessage,
    );
  }

  /// Recordatorio por WhatsApp a quienes no han respondido.
  Future<int> recordarPendientes(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return encolarRecordatorios(session, evento, Actor.equipo(ctx.userId));
  }

  Future<void> eliminar(Session session, UuidValue guestId) async {
    final ctx = await requerirEquipo(session);
    final evento = await _eventoDelInvitado(session, ctx, guestId);
    await eliminarInvitadoDelEvento(
      session,
      evento,
      guestId,
      Actor.equipo(ctx.userId),
    );
  }

  Future<Event> _eventoDelInvitado(
    Session session,
    ContextoEquipo ctx,
    UuidValue guestId,
  ) async {
    final g = await Guest.db.findFirstRow(
      session,
      where: (t) => t.id.equals(guestId) & t.tenantId.equals(ctx.tenantId),
    );
    if (g == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El invitado no existe.',
      );
    }
    return eventoOperable(session, ctx, g.eventId);
  }
}

Future<List<InvitadoInfo>> infoDeInvitados(
  Session session,
  UuidValue tenantId,
  UuidValue eventId,
) async {
  final invitados = await Guest.db.find(
    session,
    where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(tenantId),
    orderByList: (t) => [t.name.asc()],
  );
  final entradas = await GuestCheckin.db.find(
    session,
    where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(tenantId),
  );
  final dentro = <UuidValue, int>{};
  for (final c in entradas) {
    dentro[c.guestId] = (dentro[c.guestId] ?? 0) + c.people;
  }
  return [
    for (final g in invitados)
      InvitadoInfo(
        guest: g,
        token: tokenDeInvitado(session, g.id!),
        entered: dentro[g.id] ?? 0,
      ),
  ];
}

/// Invitación pública: el invitado abre su link, ve el evento y responde.
class RsvpEndpoint extends Endpoint {
  Future<Guest> _invitado(Session session, String token) async {
    final id = idDeTokenDeInvitado(session, token);
    final g = id == null ? null : await Guest.db.findById(session, id);
    if (g == null) {
      throw AetherException(
        code: 'invalid_link',
        message: 'Esta invitación no es válida.',
      );
    }
    return g;
  }

  Future<Invitacion> invitacion(Session session, String token) async {
    final g = await _invitado(session, token);
    final evento = await Event.db.findById(session, g.eventId);
    final tenant = await Tenant.db.findById(session, g.tenantId);
    return Invitacion(
      guestName: g.name,
      tenantName: tenant?.name ?? '',
      tenantSubdomain: tenant?.subdomain,
      logoUrl: tenant?.logoUrl,
      logoOnLightUrl: tenant?.logoOnLightUrl,
      secondaryColor: tenant?.secondaryColor,
      heroImageUrl: tenant?.siteHeroImageUrl,
      primaryColor: tenant?.primaryColor,
      eventType: evento!.type,
      eventTypeName: await nombreDeTipo(session, g.tenantId, evento.type),
      date: evento.date,
      place: evento.place,
      seatsAssigned: g.seatsAssigned,
      rsvp: g.rsvp,
      seatsConfirmed: g.seatsConfirmed,
      tableLabel: g.tableLabel,
      personalMessage: g.personalMessage,
      message: evento.inviteMessage,
      dressCode: evento.inviteDressCode,
      giftLinks: evento.inviteGiftLinks ?? const [],
      program: [
        for (final p in ordenarPrograma(
          await ProgramItem.db.find(
            session,
            where: (t) =>
                t.eventId.equals(g.eventId) & t.tenantId.equals(g.tenantId),
          ),
        ))
          PortalPrograma(
            minuteOfDay: p.minuteOfDay,
            title: p.title,
            notes: p.notes,
          ),
      ],
      token: token,
    );
  }

  /// La página de la invitación avisa que el invitado la abrió (desde el
  /// navegador, no al generar la vista previa de WhatsApp): guarda la primera
  /// y la última vez y cuántas veces.
  Future<void> marcarAbierta(Session session, String token) async {
    final g = await _invitado(session, token);
    final ahora = DateTime.now().toUtc();
    await Guest.db.updateRow(
      session,
      g.copyWith(
        openedAt: g.openedAt ?? ahora,
        lastOpenedAt: ahora,
        openCount: g.openCount + 1,
      ),
    );
  }

  /// El invitado confirma (`asistira` con [personas] de 1 a sus lugares) o
  /// avisa que no podrá asistir. Escribe el mismo estado que el bot de WhatsApp.
  Future<Invitacion> responder(
    Session session,
    String token,
    bool asistira,
    int personas,
  ) async {
    final g = await _invitado(session, token);
    if (asistira && (personas < 1 || personas > g.seatsAssigned)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Puedes confirmar de 1 a ${g.seatsAssigned} lugares.',
      );
    }
    await session.db.transaction((tx) async {
      await Guest.db.updateRow(
        session,
        g.copyWith(
          rsvp: asistira ? EstadoRsvp.confirmado : EstadoRsvp.noAsistira,
          respondedAt: DateTime.now().toUtc(),
          seatsConfirmed: asistira ? personas : 0,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: g.tenantId,
        actor: const Actor.cliente(),
        entity: 'guest',
        entityId: g.id!,
        action: 'rsvp',
        before: {'rsvp': g.rsvp.name},
        after: {
          'rsvp': asistira ? 'confirmado' : 'noAsistira',
          'seats': personas,
        },
        transaction: tx,
      );
    });
    await notificar(
      session,
      tenantId: g.tenantId,
      eventId: g.eventId,
      tipo: 'invitado_rsvp',
      titulo: asistira
          ? '${g.name} confirmó su asistencia'
          : '${g.name} no podrá asistir',
      cuerpo: asistira
          ? (personas == 1 ? '1 persona' : '$personas personas')
          : 'Avisó por su invitación.',
    );
    return invitacion(session, token);
  }
}

/// Check-in con QR en la puerta (CLAUDE.md sección 9).
class CheckinEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lista para descargar antes del evento y validar sin señal.
  Future<List<InvitadoInfo>> lista(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('checkin'));
    await eventoOperable(session, ctx, eventId);
    return infoDeInvitados(session, ctx.tenantId, eventId);
  }

  Future<ResultadoCheckin> registrar(
    Session session,
    UuidValue eventId,
    String token,
    int personas,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('checkin'));
    await eventoOperable(session, ctx, eventId);
    final id = idDeTokenDeInvitado(session, dom.tokenDeQrInvitado(token));
    final g = id == null
        ? null
        : await Guest.db.findFirstRow(
            session,
            where: (t) =>
                t.id.equals(id) &
                t.eventId.equals(eventId) &
                t.tenantId.equals(ctx.tenantId),
          );
    if (g == null) {
      throw AetherException(
        code: 'invalid_link',
        message: 'Este QR no corresponde a este evento.',
      );
    }
    return session.db.transaction((tx) async {
      final previas = await GuestCheckin.db.find(
        session,
        where: (t) => t.guestId.equals(g.id!),
        transaction: tx,
      );
      final yaDentro = previas.fold<int>(0, (s, c) => s + c.people);
      final d = decidirEntrada(
        guest: g,
        yaDentro: yaDentro,
        personas: personas,
      );
      if (d.entered > 0) {
        await GuestCheckin.db.insertRow(
          session,
          GuestCheckin(
            tenantId: ctx.tenantId,
            guestId: g.id!,
            eventId: eventId,
            people: d.entered,
            scannedByUserId: ctx.userId,
          ),
          transaction: tx,
        );
        await registrarAuditoria(
          session,
          tenantId: ctx.tenantId,
          actor: Actor.equipo(ctx.userId),
          entity: 'guest',
          entityId: g.id!,
          action: 'checkin',
          after: {'people': d.entered, 'total': yaDentro + d.entered},
          transaction: tx,
        );
      }
      return ResultadoCheckin(
        status: d.status,
        guestName: g.name,
        entered: d.entered,
        alreadyIn: yaDentro,
        allowed: lugaresPermitidos(g),
        message: d.message,
      );
    });
  }
}
