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

/// Un pago tal como lo ve el cliente en su portal.
abstract class PortalPago
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalPago._({
    required this.concept,
    required this.amount,
    required this.dueDate,
    required this.paid,
    this.paidAt,
    this.method,
  });

  factory PortalPago({
    required String concept,
    required int amount,
    required DateTime dueDate,
    required bool paid,
    DateTime? paidAt,
    String? method,
  }) = _PortalPagoImpl;

  factory PortalPago.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalPago(
      concept: jsonSerialization['concept'] as String,
      amount: jsonSerialization['amount'] as int,
      dueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['dueDate'],
      ),
      paid: _isc.BoolJsonExtension.fromJson(jsonSerialization['paid']),
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      method: jsonSerialization['method'] as String?,
    );
  }

  String concept;

  int amount;

  DateTime dueDate;

  bool paid;

  /// Cuándo y cómo se pagó; para el recibo.
  DateTime? paidAt;

  String? method;

  /// Returns a shallow copy of this [PortalPago]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalPago copyWith({
    String? concept,
    int? amount,
    DateTime? dueDate,
    bool? paid,
    DateTime? paidAt,
    String? method,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalPago',
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'paid': paid,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      if (method != null) 'method': method,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalPago',
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'paid': paid,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      if (method != null) 'method': method,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalPagoImpl extends PortalPago {
  _PortalPagoImpl({
    required String concept,
    required int amount,
    required DateTime dueDate,
    required bool paid,
    DateTime? paidAt,
    String? method,
  }) : super._(
         concept: concept,
         amount: amount,
         dueDate: dueDate,
         paid: paid,
         paidAt: paidAt,
         method: method,
       );

  /// Returns a shallow copy of this [PortalPago]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalPago copyWith({
    String? concept,
    int? amount,
    DateTime? dueDate,
    bool? paid,
    Object? paidAt = _Undefined,
    Object? method = _Undefined,
  }) {
    return PortalPago(
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      paid: paid ?? this.paid,
      paidAt: paidAt is DateTime? ? paidAt : this.paidAt,
      method: method is String? ? method : this.method,
    );
  }
}
