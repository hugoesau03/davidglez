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
import '../events/event.dart' as _inam5zsn;
import '../guests/estado_rsvp.dart' as _iph55yuw;
import '../tenants/tenant.dart' as _ieya62zs;

/// Un invitado de un evento. Una invitación (y un QR) por invitado, no por persona.
abstract class Guest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Guest._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.name,
    this.phone,
    int? seatsAssigned,
    this.seatsConfirmed,
    this.tableLabel,
    this.personalMessage,
    this.openedAt,
    this.lastOpenedAt,
    int? openCount,
    this.respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsAssigned = seatsAssigned ?? 1,
       openCount = openCount ?? 0,
       rsvp = rsvp ?? _iph55yuw.EstadoRsvp.pendiente,
       optOut = optOut ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Guest({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _GuestImpl;

  factory Guest.fromJson(Map<String, dynamic> jsonSerialization) {
    return Guest(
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
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      seatsAssigned: jsonSerialization['seatsAssigned'] as int?,
      seatsConfirmed: jsonSerialization['seatsConfirmed'] as int?,
      tableLabel: jsonSerialization['tableLabel'] as String?,
      personalMessage: jsonSerialization['personalMessage'] as String?,
      openedAt: jsonSerialization['openedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['openedAt']),
      lastOpenedAt: jsonSerialization['lastOpenedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastOpenedAt'],
            ),
      openCount: jsonSerialization['openCount'] as int?,
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      rsvp: jsonSerialization['rsvp'] == null
          ? null
          : _iph55yuw.EstadoRsvp.fromJson(
              (jsonSerialization['rsvp'] as String),
            ),
      optOut: jsonSerialization['optOut'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['optOut']),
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

  _isc.UuidValue eventId;

  _inam5zsn.Event? event;

  String name;

  /// E.164 (+52...).
  String? phone;

  int seatsAssigned;

  int? seatsConfirmed;

  String? tableLabel;

  /// Texto personal que sale en su invitación ("Tía Rosa, te esperamos…").
  String? personalMessage;

  /// Seguimiento de la invitación web: cuándo la abrió por primera y última
  /// vez, cuántas veces, y cuándo respondió.
  DateTime? openedAt;

  DateTime? lastOpenedAt;

  int openCount;

  DateTime? respondedAt;

  _iph55yuw.EstadoRsvp rsvp;

  /// Pidió no recibir mensajes (BAJA).
  bool optOut;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Guest copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Guest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      'seatsAssigned': seatsAssigned,
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (openedAt != null) 'openedAt': openedAt?.toJson(),
      if (lastOpenedAt != null) 'lastOpenedAt': lastOpenedAt?.toJson(),
      'openCount': openCount,
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'rsvp': rsvp.toJson(),
      'optOut': optOut,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Guest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'name': name,
      if (phone != null) 'phone': phone,
      'seatsAssigned': seatsAssigned,
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (openedAt != null) 'openedAt': openedAt?.toJson(),
      if (lastOpenedAt != null) 'lastOpenedAt': lastOpenedAt?.toJson(),
      'openCount': openCount,
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'rsvp': rsvp.toJson(),
      'optOut': optOut,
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

class _GuestImpl extends Guest {
  _GuestImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         name: name,
         phone: phone,
         seatsAssigned: seatsAssigned,
         seatsConfirmed: seatsConfirmed,
         tableLabel: tableLabel,
         personalMessage: personalMessage,
         openedAt: openedAt,
         lastOpenedAt: lastOpenedAt,
         openCount: openCount,
         respondedAt: respondedAt,
         rsvp: rsvp,
         optOut: optOut,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Guest copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    String? name,
    Object? phone = _Undefined,
    int? seatsAssigned,
    Object? seatsConfirmed = _Undefined,
    Object? tableLabel = _Undefined,
    Object? personalMessage = _Undefined,
    Object? openedAt = _Undefined,
    Object? lastOpenedAt = _Undefined,
    int? openCount,
    Object? respondedAt = _Undefined,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Guest(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      seatsAssigned: seatsAssigned ?? this.seatsAssigned,
      seatsConfirmed: seatsConfirmed is int?
          ? seatsConfirmed
          : this.seatsConfirmed,
      tableLabel: tableLabel is String? ? tableLabel : this.tableLabel,
      personalMessage: personalMessage is String?
          ? personalMessage
          : this.personalMessage,
      openedAt: openedAt is DateTime? ? openedAt : this.openedAt,
      lastOpenedAt: lastOpenedAt is DateTime?
          ? lastOpenedAt
          : this.lastOpenedAt,
      openCount: openCount ?? this.openCount,
      respondedAt: respondedAt is DateTime? ? respondedAt : this.respondedAt,
      rsvp: rsvp ?? this.rsvp,
      optOut: optOut ?? this.optOut,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
