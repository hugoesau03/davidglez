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

/// Un renglón de la lista de clientes del panel.
abstract class ClienteResumen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClienteResumen._({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.origin,
    required this.eventCount,
    this.nextEventDate,
    this.nextEventType,
  });

  factory ClienteResumen({
    required _isc.UuidValue id,
    required String name,
    String? phone,
    String? email,
    String? origin,
    required int eventCount,
    DateTime? nextEventDate,
    String? nextEventType,
  }) = _ClienteResumenImpl;

  factory ClienteResumen.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClienteResumen(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      email: jsonSerialization['email'] as String?,
      origin: jsonSerialization['origin'] as String?,
      eventCount: jsonSerialization['eventCount'] as int,
      nextEventDate: jsonSerialization['nextEventDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextEventDate'],
            ),
      nextEventType: jsonSerialization['nextEventType'] as String?,
    );
  }

  _isc.UuidValue id;

  String name;

  String? phone;

  String? email;

  String? origin;

  int eventCount;

  /// Próximo evento que no esté perdido ni realizado.
  DateTime? nextEventDate;

  String? nextEventType;

  /// Returns a shallow copy of this [ClienteResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClienteResumen copyWith({
    _isc.UuidValue? id,
    String? name,
    String? phone,
    String? email,
    String? origin,
    int? eventCount,
    DateTime? nextEventDate,
    String? nextEventType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClienteResumen',
      'id': id.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      'eventCount': eventCount,
      if (nextEventDate != null) 'nextEventDate': nextEventDate?.toJson(),
      if (nextEventType != null) 'nextEventType': nextEventType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClienteResumen',
      'id': id.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      'eventCount': eventCount,
      if (nextEventDate != null) 'nextEventDate': nextEventDate?.toJson(),
      if (nextEventType != null) 'nextEventType': nextEventType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClienteResumenImpl extends ClienteResumen {
  _ClienteResumenImpl({
    required _isc.UuidValue id,
    required String name,
    String? phone,
    String? email,
    String? origin,
    required int eventCount,
    DateTime? nextEventDate,
    String? nextEventType,
  }) : super._(
         id: id,
         name: name,
         phone: phone,
         email: email,
         origin: origin,
         eventCount: eventCount,
         nextEventDate: nextEventDate,
         nextEventType: nextEventType,
       );

  /// Returns a shallow copy of this [ClienteResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClienteResumen copyWith({
    _isc.UuidValue? id,
    String? name,
    Object? phone = _Undefined,
    Object? email = _Undefined,
    Object? origin = _Undefined,
    int? eventCount,
    Object? nextEventDate = _Undefined,
    Object? nextEventType = _Undefined,
  }) {
    return ClienteResumen(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      email: email is String? ? email : this.email,
      origin: origin is String? ? origin : this.origin,
      eventCount: eventCount ?? this.eventCount,
      nextEventDate: nextEventDate is DateTime?
          ? nextEventDate
          : this.nextEventDate,
      nextEventType: nextEventType is String?
          ? nextEventType
          : this.nextEventType,
    );
  }
}
