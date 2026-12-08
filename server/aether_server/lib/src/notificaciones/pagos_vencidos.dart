import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'notificar.dart';

/// Avisa (una sola vez por pago) de los pagos pendientes cuya fecha ya pasó.
/// Solo a quien ve dinero y puede ver el evento. Devuelve cuántos revisó.
Future<int> avisarPagosVencidos(Session session, DateTime ahora) async {
  final hoy = DateTime.utc(ahora.year, ahora.month, ahora.day);
  final vencidos = await EventPayment.db.find(
    session,
    where: (t) => t.status.equals(EstadoPago.pendiente) & (t.dueDate < hoy),
    include: EventPayment.include(event: Event.include()),
  );
  for (final p in vencidos) {
    final evento = p.event;
    final cliente = evento == null
        ? null
        : await EventClient.db.findById(session, evento.clientId);
    await notificar(
      session,
      tenantId: p.tenantId,
      eventId: p.eventId,
      tipo: 'pago_vencido',
      titulo: 'Pago vencido: ${cliente?.name ?? 'evento'}',
      cuerpo:
          '${p.concept} · ${dom.formatoMxn(p.amount)} · '
          'venció el ${dom.formatoFechaEvento(p.dueDate)}',
      soloDinero: true,
      clave: 'pago_vencido:${p.id}',
    );
  }
  return vencidos.length;
}
