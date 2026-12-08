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
import 'package:serverpod/serverpod.dart' as _is;
import '../quoting/unidad_cobro.dart' as _intpdhxa;

/// Una línea del resultado de una cotización. Clase transitoria: no se
/// guarda en base de datos directamente (ver `QuoteEndpoint.calcular`).
abstract class QuoteResultLine
    implements _is.SerializableModel, _is.ProtocolSerialization {
  QuoteResultLine._({
    required this.categoryId,
    required this.categoryName,
    required this.fieldId,
    required this.fieldLabel,
    required this.optionId,
    required this.optionName,
    required this.unit,
    required this.quantity,
    bool? acceptsBudget,
    required this.unitPrice,
    required this.amount,
    required this.unitCost,
    required this.totalCost,
    this.inventoryItemId,
  }) : acceptsBudget = acceptsBudget ?? false;

  factory QuoteResultLine({
    required _is.UuidValue categoryId,
    required String categoryName,
    required _is.UuidValue fieldId,
    required String fieldLabel,
    required _is.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    bool? acceptsBudget,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _is.UuidValue? inventoryItemId,
  }) = _QuoteResultLineImpl;

  factory QuoteResultLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteResultLine(
      categoryId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      categoryName: jsonSerialization['categoryName'] as String,
      fieldId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      fieldLabel: jsonSerialization['fieldLabel'] as String,
      optionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['optionId'],
      ),
      optionName: jsonSerialization['optionName'] as String,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
      quantity: jsonSerialization['quantity'] as int,
      acceptsBudget: jsonSerialization['acceptsBudget'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['acceptsBudget']),
      unitPrice: jsonSerialization['unitPrice'] as int,
      amount: jsonSerialization['amount'] as int,
      unitCost: jsonSerialization['unitCost'] as int,
      totalCost: jsonSerialization['totalCost'] as int,
      inventoryItemId: jsonSerialization['inventoryItemId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['inventoryItemId'],
            ),
    );
  }

  _is.UuidValue categoryId;

  String categoryName;

  _is.UuidValue fieldId;

  String fieldLabel;

  _is.UuidValue optionId;

  String optionName;

  _intpdhxa.UnidadCobro unit;

  int quantity;

  bool acceptsBudget;

  /// Centavos.
  int unitPrice;

  /// Centavos.
  int amount;

  /// Centavos.
  int unitCost;

  /// Centavos.
  int totalCost;

  _is.UuidValue? inventoryItemId;

  /// Returns a shallow copy of this [QuoteResultLine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteResultLine copyWith({
    _is.UuidValue? categoryId,
    String? categoryName,
    _is.UuidValue? fieldId,
    String? fieldLabel,
    _is.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    bool? acceptsBudget,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    _is.UuidValue? inventoryItemId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteResultLine',
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'acceptsBudget': acceptsBudget,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteResultLine',
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'acceptsBudget': acceptsBudget,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteResultLineImpl extends QuoteResultLine {
  _QuoteResultLineImpl({
    required _is.UuidValue categoryId,
    required String categoryName,
    required _is.UuidValue fieldId,
    required String fieldLabel,
    required _is.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    bool? acceptsBudget,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _is.UuidValue? inventoryItemId,
  }) : super._(
         categoryId: categoryId,
         categoryName: categoryName,
         fieldId: fieldId,
         fieldLabel: fieldLabel,
         optionId: optionId,
         optionName: optionName,
         unit: unit,
         quantity: quantity,
         acceptsBudget: acceptsBudget,
         unitPrice: unitPrice,
         amount: amount,
         unitCost: unitCost,
         totalCost: totalCost,
         inventoryItemId: inventoryItemId,
       );

  /// Returns a shallow copy of this [QuoteResultLine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteResultLine copyWith({
    _is.UuidValue? categoryId,
    String? categoryName,
    _is.UuidValue? fieldId,
    String? fieldLabel,
    _is.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    bool? acceptsBudget,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    Object? inventoryItemId = _Undefined,
  }) {
    return QuoteResultLine(
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      fieldId: fieldId ?? this.fieldId,
      fieldLabel: fieldLabel ?? this.fieldLabel,
      optionId: optionId ?? this.optionId,
      optionName: optionName ?? this.optionName,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      acceptsBudget: acceptsBudget ?? this.acceptsBudget,
      unitPrice: unitPrice ?? this.unitPrice,
      amount: amount ?? this.amount,
      unitCost: unitCost ?? this.unitCost,
      totalCost: totalCost ?? this.totalCost,
      inventoryItemId: inventoryItemId is _is.UuidValue?
          ? inventoryItemId
          : this.inventoryItemId,
    );
  }
}
