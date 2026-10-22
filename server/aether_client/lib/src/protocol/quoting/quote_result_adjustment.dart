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

/// Un ajuste (recargo, descuento o mínimo de compra) aplicado al subtotal.
abstract class QuoteResultAdjustment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteResultAdjustment._({
    required this.name,
    required this.amount,
  });

  factory QuoteResultAdjustment({
    required String name,
    required int amount,
  }) = _QuoteResultAdjustmentImpl;

  factory QuoteResultAdjustment.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return QuoteResultAdjustment(
      name: jsonSerialization['name'] as String,
      amount: jsonSerialization['amount'] as int,
    );
  }

  String name;

  /// Centavos. Negativo para descuentos.
  int amount;

  /// Returns a shallow copy of this [QuoteResultAdjustment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteResultAdjustment copyWith({
    String? name,
    int? amount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteResultAdjustment',
      'name': name,
      'amount': amount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteResultAdjustment',
      'name': name,
      'amount': amount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuoteResultAdjustmentImpl extends QuoteResultAdjustment {
  _QuoteResultAdjustmentImpl({
    required String name,
    required int amount,
  }) : super._(
         name: name,
         amount: amount,
       );

  /// Returns a shallow copy of this [QuoteResultAdjustment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteResultAdjustment copyWith({
    String? name,
    int? amount,
  }) {
    return QuoteResultAdjustment(
      name: name ?? this.name,
      amount: amount ?? this.amount,
    );
  }
}
