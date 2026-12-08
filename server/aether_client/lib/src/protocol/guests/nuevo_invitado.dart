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

/// Datos de un invitado a cargar (alta manual o importación CSV).
abstract class NuevoInvitado
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NuevoInvitado._({
    required this.name,
    this.phone,
    required this.seats,
    this.tableLabel,
    this.personalMessage,
  });

  factory NuevoInvitado({
    required String name,
    String? phone,
    required int seats,
    String? tableLabel,
    String? personalMessage,
  }) = _NuevoInvitadoImpl;

  factory NuevoInvitado.fromJson(Map<String, dynamic> jsonSerialization) {
    return NuevoInvitado(
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      seats: jsonSerialization['seats'] as int,
      tableLabel: jsonSerialization['tableLabel'] as String?,
      personalMessage: jsonSerialization['personalMessage'] as String?,
    );
  }

  String name;

  String? phone;

  int seats;

  String? tableLabel;

  /// Texto personal para su invitación (opcional).
  String? personalMessage;

  /// Returns a shallow copy of this [NuevoInvitado]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NuevoInvitado copyWith({
    String? name,
    String? phone,
    int? seats,
    String? tableLabel,
    String? personalMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NuevoInvitado',
      'name': name,
      if (phone != null) 'phone': phone,
      'seats': seats,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NuevoInvitado',
      'name': name,
      if (phone != null) 'phone': phone,
      'seats': seats,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NuevoInvitadoImpl extends NuevoInvitado {
  _NuevoInvitadoImpl({
    required String name,
    String? phone,
    required int seats,
    String? tableLabel,
    String? personalMessage,
  }) : super._(
         name: name,
         phone: phone,
         seats: seats,
         tableLabel: tableLabel,
         personalMessage: personalMessage,
       );

  /// Returns a shallow copy of this [NuevoInvitado]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NuevoInvitado copyWith({
    String? name,
    Object? phone = _Undefined,
    int? seats,
    Object? tableLabel = _Undefined,
    Object? personalMessage = _Undefined,
  }) {
    return NuevoInvitado(
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      seats: seats ?? this.seats,
      tableLabel: tableLabel is String? ? tableLabel : this.tableLabel,
      personalMessage: personalMessage is String?
          ? personalMessage
          : this.personalMessage,
    );
  }
}
