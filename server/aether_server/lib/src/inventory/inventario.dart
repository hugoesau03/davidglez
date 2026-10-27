import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Disponible = total − en mantenimiento − reservado en eventos cuyo rango
/// (salida a regreso, inclusive) cubre [fecha]. Puede ser negativo: faltante.
DisponibilidadArticulo disponibilidadEn(
  InventoryItem item,
  List<InventoryReservation> reservas,
  DateTime fecha,
) {
  final dia = DateTime.utc(fecha.year, fecha.month, fecha.day);
  var reservado = 0;
  for (final r in reservas) {
    if (r.itemId != item.id) continue;
    if (!r.outDate.isAfter(dia) && !r.returnDate.isBefore(dia)) {
      reservado += r.quantity;
    }
  }
  return DisponibilidadArticulo(
    item: item,
    reserved: reservado,
    available: item.total - item.inMaintenance - reservado,
  );
}

/// Reemplaza las reservas del evento con las líneas de su cotización que
/// consumen inventario. Montaje el día anterior y regreso el día siguiente.
/// Debe llamarse dentro de la transacción [tx].
Future<void> reservarInventarioDelEvento(
  Session session,
  Event evento,
  Transaction tx,
) async {
  await liberarInventarioDelEvento(session, evento, tx);
  final quotes = await Quote.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        (t.status.equals(EstadoCotizacion.aceptada) |
            t.status.equals(EstadoCotizacion.enviada)),
    orderByList: (t) => [t.version.desc()],
    transaction: tx,
  );
  if (quotes.isEmpty) return;
  // Una aceptada manda sobre una enviada más reciente.
  final quote = quotes.firstWhere(
    (q) => q.status == EstadoCotizacion.aceptada,
    orElse: () => quotes.first,
  );
  final lineas = await QuoteLine.db.find(
    session,
    where: (t) =>
        t.quoteId.equals(quote.id!) & t.tenantId.equals(evento.tenantId),
    transaction: tx,
  );
  final porArticulo = <UuidValue, int>{};
  for (final l in lineas) {
    final id = l.inventoryItemId;
    if (id == null || l.quantity <= 0) continue;
    porArticulo[id] = (porArticulo[id] ?? 0) + l.quantity;
  }
  final fecha = DateTime.utc(
    evento.date.year,
    evento.date.month,
    evento.date.day,
  );
  for (final e in porArticulo.entries) {
    final articulo = await InventoryItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(e.key) & t.tenantId.equals(evento.tenantId),
      transaction: tx,
    );
    if (articulo == null) continue;
    await InventoryReservation.db.insertRow(
      session,
      InventoryReservation(
        tenantId: evento.tenantId,
        itemId: e.key,
        eventId: evento.id!,
        quantity: e.value,
        outDate: fecha.subtract(const Duration(days: 1)),
        returnDate: fecha.add(const Duration(days: 1)),
      ),
      transaction: tx,
    );
  }
}

Future<void> liberarInventarioDelEvento(
  Session session,
  Event evento,
  Transaction tx,
) async {
  await InventoryReservation.db.deleteWhere(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
    transaction: tx,
  );
}
