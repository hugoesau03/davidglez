import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';
import '../whatsapp/cola_whatsapp.dart';
import 'invitados.dart';
import 'invitados_endpoint.dart' show infoDeInvitados, invitadoNuevo;

/// Lugares máximos que se pueden repartir entre invitados: los de la
/// cotización vigente o, si no hay, los del evento. Nulo = sin tope.
Future<int?> cupoDeInvitados(Session session, Event evento) async {
  final quotes = await Quote.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.status.inSet({EstadoCotizacion.aceptada, EstadoCotizacion.enviada}),
    orderByList: (t) => [t.version.desc()],
  );
  if (quotes.isNotEmpty) {
    return quotes
        .firstWhere(
          (q) => q.status == EstadoCotizacion.aceptada,
          orElse: () => quotes.first,
        )
        .guests;
  }
  return evento.guests;
}

AetherException _invalida(String mensaje) =>
    AetherException(code: 'invalid_request', message: mensaje);

/// Revisa que los lugares totales no pasen del cupo.
void exigirCupo(int? cupo, int lugaresTotales) {
  if (cupo != null && lugaresTotales > cupo) {
    throw _invalida(
      'Tus invitados suman $lugaresTotales lugares y tu evento es de $cupo. '
      'Ajusta los lugares o habla con tu planeador.',
    );
  }
}

/// Agrega invitados al evento. Rechaza teléfonos repetidos (entre sí o con los
/// ya cargados) y que se pase el cupo. Todo o nada.
Future<void> agregarInvitadosAlEvento(
  Session session,
  Event evento,
  List<NuevoInvitado> invitados,
  Actor actor,
) async {
  if (invitados.isEmpty || invitados.length > 1000) {
    throw _invalida('Agrega de 1 a 1000 invitados por vez.');
  }
  final nuevos = [
    for (final i in invitados)
      invitadoNuevo(
        evento.tenantId,
        evento.id!,
        i.name,
        i.phone,
        i.seats,
        i.tableLabel,
        i.personalMessage,
      ),
  ];
  final existentes = await Guest.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
  );
  final telefonos = {
    for (final g in existentes)
      if (g.phone != null) g.phone!,
  };
  for (final n in nuevos) {
    if (n.phone != null && !telefonos.add(n.phone!)) {
      throw _invalida('El teléfono de ${n.name} está repetido.');
    }
  }
  exigirCupo(
    await cupoDeInvitados(session, evento),
    existentes.fold<int>(0, (s, g) => s + g.seatsAssigned) +
        nuevos.fold<int>(0, (s, g) => s + g.seatsAssigned),
  );
  await session.db.transaction((tx) async {
    final guardados = await Guest.db.insert(session, nuevos, transaction: tx);
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: guardados.first.id!,
      action: 'create',
      after: {'eventId': evento.id.toString(), 'count': guardados.length},
      transaction: tx,
    );
  });
}

/// Edita un invitado del evento; mismas reglas de cupo y teléfono repetido.
Future<InvitadoInfo> actualizarInvitadoDelEvento(
  Session session,
  Event evento,
  UuidValue guestId,
  String name,
  String? phone,
  int seats,
  String? tableLabel,
  Actor actor, {

  /// Nulo = no se cambia; vacío = se quita.
  String? personalMessage,
}) async {
  final g = await Guest.db.findFirstRow(
    session,
    where: (t) =>
        t.id.equals(guestId) &
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId),
  );
  if (g == null) {
    throw AetherException(code: 'not_found', message: 'El invitado no existe.');
  }
  final nuevo = invitadoNuevo(
    evento.tenantId,
    evento.id!,
    name,
    phone,
    seats,
    tableLabel,
    personalMessage ?? g.personalMessage,
  );
  if (g.seatsConfirmed != null && seats < g.seatsConfirmed!) {
    throw _invalida('Ya confirmó ${g.seatsConfirmed} lugares.');
  }
  final otros = await Guest.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.id.notEquals(guestId),
  );
  if (nuevo.phone != null && otros.any((o) => o.phone == nuevo.phone)) {
    throw _invalida('El teléfono de ${nuevo.name} está repetido.');
  }
  exigirCupo(
    await cupoDeInvitados(session, evento),
    otros.fold<int>(0, (s, o) => s + o.seatsAssigned) + seats,
  );
  await session.db.transaction((tx) async {
    await Guest.db.updateRow(
      session,
      g.copyWith(
        name: nuevo.name,
        phone: nuevo.phone,
        seatsAssigned: nuevo.seatsAssigned,
        tableLabel: nuevo.tableLabel,
        personalMessage: nuevo.personalMessage,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: tx,
    );
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: g.id!,
      action: 'update',
      before: {
        'eventId': evento.id.toString(),
        'name': g.name,
        'seats': g.seatsAssigned,
        'table': g.tableLabel,
      },
      after: {
        'eventId': evento.id.toString(),
        'name': nuevo.name,
        'seats': seats,
        'table': nuevo.tableLabel,
      },
      transaction: tx,
    );
  });
  return (await infoDeInvitados(
    session,
    evento.tenantId,
    evento.id!,
  )).firstWhere((i) => i.guest.id == g.id);
}

