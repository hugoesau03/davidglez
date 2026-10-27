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
import '../pagos/event_payment.dart' as _i3sf8bnz;

/// Plan de pagos de un evento con sus totales, para el panel (P7).
abstract class ResumenPagos
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResumenPagos._({
    required this.payments,
    required this.planned,
    required this.paid,
    required this.pending,
    required this.overdue,
  });

  factory ResumenPagos({
    required List<_i3sf8bnz.EventPayment> payments,
    required int planned,
    required int paid,
    required int pending,
    required int overdue,
  }) = _ResumenPagosImpl;

  factory ResumenPagos.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumenPagos(
      payments: _i4vlbx5d.Protocol().deserialize<List<_i3sf8bnz.EventPayment>>(
        jsonSerialization['payments'],
      ),
      planned: jsonSerialization['planned'] as int,
      paid: jsonSerialization['paid'] as int,
      pending: jsonSerialization['pending'] as int,
      overdue: jsonSerialization['overdue'] as int,
    );
  }

  List<_i3sf8bnz.EventPayment> payments;

  /// Suma de todos los pagos del plan.
  int planned;

  int paid;

  int pending;

  /// Pagos pendientes con fecha límite ya vencida.
  int overdue;

  /// Returns a shallow copy of this [ResumenPagos]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResumenPagos copyWith({
    List<_i3sf8bnz.EventPayment>? payments,
    int? planned,
    int? paid,
    int? pending,
    int? overdue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumenPagos',
      'payments': payments.toJson(valueToJson: (v) => v.toJson()),
      'planned': planned,
      'paid': paid,
      'pending': pending,
      'overdue': overdue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumenPagos',
      'payments': payments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'planned': planned,
      'paid': paid,
      'pending': pending,
      'overdue': overdue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ResumenPagosImpl extends ResumenPagos {
  _ResumenPagosImpl({
    required List<_i3sf8bnz.EventPayment> payments,
    required int planned,
    required int paid,
    required int pending,
    required int overdue,
  }) : super._(
         payments: payments,
         planned: planned,
         paid: paid,
         pending: pending,
         overdue: overdue,
       );

  /// Returns a shallow copy of this [ResumenPagos]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResumenPagos copyWith({
    List<_i3sf8bnz.EventPayment>? payments,
    int? planned,
    int? paid,
    int? pending,
    int? overdue,
  }) {
    return ResumenPagos(
      payments: payments ?? this.payments.map((e0) => e0.copyWith()).toList(),
      planned: planned ?? this.planned,
      paid: paid ?? this.paid,
      pending: pending ?? this.pending,
      overdue: overdue ?? this.overdue,
    );
  }
}
