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
import '../agenda/confirmacion_cita.dart' as _ikhwtkt8;
import '../agenda/estado_cita.dart' as _is10hc4s;
import '../agenda/tipo_cita.dart' as _ikfpzdi7;
import '../events/event.dart' as _inam5zsn;
import '../tenants/tenant.dart' as _ieya62zs;

/// Cita de la agenda: visitas, degustaciones, pruebas y juntas.
/// Ver CLAUDE.md secciones 9 y 11.
abstract class Appointment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Appointment._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.eventId,
    this.event,
    this.responsibleUserId,
    required this.type,
    required this.title,
    required this.startsAt,
    int? durationMinutes,
    this.place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    this.reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : durationMinutes = durationMinutes ?? 60,
       status = status ?? _is10hc4s.EstadoCita.pendiente,
       confirmation = confirmation ?? _ikhwtkt8.ConfirmacionCita.sinConfirmar,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Appointment({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? responsibleUserId,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppointmentImpl;

  factory Appointment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Appointment(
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
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      event: jsonSerialization['event'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      responsibleUserId: jsonSerialization['responsibleUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['responsibleUserId'],
            ),
      type: _ikfpzdi7.TipoCita.fromJson((jsonSerialization['type'] as String)),
      title: jsonSerialization['title'] as String,
      startsAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int?,
      place: jsonSerialization['place'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _is10hc4s.EstadoCita.fromJson(
              (jsonSerialization['status'] as String),
            ),
      confirmation: jsonSerialization['confirmation'] == null
          ? null
          : _ikhwtkt8.ConfirmacionCita.fromJson(
              (jsonSerialization['confirmation'] as String),
            ),
      reminderSentAt: jsonSerialization['reminderSentAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reminderSentAt'],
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

  /// Evento al que pertenece; opcional (p. ej. una visita sin evento aún).
  _isc.UuidValue? eventId;

  _inam5zsn.Event? event;

  /// Quién atiende la cita; sirve para evitar choques de horario.
  _isc.UuidValue? responsibleUserId;

  _ikfpzdi7.TipoCita type;

  String title;

  /// Inicio en UTC.
  DateTime startsAt;

  int durationMinutes;

  String? place;

  _is10hc4s.EstadoCita status;

  /// Seguimiento del WhatsApp de confirmacion y recordatorio.
  _ikhwtkt8.ConfirmacionCita confirmation;

  DateTime? reminderSentAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Appointment copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? responsibleUserId,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (responsibleUserId != null)
        'responsibleUserId': responsibleUserId?.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      'durationMinutes': durationMinutes,
      if (place != null) 'place': place,
      'status': status.toJson(),
      'confirmation': confirmation.toJson(),
      if (reminderSentAt != null) 'reminderSentAt': reminderSentAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (responsibleUserId != null)
        'responsibleUserId': responsibleUserId?.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      'durationMinutes': durationMinutes,
      if (place != null) 'place': place,
      'status': status.toJson(),
      'confirmation': confirmation.toJson(),
      if (reminderSentAt != null) 'reminderSentAt': reminderSentAt?.toJson(),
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

class _AppointmentImpl extends Appointment {
  _AppointmentImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? responsibleUserId,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         responsibleUserId: responsibleUserId,
         type: type,
         title: title,
         startsAt: startsAt,
         durationMinutes: durationMinutes,
         place: place,
         status: status,
         confirmation: confirmation,
         reminderSentAt: reminderSentAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Appointment copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? eventId = _Undefined,
    Object? event = _Undefined,
    Object? responsibleUserId = _Undefined,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    int? durationMinutes,
    Object? place = _Undefined,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    Object? reminderSentAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Appointment(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId is _isc.UuidValue? ? eventId : this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      responsibleUserId: responsibleUserId is _isc.UuidValue?
          ? responsibleUserId
          : this.responsibleUserId,
      type: type ?? this.type,
      title: title ?? this.title,
      startsAt: startsAt ?? this.startsAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      confirmation: confirmation ?? this.confirmation,
      reminderSentAt: reminderSentAt is DateTime?
          ? reminderSentAt
          : this.reminderSentAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