/// Quita un invitado y sus entradas registradas.
Future<void> eliminarInvitadoDelEvento(
  Session session,
  Event evento,
  UuidValue guestId,
  Actor actor,
) async {
  final g = await Guest.db.findFirstRow(
    session,
    where: (t) =>
        t.id.equals(guestId) &
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId),
  );
  if (g == null) {
    throw AetherException(code: 'not_found', message: 'El invitado no existe.');
  }
  await session.db.transaction((tx) async {
    await GuestCheckin.db.deleteWhere(
      session,
      where: (t) => t.guestId.equals(guestId),
      transaction: tx,
    );
    await Guest.db.deleteRow(session, g, transaction: tx);
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: guestId,
      action: 'delete',
      before: {
        'eventId': evento.id.toString(),
        'name': g.name,
        'table': g.tableLabel,
      },
      transaction: tx,
    );
  });
}

/// Encola la invitación de WhatsApp a quienes aún no la reciben. Devuelve
/// cuántas encoló; repetirlo no duplica.
Future<int> encolarInvitaciones(
  Session session,
  Event evento,
  Actor actor,
) async {
  final base = await urlDelSitio(session, evento.tenantId);
  final pendientes = await Guest.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.rsvp.equals(EstadoRsvp.pendiente) &
        t.optOut.equals(false) &
        t.phone.notEquals(null),
  );
  if (pendientes.isEmpty) return 0;
  await session.db.transaction((tx) async {
    for (final g in pendientes) {
      await encolarWhatsapp(
        session,
        tenantId: evento.tenantId,
        telefono: g.phone!,
        plantilla: 'invitacion_evento',
        parametros: [
          g.name,
          evento.type,
          '$base/invitacion/${tokenDeInvitado(session, g.id!)}',
        ],
        guestId: g.id,
        eventId: evento.id,
        transaction: tx,
      );
      await Guest.db.updateRow(
        session,
        g.copyWith(rsvp: EstadoRsvp.enviado, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
    }
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: pendientes.first.id!,
      action: 'invite_queued',
      after: {'eventId': evento.id.toString(), 'count': pendientes.length},
      transaction: tx,
    );
  });
  return pendientes.length;
}

/// Recordatorio a quienes ya recibieron la invitación y no han respondido.
Future<int> encolarRecordatorios(
  Session session,
  Event evento,
  Actor actor,
) async {
  final base = await urlDelSitio(session, evento.tenantId);
  final sinResponder = await Guest.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.rsvp.equals(EstadoRsvp.enviado) &
        t.optOut.equals(false) &
        t.phone.notEquals(null),
  );
  if (sinResponder.isEmpty) return 0;
  await session.db.transaction((tx) async {
    for (final g in sinResponder) {
      await encolarWhatsapp(
        session,
        tenantId: evento.tenantId,
        telefono: g.phone!,
        plantilla: 'recordatorio_invitacion',
        parametros: [
          g.name,
          evento.type,
          '$base/invitacion/${tokenDeInvitado(session, g.id!)}',
        ],
        guestId: g.id,
        eventId: evento.id,
        transaction: tx,
      );
    }
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: sinResponder.first.id!,
      action: 'reminder_queued',
      after: {'eventId': evento.id.toString(), 'count': sinResponder.length},
      transaction: tx,
    );
  });
  return sinResponder.length;
}

/// Sitio del planeador en su subdominio (`https://davidgonzalez.aethereventos.mx`),
/// donde vive la página de cada invitación. Se configura con
/// `AETHER_SITE_URL` o `siteUrl` en passwords.yaml usando `{sub}` para el
/// subdominio (en desarrollo, `http://{sub}.localhost:3000`).
Future<String> urlDelSitio(Session session, UuidValue tenantId) async {
  final plantilla =
      Platform.environment['AETHER_SITE_URL'] ??
      session.passwords['siteUrl'] ??
      'https://{sub}.aethereventos.mx';
  final tenant = await Tenant.db.findById(session, tenantId);
  return plantilla.replaceAll('{sub}', tenant?.subdomain ?? '');
}
