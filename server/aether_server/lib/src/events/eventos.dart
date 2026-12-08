import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// El evento del tenant de la sesión que esta persona puede operar: el admin
/// todos; los demás, según sus permisos de asignación y tipo de evento.
Future<Event> eventoOperable(
  Session session,
  ContextoEquipo ctx,
  UuidValue eventId,
) async {
  final evento = await Event.db.findFirstRow(
    session,
    where: (t) => t.id.equals(eventId) & t.tenantId.equals(ctx.tenantId),
  );
  if (evento == null) {
    throw AetherException(code: 'not_found', message: 'El evento no existe.');
  }
  if (!ctx.puedeVerEvento(evento)) {
    throw AetherException(
      code: 'forbidden',
      message: 'No tienes acceso a este evento.',
    );
  }
  return evento;
}

/// El formulario de cotización del tenant que atiende este tipo de evento
/// (el más antiguo si hay varios); nulo si ninguno lo incluye.
Future<UuidValue?> formularioParaTipo(
  Session session,
  UuidValue tenantId,
  String tipo, {
  Transaction? transaction,
}) async {
  final formularios = await QuoteForm.db.find(
    session,
    where: (t) => t.tenantId.equals(tenantId),
    orderByList: (t) => [t.createdAt.asc()],
    transaction: transaction,
  );
  for (final f in formularios) {
    if (f.eventTypes?.contains(tipo) ?? false) return f.id;
  }
  return null;
}
