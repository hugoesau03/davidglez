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

/// Resultado de escanear un QR en la puerta.
abstract class ResultadoCheckin
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResultadoCheckin._({
    required this.status,
    required this.guestName,
    required this.entered,
    required this.alreadyIn,
    required this.allowed,
    required this.message,
  });

  factory ResultadoCheckin({
    required String status,
    required String guestName,
    required int entered,
    required int alreadyIn,
    required int allowed,
    required String message,
  }) = _ResultadoCheckinImpl;

  factory ResultadoCheckin.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResultadoCheckin(
      status: jsonSerialization['status'] as String,
      guestName: jsonSerialization['guestName'] as String,
      entered: jsonSerialization['entered'] as int,
      alreadyIn: jsonSerialization['alreadyIn'] as int,
      allowed: jsonSerialization['allowed'] as int,
      message: jsonSerialization['message'] as String,
    );
  }

  /// "ok", "parcial", "ya_usado" o "no_confirmado".
  String status;

  String guestName;

  /// Personas que entraron en este escaneo.
  int entered;

  /// Personas que ya habían entrado antes.
  int alreadyIn;

  /// Lugares permitidos en total.
  int allowed;

  String message;

  /// Returns a shallow copy of this [ResultadoCheckin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResultadoCheckin copyWith({
    String? status,
    String? guestName,
    int? entered,
    int? alreadyIn,
    int? allowed,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResultadoCheckin',
      'status': status,
      'guestName': guestName,
      'entered': entered,
      'alreadyIn': alreadyIn,
      'allowed': allowed,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResultadoCheckin',
      'status': status,
      'guestName': guestName,
      'entered': entered,
      'alreadyIn': alreadyIn,
      'allowed': allowed,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ResultadoCheckinImpl extends ResultadoCheckin {
  _ResultadoCheckinImpl({
    required String status,
    required String guestName,
    required int entered,
    required int alreadyIn,
    required int allowed,
    required String message,
  }) : super._(
         status: status,
         guestName: guestName,
         entered: entered,
         alreadyIn: alreadyIn,
         allowed: allowed,
         message: message,
       );

  /// Returns a shallow copy of this [ResultadoCheckin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResultadoCheckin copyWith({
    String? status,
    String? guestName,
    int? entered,
    int? alreadyIn,
    int? allowed,
    String? message,
  }) {
    return ResultadoCheckin(
      status: status ?? this.status,
      guestName: guestName ?? this.guestName,
      entered: entered ?? this.entered,
      alreadyIn: alreadyIn ?? this.alreadyIn,
      allowed: allowed ?? this.allowed,
      message: message ?? this.message,
    );
  }
}
