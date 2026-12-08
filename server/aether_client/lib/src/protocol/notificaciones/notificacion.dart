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

/// Aviso para una persona del equipo (campana del panel). Se crea una fila
/// por destinatario: cada quien la lee a su tiempo.
abstract class Notificacion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Notificacion._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.userId,
    this.eventId,
    required this.kind,
    required this.title,
    required this.body,
    this.dedupeKey,
    this.readAt,
    this.pushedAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Notificacion({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue userId,
    _isc.UuidValue? eventId,
    required String kind,
    required String title,
    required String body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  }) = _NotificacionImpl;

  factory Notificacion.fromJson(Map<String, dynamic> jsonSerialization) {
    return Notificacion(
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
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      kind: jsonSerialization['kind'] as String,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      dedupeKey: jsonSerialization['dedupeKey'] as String?,
      readAt: jsonSerialization['readAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['readAt']),
      pushedAt: jsonSerialization['pushedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['pushedAt']),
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

  _isc.UuidValue userId;

  /// Evento al que lleva al tocarla (opcional).
  _isc.UuidValue? eventId;

  /// nuevo_prospecto, cambio_cliente, cotizacion_aceptada,
  /// cotizacion_rechazada, cita_confirmada, cita_reagendar, invitado_rsvp,
  /// pago_vencido.
  String kind;

  String title;

  String body;

  /// Evita repetir el mismo aviso a la misma persona (p. ej. un pago vencido).
  String? dedupeKey;

  DateTime? readAt;

  /// Cuándo se mandó al celular; nulo = pendiente o sin push configurado.
  DateTime? pushedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Notificacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Notificacion copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? userId,
    _isc.UuidValue? eventId,
    String? kind,
    String? title,
    String? body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Notificacion',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'userId': userId.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'kind': kind,
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      if (readAt != null) 'readAt': readAt?.toJson(),
      if (pushedAt != null) 'pushedAt': pushedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Notificacion',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'userId': userId.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'kind': kind,
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      if (readAt != null) 'readAt': readAt?.toJson(),
      if (pushedAt != null) 'pushedAt': pushedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificacionImpl extends Notificacion {
  _NotificacionImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue userId,
    _isc.UuidValue? eventId,
    required String kind,
    required String title,
    required String body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         userId: userId,
         eventId: eventId,
         kind: kind,
         title: title,
         body: body,
         dedupeKey: dedupeKey,
         readAt: readAt,
         pushedAt: pushedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Notificacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Notificacion copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? userId,
    Object? eventId = _Undefined,
    String? kind,
    String? title,
    String? body,
    Object? dedupeKey = _Undefined,
    Object? readAt = _Undefined,
    Object? pushedAt = _Undefined,
    DateTime? createdAt,
  }) {
    return Notificacion(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      userId: userId ?? this.userId,
      eventId: eventId is _isc.UuidValue? ? eventId : this.eventId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      dedupeKey: dedupeKey is String? ? dedupeKey : this.dedupeKey,
      readAt: readAt is DateTime? ? readAt : this.readAt,
      pushedAt: pushedAt is DateTime? ? pushedAt : this.pushedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
