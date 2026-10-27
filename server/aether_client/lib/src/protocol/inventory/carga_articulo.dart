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

/// Una linea de la lista de carga y regreso de un evento (P18).
abstract class CargaArticulo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CargaArticulo._({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.outDate,
    required this.returnDate,
  });

  factory CargaArticulo({
    required _isc.UuidValue itemId,
    required String itemName,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
  }) = _CargaArticuloImpl;

  factory CargaArticulo.fromJson(Map<String, dynamic> jsonSerialization) {
    return CargaArticulo(
      itemId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      itemName: jsonSerialization['itemName'] as String,
      quantity: jsonSerialization['quantity'] as int,
      outDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['outDate'],
      ),
      returnDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['returnDate'],
      ),
    );
  }

  _isc.UuidValue itemId;

  String itemName;

  int quantity;

  /// Salida y regreso, sin hora.
  DateTime outDate;

  DateTime returnDate;

  /// Returns a shallow copy of this [CargaArticulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CargaArticulo copyWith({
    _isc.UuidValue? itemId,
    String? itemName,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CargaArticulo',
      'itemId': itemId.toJson(),
      'itemName': itemName,
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CargaArticulo',
      'itemId': itemId.toJson(),
      'itemName': itemName,
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CargaArticuloImpl extends CargaArticulo {
  _CargaArticuloImpl({
    required _isc.UuidValue itemId,
    required String itemName,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
  }) : super._(
         itemId: itemId,
         itemName: itemName,
         quantity: quantity,
         outDate: outDate,
         returnDate: returnDate,
       );

  /// Returns a shallow copy of this [CargaArticulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CargaArticulo copyWith({
    _isc.UuidValue? itemId,
    String? itemName,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
  }) {
    return CargaArticulo(
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      outDate: outDate ?? this.outDate,
      returnDate: returnDate ?? this.returnDate,
    );
  }
}
