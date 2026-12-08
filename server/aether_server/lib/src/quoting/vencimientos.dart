import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';

/// Días que una cotización enviada sigue vigente (CLAUDE.md sección 5).
const int diasVigenciaCotizacion = 15;

/// Marca como vencidas las cotizaciones enviadas hace más de
/// [diasVigenciaCotizacion] días. Si el evento seguía en `cotizado` y ya no le
/// queda ninguna cotización enviada o aceptada, pasa a `perdido`; el planeador
/// puede reabrirlo. Devuelve cuántas cotizaciones venció. [ahora] llega como
/// parámetro para poder probarlo.
Future<int> vencerCotizaciones(Session session, DateTime ahora) async {
  // La vigencia es de cada planeador.
  final enviadas = await Quote.db.find(
    session,
    where: (t) => t.status.equals(EstadoCotizacion.enviada),
  );
  final dias = <UuidValue, int>{};
  for (final t in await Tenant.db.find(session)) {
    dias[t.id!] = t.quoteValidityDays;
  }
  final viejas = [
    for (final q in enviadas)
      if (q.sentAt != null &&
          q.sentAt!.isBefore(
            ahora.toUtc().subtract(
              Duration(days: dias[q.tenantId] ?? diasVigenciaCotizacion),
            ),
          ))
        q,
  ];
  var vencidas = 0;
  for (final anterior in viejas) {
    final vencida = await session.db.transaction((tx) async {
      final q = await Quote.db.findFirstRow(
        session,
        where: (t) => t.id.equals(anterior.id!),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (q == null ||
          q.status != EstadoCotizacion.enviada ||
          q.sentAt != anterior.sentAt) {
        return false;
      }
      await Quote.db.updateRow(
        session,
        q.copyWith(
          status: EstadoCotizacion.vencida,
          updatedAt: ahora.toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: q.tenantId,
        actor: const Actor.sistema(),
        entity: 'quote',
        entityId: q.id!,
        action: 'status_change',
        before: {'status': 'enviada'},
        after: {'status': 'vencida'},
        transaction: tx,
      );

      final evento = await Event.db.findFirstRow(
        session,
        where: (t) => t.id.equals(q.eventId) & t.tenantId.equals(q.tenantId),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (evento == null || evento.status != EstadoEvento.cotizado) return true;
      final vigentes = await Quote.db.count(
        session,
        where: (t) =>
            t.eventId.equals(evento.id!) &
            t.id.notEquals(q.id!) &
            t.status.inSet({
              EstadoCotizacion.enviada,
              EstadoCotizacion.aceptada,
            }),
        transaction: tx,
      );
      if (vigentes > 0) return true;
      await Event.db.updateRow(
        session,
        evento.copyWith(
          status: EstadoEvento.perdido,
          updatedAt: ahora.toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: q.tenantId,
        actor: const Actor.sistema(),
        entity: 'event',
        entityId: evento.id!,
        action: 'status_change',
        before: {'status': 'cotizado'},
        after: {'status': 'perdido', 'reason': 'Cotización vencida'},
        transaction: tx,
      );
      return true;
    });
    if (vencida) vencidas++;
  }
  return vencidas;
}
