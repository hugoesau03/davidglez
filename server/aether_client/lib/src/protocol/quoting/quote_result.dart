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
import '../quoting/quote_result_adjustment.dart' as _ip3pisd9;
import '../quoting/quote_result_group.dart' as _i9mt8vig;
import '../quoting/quote_result_line.dart' as _ieaxx975;

/// Resultado de calcular una cotización. Devuelto por `QuoteEndpoint.calcular`;
/// el servidor siempre recalcula a partir de `packages/cotizador`, nunca
/// confía en un total que llegue del cliente (ver CLAUDE.md sección 1).
abstract class QuoteResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteResult._({
    required this.lines,
    required this.groups,
    required this.adjustments,
    required this.subtotal,
    required this.base,
    required this.iva,
    required this.total,
    required this.estimatedCost,
    required this.tables,
    required this.tableCapacity,
    required this.costsHidden,
  });

  factory QuoteResult({
    required List<_ieaxx975.QuoteResultLine> lines,
    required List<_i9mt8vig.QuoteResultGroup> groups,
    required List<_ip3pisd9.QuoteResultAdjustment> adjustments,
    required int subtotal,
    required int base,
    required int iva,
    required int total,
    required int estimatedCost,
    required int tables,
    required int tableCapacity,
    required bool costsHidden,
  }) = _QuoteResultImpl;

  factory QuoteResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteResult(
      lines: _i4vlbx5d.Protocol().deserialize<List<_ieaxx975.QuoteResultLine>>(
        jsonSerialization['lines'],
      ),
      groups: _i4vlbx5d.Protocol()
          .deserialize<List<_i9mt8vig.QuoteResultGroup>>(
            jsonSerialization['groups'],
          ),
      adjustments: _i4vlbx5d.Protocol()
          .deserialize<List<_ip3pisd9.QuoteResultAdjustment>>(
            jsonSerialization['adjustments'],
          ),
      subtotal: jsonSerialization['subtotal'] as int,
      base: jsonSerialization['base'] as int,
      iva: jsonSerialization['iva'] as int,
      total: jsonSerialization['total'] as int,
      estimatedCost: jsonSerialization['estimatedCost'] as int,
      tables: jsonSerialization['tables'] as int,
      tableCapacity: jsonSerialization['tableCapacity'] as int,
      costsHidden: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['costsHidden'],
      ),
    );
  }

  List<_ieaxx975.QuoteResultLine> lines;

  List<_i9mt8vig.QuoteResultGroup> groups;

  List<_ip3pisd9.QuoteResultAdjustment> adjustments;

  /// Centavos.
  int subtotal;

  /// Centavos.
  int base;

  /// Centavos.
  int iva;

  /// Centavos.
  int total;

  /// Centavos.
  int estimatedCost;

  int tables;

  int tableCapacity;

  /// Verdadero si los costos vienen en 0 porque quien consulta no puede verlos.
  bool costsHidden;

  /// Returns a shallow copy of this [QuoteResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteResult copyWith({
    List<_ieaxx975.QuoteResultLine>? lines,
    List<_i9mt8vig.QuoteResultGroup>? groups,
    List<_ip3pisd9.QuoteResultAdjustment>? adjustments,
    int? subtotal,
    int? base,
    int? iva,
    int? total,
    int? estimatedCost,
    int? tables,
    int? tableCapacity,
    bool? costsHidden,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteResult',
      'lines': lines.toJson(valueToJson: (v) => v.toJson()),
      'groups': groups.toJson(valueToJson: (v) => v.toJson()),
      'adjustments': adjustments.toJson(valueToJson: (v) => v.toJson()),
      'subtotal': subtotal,
      'base': base,
      'iva': iva,
      'total': total,
      'estimatedCost': estimatedCost,
      'tables': tables,
      'tableCapacity': tableCapacity,
      'costsHidden': costsHidden,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteResult',
      'lines': lines.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'groups': groups.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'adjustments': adjustments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'subtotal': subtotal,
      'base': base,
      'iva': iva,
      'total': total,
      'estimatedCost': estimatedCost,
      'tables': tables,
      'tableCapacity': tableCapacity,
      'costsHidden': costsHidden,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuoteResultImpl extends QuoteResult {
  _QuoteResultImpl({
    required List<_ieaxx975.QuoteResultLine> lines,
    required List<_i9mt8vig.QuoteResultGroup> groups,
    required List<_ip3pisd9.QuoteResultAdjustment> adjustments,
    required int subtotal,
    required int base,
    required int iva,
    required int total,
    required int estimatedCost,
    required int tables,
    required int tableCapacity,
    required bool costsHidden,
  }) : super._(
         lines: lines,
         groups: groups,
         adjustments: adjustments,
         subtotal: subtotal,
         base: base,
         iva: iva,
         total: total,
         estimatedCost: estimatedCost,
         tables: tables,
         tableCapacity: tableCapacity,
         costsHidden: costsHidden,
       );

  /// Returns a shallow copy of this [QuoteResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteResult copyWith({
    List<_ieaxx975.QuoteResultLine>? lines,
    List<_i9mt8vig.QuoteResultGroup>? groups,
    List<_ip3pisd9.QuoteResultAdjustment>? adjustments,
    int? subtotal,
    int? base,
    int? iva,
    int? total,
    int? estimatedCost,
    int? tables,
    int? tableCapacity,
    bool? costsHidden,
  }) {
    return QuoteResult(
      lines: lines ?? this.lines.map((e0) => e0.copyWith()).toList(),
      groups: groups ?? this.groups.map((e0) => e0.copyWith()).toList(),
      adjustments:
          adjustments ?? this.adjustments.map((e0) => e0.copyWith()).toList(),
      subtotal: subtotal ?? this.subtotal,
      base: base ?? this.base,
      iva: iva ?? this.iva,
      total: total ?? this.total,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      tables: tables ?? this.tables,
      tableCapacity: tableCapacity ?? this.tableCapacity,
      costsHidden: costsHidden ?? this.costsHidden,
    );
  }
}
