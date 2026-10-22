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
import '../quoting/quote.dart' as _izdj3vb4;
import '../quoting/unidad_cobro.dart' as _intpdhxa;
import '../tenants/tenant.dart' as _ieya62zs;

/// Línea de una cotización con nombre y precio copiados del catálogo, para
/// que un cambio posterior al catálogo no altere cotizaciones aceptadas
/// (ver CLAUDE.md sección 1, principio 8).
abstract class QuoteLine
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteLine._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.quoteId,
    this.quote,
    required this.categoryId,
    required this.categoryName,
    required this.fieldId,
    required this.fieldLabel,
    required this.optionId,
    required this.optionName,
    required this.unit,
    required this.quantity,
    required this.unitPrice,
    required this.amount,
    required this.unitCost,
    required this.totalCost,
    this.inventoryItemId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory QuoteLine({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue quoteId,
    _izdj3vb4.Quote? quote,
    required _isc.UuidValue categoryId,
    required String categoryName,
    required _isc.UuidValue fieldId,
    required String fieldLabel,
    required _isc.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _isc.UuidValue? inventoryItemId,
    DateTime? createdAt,
  }) = _QuoteLineImpl;

  factory QuoteLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteLine(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      quoteId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['quoteId'],
      ),
      quote: jsonSerialization['quote'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_izdj3vb4.Quote>(
              jsonSerialization['quote'],
            ),
      categoryId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      categoryName: jsonSerialization['categoryName'] as String,
      fieldId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      fieldLabel: jsonSerialization['fieldLabel'] as String,
      optionId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['optionId'],
      ),
      optionName: jsonSerialization['optionName'] as String,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
      quantity: jsonSerialization['quantity'] as int,
      unitPrice: jsonSerialization['unitPrice'] as int,
      amount: jsonSerialization['amount'] as int,
      unitCost: jsonSerialization['unitCost'] as int,
      totalCost: jsonSerialization['totalCost'] as int,
      inventoryItemId: jsonSerialization['inventoryItemId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['inventoryItemId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue quoteId;

  _izdj3vb4.Quote? quote;

  /// Ids de referencia al catálogo; los nombres van copiados porque la
  /// opción o categoría puede desactivarse después.
  _isc.UuidValue categoryId;

  String categoryName;

  _isc.UuidValue fieldId;

  String fieldLabel;

  _isc.UuidValue optionId;

  String optionName;

  _intpdhxa.UnidadCobro unit;

  int quantity;

  /// Centavos.
  int unitPrice;

  /// Centavos.
  int amount;

  /// Centavos.
  int unitCost;

  /// Centavos.
  int totalCost;

  _isc.UuidValue? inventoryItemId;

  DateTime createdAt;

  /// Returns a shallow copy of this [QuoteLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteLine copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? quoteId,
    _izdj3vb4.Quote? quote,
    _isc.UuidValue? categoryId,
    String? categoryName,
    _isc.UuidValue? fieldId,
    String? fieldLabel,
    _isc.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    _isc.UuidValue? inventoryItemId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteLine',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'quoteId': quoteId.toJson(),
      if (quote != null) 'quote': quote?.toJson(),
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteLine',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'quoteId': quoteId.toJson(),
      if (quote != null) 'quote': quote?.toJsonForProtocol(),
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteLineImpl extends QuoteLine {
  _QuoteLineImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue quoteId,
    _izdj3vb4.Quote? quote,
    required _isc.UuidValue categoryId,
    required String categoryName,
    required _isc.UuidValue fieldId,
    required String fieldLabel,
    required _isc.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _isc.UuidValue? inventoryItemId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         quoteId: quoteId,
         quote: quote,
         categoryId: categoryId,
         categoryName: categoryName,
         fieldId: fieldId,
         fieldLabel: fieldLabel,
         optionId: optionId,
         optionName: optionName,
         unit: unit,
         quantity: quantity,
         unitPrice: unitPrice,
         amount: amount,
         unitCost: unitCost,
         totalCost: totalCost,
         inventoryItemId: inventoryItemId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QuoteLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteLine copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? quoteId,
    Object? quote = _Undefined,
    _isc.UuidValue? categoryId,
    String? categoryName,
    _isc.UuidValue? fieldId,
    String? fieldLabel,
    _isc.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    Object? inventoryItemId = _Undefined,
    DateTime? createdAt,
  }) {
    return QuoteLine(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      quoteId: quoteId ?? this.quoteId,
      quote: quote is _izdj3vb4.Quote? ? quote : this.quote?.copyWith(),
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      fieldId: fieldId ?? this.fieldId,
      fieldLabel: fieldLabel ?? this.fieldLabel,
      optionId: optionId ?? this.optionId,
      optionName: optionName ?? this.optionName,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      amount: amount ?? this.amount,
      unitCost: unitCost ?? this.unitCost,
      totalCost: totalCost ?? this.totalCost,
      inventoryItemId: inventoryItemId is _isc.UuidValue?
          ? inventoryItemId
          : this.inventoryItemId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
