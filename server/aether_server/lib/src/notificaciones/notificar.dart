import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Avisa al equipo del planeador. Solo a quien puede ver el evento (por su
/// asignación y tipo) y, si [soloDinero], a quien ve dinero. Nunca rompe la
/// acción que lo dispara: si algo falla, solo se registra en el log.
/// [clave] evita repetir el aviso a la misma persona.
Future<void> notificar(
  Session session, {
  required UuidValue tenantId,
  required String tipo,
  required String titulo,
  required String cuerpo,
  UuidValue? eventId,
  bool soloDinero = false,
  String? clave,
}) async {
  try {
    final evento = eventId == null
        ? null
        : await Event.db.findFirstRow(
            session,
            where: (t) => t.id.equals(eventId) & t.tenantId.equals(tenantId),
          );
    final equipo = await AppUser.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(tenantId) &
          t.active.equals(true) &
          t.role.inSet(rolesDeEquipo),
    );
    for (final usuario in equipo) {
      final ctx = ContextoEquipo(usuario);
      if (evento != null && !ctx.puedeVerEvento(evento)) continue;
      if (soloDinero && !ctx.veDinero) continue;
      if (clave != null &&
          await Notificacion.db.findFirstRow(
                session,
                where: (t) =>
                    t.userId.equals(usuario.id!) & t.dedupeKey.equals(clave),
              ) !=
              null) {
        continue;
      }
      await Notificacion.db.insertRow(
        session,
        Notificacion(
          tenantId: tenantId,
          userId: usuario.id!,
          eventId: eventId,
          kind: tipo,
          title: titulo,
          body: cuerpo,
          dedupeKey: clave,
        ),
      );
    }
  } on Exception catch (e, pila) {
    session.log(
      'No se pudo crear la notificación "$tipo": $e',
      level: LogLevel.warning,
      exception: e,
      stackTrace: pila,
    );
  }
}
