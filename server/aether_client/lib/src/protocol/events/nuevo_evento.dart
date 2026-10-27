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
import '../events/estado_evento.dart' as _iyv6fwux;

/// Datos para dar de alta un evento a mano desde el panel (P4).
abstract class NuevoEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NuevoEvento._({
    required this.clientName,
    this.clientPhone,
    required this.type,
    required this.date,
    this.place,
    required this.status,
    this.coordinatorUserId,
  });

  factory NuevoEvento({
    required String clientName,
    String? clientPhone,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    _isc.UuidValue? coordinatorUserId,
  }) = _NuevoEventoImpl;

  factory NuevoEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return NuevoEvento(
      clientName: jsonSerialization['clientName'] as String,
      clientPhone: jsonSerialization['clientPhone'] as String?,
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      coordinatorUserId: jsonSerialization['coordinatorUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['coordinatorUserId'],
            ),
    );
  }

  String clientName;

  String? clientPhone;

  String type;

  DateTime date;

  String? place;

  /// Solo prospecto, cotizado o confirmado.
  _iyv6fwux.EstadoEvento status;

  _isc.UuidValue? coordinatorUserId;

  /// Returns a shallow copy of this [NuevoEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NuevoEvento copyWith({
    String? clientName,
    String? clientPhone,
    String? type,
    DateTime? date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    _isc.UuidValue? coordinatorUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NuevoEvento',
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (coordinatorUserId != null)
        'coordinatorUserId': coordinatorUserId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NuevoEvento',
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (coordinatorUserId != null)
        'coordinatorUserId': coordinatorUserId?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NuevoEventoImpl extends NuevoEvento {
  _NuevoEventoImpl({
    required String clientName,
    String? clientPhone,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    _isc.UuidValue? coordinatorUserId,
  }) : super._(
         clientName: clientName,
         clientPhone: clientPhone,
         type: type,
         date: date,
         place: place,
         status: status,
         coordinatorUserId: coordinatorUserId,
       );

  /// Returns a shallow copy of this [NuevoEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NuevoEvento copyWith({
    String? clientName,
    Object? clientPhone = _Undefined,
    String? type,
    DateTime? date,
    Object? place = _Undefined,
    _iyv6fwux.EstadoEvento? status,
    Object? coordinatorUserId = _Undefined,
  }) {
    return NuevoEvento(
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone is String? ? clientPhone : this.clientPhone,
      type: type ?? this.type,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      coordinatorUserId: coordinatorUserId is _isc.UuidValue?
          ? coordinatorUserId
          : this.coordinatorUserId,
    );
  }
}
