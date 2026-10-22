import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Quién hizo un cambio, para `audit_log` (ver CLAUDE.md sección 1, principio 5).
class Actor {
  const Actor.equipo(UuidValue this.userId) : tipo = 'team';
  const Actor.aether(UuidValue this.userId) : tipo = 'aether';
  const Actor.cliente() : tipo = 'client', userId = null;
  const Actor.sistema() : tipo = 'system', userId = null;

  final String tipo;
  final UuidValue? userId;
}

Future<void> registrarAuditoria(
  Session session, {
  required UuidValue tenantId,
  required Actor actor,
  required String entity,
  required UuidValue entityId,
  required String action,
  Map<String, Object?>? before,
  Map<String, Object?>? after,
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
      actor: actor.tipo,
      userId: actor.userId,
    ),
    transaction: transaction,
  );
}
