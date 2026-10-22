/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aether_client/src/protocol/protocol.dart' as _i4vlbx5d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../tenants/tenant.dart' as _ieya62zs;

/// Historial de cambios: quién, cuándo, antes y después.
/// Ver CLAUDE.md sección 1, principio 5.
abstract class AuditLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditLog._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.entity,
    required this.entityId,
    required this.action,
    this.before,
    this.after,
    required this.actor,
    this.userId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AuditLog({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String entity,
    required _isc.UuidValue entityId,
    required String action,
    String? before,
    String? after,
    required String actor,
    _isc.UuidValue? userId,
    DateTime? createdAt,
  }) = _AuditLogImpl;

  factory AuditLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLog(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      entity: jsonSerialization['entity'] as String,
      entityId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['entityId'],
      ),
      action: jsonSerialization['action'] as String,
      before: jsonSerialization['before'] as String?,
      after: jsonSerialization['after'] as String?,
      actor: jsonSerialization['actor'] as String,
      userId: jsonSerialization['userId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  /// Nombre de la tabla afectada, p. ej. "quote" o "event".
  String entity;

  _isc.UuidValue entityId;

  /// "create", "status_change", "freeze"...
  String action;

  /// JSON del estado relevante antes y después del cambio.
  String? before;

  String? after;

  /// "team" (equipo del planeador), "aether" (super admin), "client" (link
  /// del portal) o "system".
  String actor;

  /// AppUser que hizo el cambio; nulo si fue el cliente o el sistema.
  _isc.UuidValue? userId;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditLog copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? entity,
    _isc.UuidValue? entityId,
    String? action,
    String? before,
    String? after,
    String? actor,
    _isc.UuidValue? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'entity': entity,
      'entityId': entityId.toJson(),
      'action': action,
      if (before != null) 'before': before,
      if (after != null) 'after': after,
      'actor': actor,
      if (userId != null) 'userId': userId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'entity': entity,
      'entityId': entityId.toJson(),
      'action': action,
      if (before != null) 'before': before,
      if (after != null) 'after': after,
      'actor': actor,
      if (userId != null) 'userId': userId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditLogImpl extends AuditLog {
  _AuditLogImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String entity,
    required _isc.UuidValue entityId,
    required String action,
    String? before,
    String? after,
    required String actor,
    _isc.UuidValue? userId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         entity: entity,
         entityId: entityId,
         action: action,
         before: before,
         after: after,
         actor: actor,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditLog copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? entity,
    _isc.UuidValue? entityId,
    String? action,
    Object? before = _Undefined,
    Object? after = _Undefined,
    String? actor,
    Object? userId = _Undefined,
    DateTime? createdAt,
  }) {
    return AuditLog(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      before: before is String? ? before : this.before,
      after: after is String? ? after : this.after,
      actor: actor ?? this.actor,
      userId: userId is _isc.UuidValue? ? userId : this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
