import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Crea en el evento los pendientes base del planeador (P23). Debe llamarse
/// dentro de la transacción que crea el evento.
Future<void> crearChecklistBase(
  Session session,
  Tenant tenant,
  Event evento,
  Transaction tx,
) async {
  final base = tenant.baseChecklist ?? const <String>[];
  if (base.isEmpty) return;
  await EventTask.db.insert(
    session,
    [
      for (final titulo in base)
        EventTask(tenantId: tenant.id!, eventId: evento.id!, title: titulo),
    ],
    transaction: tx,
  );
}
