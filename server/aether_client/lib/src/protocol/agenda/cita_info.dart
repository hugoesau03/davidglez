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
import '../agenda/appointment.dart' as _ii0fohc4;

/// Una cita con los nombres que muestra la agenda (P17).
abstract class CitaInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CitaInfo._({
    required this.appointment,
    this.clientName,
    this.responsibleName,
    this.eventType,
  });

  factory CitaInfo({
    required _ii0fohc4.Appointment appointment,
    String? clientName,
    String? responsibleName,
    String? eventType,
  }) = _CitaInfoImpl;

  factory CitaInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return CitaInfo(
      appointment: _i4vlbx5d.Protocol().deserialize<_ii0fohc4.Appointment>(
        jsonSerialization['appointment'],
      ),
      clientName: jsonSerialization['clientName'] as String?,
      responsibleName: jsonSerialization['responsibleName'] as String?,
      eventType: jsonSerialization['eventType'] as String?,
    );
  }

  _ii0fohc4.Appointment appointment;

  /// Cliente del evento ligado, si lo hay.
  String? clientName;

  String? responsibleName;

  /// Tipo y fecha del evento ligado, p. ej. "Boda".
  String? eventType;

  /// Returns a shallow copy of this [CitaInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CitaInfo copyWith({
    _ii0fohc4.Appointment? appointment,
    String? clientName,
    String? responsibleName,
    String? eventType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CitaInfo',
      'appointment': appointment.toJson(),
      if (clientName != null) 'clientName': clientName,
      if (responsibleName != null) 'responsibleName': responsibleName,
      if (eventType != null) 'eventType': eventType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CitaInfo',
      'appointment': appointment.toJsonForProtocol(),
      if (clientName != null) 'clientName': clientName,
      if (responsibleName != null) 'responsibleName': responsibleName,
      if (eventType != null) 'eventType': eventType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CitaInfoImpl extends CitaInfo {
  _CitaInfoImpl({
    required _ii0fohc4.Appointment appointment,
    String? clientName,
    String? responsibleName,
    String? eventType,
  }) : super._(
         appointment: appointment,
         clientName: clientName,
         responsibleName: responsibleName,
         eventType: eventType,
       );

  /// Returns a shallow copy of this [CitaInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CitaInfo copyWith({
    _ii0fohc4.Appointment? appointment,
    Object? clientName = _Undefined,
    Object? responsibleName = _Undefined,
    Object? eventType = _Undefined,
  }) {
    return CitaInfo(
      appointment: appointment ?? this.appointment.copyWith(),
      clientName: clientName is String? ? clientName : this.clientName,
      responsibleName: responsibleName is String?
          ? responsibleName
          : this.responsibleName,
      eventType: eventType is String? ? eventType : this.eventType,
    );
  }
}
