import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

Future<void> registrarAuditoria(
  Session session, {
  required UuidValue tenantId,
  required String entity,
  required UuidValue entityId,
  required String action,
  Map<String, Object?>? before,
  Map<String, Object?>? after,
  UuidValue? userId,
  Transaction? transaction,
}) async {
  await AuditLog.db.insertRow(
    session,
    AuditLog(
      tenantId: tenantId,
      entity: entity,
      entityId: entityId,
      action: action,
      before: before == null ? null : jsonEncode(before),
      after: after == null ? null : jsonEncode(after),
      userId: userId,
    ),
    transaction: transaction,
  );
}
