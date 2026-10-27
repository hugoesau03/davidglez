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
import '../rentabilidad/event_cost.dart' as _i9h8o0nv;

/// Costos de un evento y su rentabilidad, para el expediente.
abstract class CostosEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CostosEvento._({
    required this.costs,
    required this.income,
    required this.cost,
    required this.costIsReal,
    required this.margin,
    required this.marginPercent,
  });

  factory CostosEvento({
    required List<_i9h8o0nv.EventCost> costs,
    required int income,
    required int cost,
    required bool costIsReal,
    required int margin,
    required double marginPercent,
  }) = _CostosEventoImpl;

  factory CostosEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return CostosEvento(
      costs: _i4vlbx5d.Protocol().deserialize<List<_i9h8o0nv.EventCost>>(
        jsonSerialization['costs'],
      ),
      income: jsonSerialization['income'] as int,
      cost: jsonSerialization['cost'] as int,
      costIsReal: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['costIsReal'],
      ),
      margin: jsonSerialization['margin'] as int,
      marginPercent: (jsonSerialization['marginPercent'] as num).toDouble(),
    );
  }

  List<_i9h8o0nv.EventCost> costs;

  int income;

  int cost;

  bool costIsReal;

  int margin;

  double marginPercent;

  /// Returns a shallow copy of this [CostosEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CostosEvento copyWith({
    List<_i9h8o0nv.EventCost>? costs,
    int? income,
    int? cost,
    bool? costIsReal,
    int? margin,
    double? marginPercent,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CostosEvento',
      'costs': costs.toJson(valueToJson: (v) => v.toJson()),
      'income': income,
      'cost': cost,
      'costIsReal': costIsReal,
      'margin': margin,
      'marginPercent': marginPercent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CostosEvento',
      'costs': costs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'income': income,
      'cost': cost,
      'costIsReal': costIsReal,
      'margin': margin,
      'marginPercent': marginPercent,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CostosEventoImpl extends CostosEvento {
  _CostosEventoImpl({
    required List<_i9h8o0nv.EventCost> costs,
    required int income,
    required int cost,
    required bool costIsReal,
    required int margin,
    required double marginPercent,
  }) : super._(
         costs: costs,
         income: income,
         cost: cost,
         costIsReal: costIsReal,
         margin: margin,
         marginPercent: marginPercent,
       );

  /// Returns a shallow copy of this [CostosEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CostosEvento copyWith({
    List<_i9h8o0nv.EventCost>? costs,
    int? income,
    int? cost,
    bool? costIsReal,
    int? margin,
    double? marginPercent,
  }) {
    return CostosEvento(
      costs: costs ?? this.costs.map((e0) => e0.copyWith()).toList(),
      income: income ?? this.income,
      cost: cost ?? this.cost,
      costIsReal: costIsReal ?? this.costIsReal,
      margin: margin ?? this.margin,
      marginPercent: marginPercent ?? this.marginPercent,
    );
  }
}
