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
import '../whatsapp/estado_mensaje.dart' as _iqrg198a;

/// Mensaje de WhatsApp en la cola de salida. Nunca se envia dentro de la
/// peticion del usuario: la cola lo procesa y reintenta (CLAUDE.md principio 7).
abstract class WhatsappMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WhatsappMessage._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.guestId,
    this.eventId,
    required this.toPhone,
    required this.template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    this.providerMessageId,
    int? attempts,
    this.lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : params = params ?? '[]',
       status = status ?? _iqrg198a.EstadoMensaje.encolado,
       attempts = attempts ?? 0,
       nextAttemptAt = nextAttemptAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory WhatsappMessage({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? guestId,
    _isc.UuidValue? eventId,
    required String toPhone,
    required String template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _WhatsappMessageImpl;

  factory WhatsappMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return WhatsappMessage(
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
      guestId: jsonSerialization['guestId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['guestId']),
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      toPhone: jsonSerialization['toPhone'] as String,
      template: jsonSerialization['template'] as String,
      params: jsonSerialization['params'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _iqrg198a.EstadoMensaje.fromJson(
              (jsonSerialization['status'] as String),
            ),
      providerMessageId: jsonSerialization['providerMessageId'] as String?,
      attempts: jsonSerialization['attempts'] as int?,
      lastError: jsonSerialization['lastError'] as String?,
      nextAttemptAt: jsonSerialization['nextAttemptAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextAttemptAt'],
            ),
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

  _isc.UuidValue? guestId;

  _isc.UuidValue? eventId;

  /// E.164.
  String toPhone;

  /// Plantilla aprobada por Meta.
  String template;

  /// JSON con los parametros de la plantilla.
  String params;

  _iqrg198a.EstadoMensaje status;

  /// Id del mensaje en Meta (idempotencia de los webhooks).
  String? providerMessageId;

  int attempts;

  String? lastError;

  DateTime nextAttemptAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [WhatsappMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WhatsappMessage copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? guestId,
    _isc.UuidValue? eventId,
    String? toPhone,
    String? template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WhatsappMessage',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (guestId != null) 'guestId': guestId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'toPhone': toPhone,
      'template': template,
      'params': params,
      'status': status.toJson(),
      if (providerMessageId != null) 'providerMessageId': providerMessageId,
      'attempts': attempts,
      if (lastError != null) 'lastError': lastError,
      'nextAttemptAt': nextAttemptAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WhatsappMessage',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (guestId != null) 'guestId': guestId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'toPhone': toPhone,
      'template': template,
      'params': params,
      'status': status.toJson(),
      if (providerMessageId != null) 'providerMessageId': providerMessageId,
      'attempts': attempts,
      if (lastError != null) 'lastError': lastError,
      'nextAttemptAt': nextAttemptAt.toJson(),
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

class _WhatsappMessageImpl extends WhatsappMessage {
  _WhatsappMessageImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? guestId,
    _isc.UuidValue? eventId,
    required String toPhone,
    required String template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         guestId: guestId,
         eventId: eventId,
         toPhone: toPhone,
         template: template,
         params: params,
         status: status,
         providerMessageId: providerMessageId,
         attempts: attempts,
         lastError: lastError,
         nextAttemptAt: nextAttemptAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [WhatsappMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WhatsappMessage copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? guestId = _Undefined,
    Object? eventId = _Undefined,
    String? toPhone,
    String? template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    Object? providerMessageId = _Undefined,
    int? attempts,
    Object? lastError = _Undefined,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WhatsappMessage(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      guestId: guestId is _isc.UuidValue? ? guestId : this.guestId,
      eventId: eventId is _isc.UuidValue? ? eventId : this.eventId,
      toPhone: toPhone ?? this.toPhone,
      template: template ?? this.template,
      params: params ?? this.params,
      status: status ?? this.status,
      providerMessageId: providerMessageId is String?
          ? providerMessageId
          : this.providerMessageId,
      attempts: attempts ?? this.attempts,
      lastError: lastError is String? ? lastError : this.lastError,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
