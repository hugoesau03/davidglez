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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../guests/estado_rsvp.dart' as _iph55yuw;

/// Lo que ve el invitado al abrir su link de invitación.
abstract class Invitacion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Invitacion._({
    required this.guestName,
    required this.tenantName,
    this.primaryColor,
    required this.eventType,
    required this.date,
    this.place,
    required this.seatsAssigned,
    required this.rsvp,
    this.seatsConfirmed,
    required this.token,
  });

  factory Invitacion({
    required String guestName,
    required String tenantName,
    String? primaryColor,
    required String eventType,
    required DateTime date,
    String? place,
    required int seatsAssigned,
    required _iph55yuw.EstadoRsvp rsvp,
    int? seatsConfirmed,
    required String token,
  }) = _InvitacionImpl;

  factory Invitacion.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invitacion(
      guestName: jsonSerialization['guestName'] as String,
      tenantName: jsonSerialization['tenantName'] as String,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      eventType: jsonSerialization['eventType'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      seatsAssigned: jsonSerialization['seatsAssigned'] as int,
      rsvp: _iph55yuw.EstadoRsvp.fromJson(
        (jsonSerialization['rsvp'] as String),
      ),
      seatsConfirmed: jsonSerialization['seatsConfirmed'] as int?,
      token: jsonSerialization['token'] as String,
    );
  }

  String guestName;

  String tenantName;

  String? primaryColor;

  String eventType;

  DateTime date;

  String? place;

  int seatsAssigned;

  _iph55yuw.EstadoRsvp rsvp;

  int? seatsConfirmed;

  /// El token, para mostrar el QR de entrada.
  String token;

  /// Returns a shallow copy of this [Invitacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Invitacion copyWith({
    String? guestName,
    String? tenantName,
    String? primaryColor,
    String? eventType,
    DateTime? date,
    String? place,
    int? seatsAssigned,
    _iph55yuw.EstadoRsvp? rsvp,
    int? seatsConfirmed,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invitacion',
      'guestName': guestName,
      'tenantName': tenantName,
      if (primaryColor != null) 'primaryColor': primaryColor,
      'eventType': eventType,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'seatsAssigned': seatsAssigned,
      'rsvp': rsvp.toJson(),
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Invitacion',
      'guestName': guestName,
      'tenantName': tenantName,
      if (primaryColor != null) 'primaryColor': primaryColor,
      'eventType': eventType,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'seatsAssigned': seatsAssigned,
      'rsvp': rsvp.toJson(),
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      'token': token,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InvitacionImpl extends Invitacion {
  _InvitacionImpl({
    required String guestName,
    required String tenantName,
    String? primaryColor,
    required String eventType,
    required DateTime date,
    String? place,
    required int seatsAssigned,
    required _iph55yuw.EstadoRsvp rsvp,
    int? seatsConfirmed,
    required String token,
  }) : super._(
         guestName: guestName,
         tenantName: tenantName,
         primaryColor: primaryColor,
         eventType: eventType,
         date: date,
         place: place,
         seatsAssigned: seatsAssigned,
         rsvp: rsvp,
         seatsConfirmed: seatsConfirmed,
         token: token,
       );

  /// Returns a shallow copy of this [Invitacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Invitacion copyWith({
    String? guestName,
    String? tenantName,
    Object? primaryColor = _Undefined,
    String? eventType,
    DateTime? date,
    Object? place = _Undefined,
    int? seatsAssigned,
    _iph55yuw.EstadoRsvp? rsvp,
    Object? seatsConfirmed = _Undefined,
    String? token,
  }) {
    return Invitacion(
      guestName: guestName ?? this.guestName,
      tenantName: tenantName ?? this.tenantName,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      eventType: eventType ?? this.eventType,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      seatsAssigned: seatsAssigned ?? this.seatsAssigned,
      rsvp: rsvp ?? this.rsvp,
      seatsConfirmed: seatsConfirmed is int?
          ? seatsConfirmed
          : this.seatsConfirmed,
      token: token ?? this.token,
    );
  }
}
