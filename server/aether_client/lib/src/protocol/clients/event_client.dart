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

/// Cliente final de un planeador (quien organiza su evento). Se llama
/// `EventClient` porque `Client` es un nombre reservado de Serverpod.
/// Ver CLAUDE.md sección 11.
abstract class EventClient
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventClient._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.phone,
    this.email,
    this.origin,
    this.utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventClient({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventClientImpl;

  factory EventClient.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventClient(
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
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      email: jsonSerialization['email'] as String?,
      origin: jsonSerialization['origin'] as String?,
      utmSource: jsonSerialization['utmSource'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  String name;

  String? phone;

  String? email;

  /// De dónde llegó: "pagina_web", "link_registro", "manual"...
  String? origin;

  /// Canal de la campaña que lo trajo (utm_source).
  String? utmSource;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [EventClient]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventClient copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventClient',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventClient',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventClientImpl extends EventClient {
  _EventClientImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         phone: phone,
         email: email,
         origin: origin,
         utmSource: utmSource,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventClient]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventClient copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? phone = _Undefined,
    Object? email = _Undefined,
    Object? origin = _Undefined,
    Object? utmSource = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventClient(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      email: email is String? ? email : this.email,
      origin: origin is String? ? origin : this.origin,
      utmSource: utmSource is String? ? utmSource : this.utmSource,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
