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
import '../quoting/quote_field.dart' as _if3xhdwb;
import '../quoting/unidad_cobro.dart' as _intpdhxa;
import '../tenants/tenant.dart' as _ieya62zs;

/// Opción de un campo de cotización, con foto y precio.
/// No se borra físicamente si ya se usó en una cotización: se marca
/// como inactiva (ver CLAUDE.md sección 11).
abstract class QuoteOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteOption._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.fieldId,
    this.field,
    required this.name,
    this.photoUrl,
    this.photoUrls,
    required this.price,
    int? cost,
    required this.unit,
    this.capacity,
    this.inventoryItemId,
    this.maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : cost = cost ?? 0,
       acceptsBudget = acceptsBudget ?? false,
       requiredInQuote = requiredInQuote ?? false,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteOption({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue fieldId,
    _if3xhdwb.QuoteField? field,
    required String name,
    String? photoUrl,
    List<String>? photoUrls,
    required int price,
    int? cost,
    required _intpdhxa.UnidadCobro unit,
    int? capacity,
    _isc.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteOptionImpl;

  factory QuoteOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteOption(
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
      fieldId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      field: jsonSerialization['field'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_if3xhdwb.QuoteField>(
              jsonSerialization['field'],
            ),
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      photoUrls: jsonSerialization['photoUrls'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['photoUrls'],
            ),
      price: jsonSerialization['price'] as int,
      cost: jsonSerialization['cost'] as int?,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
      capacity: jsonSerialization['capacity'] as int?,
      inventoryItemId: jsonSerialization['inventoryItemId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['inventoryItemId'],
            ),
      maxQuantity: jsonSerialization['maxQuantity'] as int?,
      acceptsBudget: jsonSerialization['acceptsBudget'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['acceptsBudget']),
      requiredInQuote: jsonSerialization['requiredInQuote'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['requiredInQuote'],
            ),
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue fieldId;

  _if3xhdwb.QuoteField? field;

  String name;

  /// Portada: siempre es la primera de [photoUrls].
  String? photoUrl;

  /// Todas las fotos de la opción, en orden; la primera es la portada.
  /// Nulo en opciones guardadas antes de admitir varias fotos.
  List<String>? photoUrls;

  /// Centavos.
  int price;

  /// Centavos, para rentabilidad.
  int cost;

  _intpdhxa.UnidadCobro unit;

  /// Personas por mesa. Solo tiene sentido en campos con rol `mesa`.
  int? capacity;

  /// Artículo del inventario que consume (opcional; el catálogo de
  /// inventario se modela en una fase posterior).
  _isc.UuidValue? inventoryItemId;

  /// Tope para campos de tipo `cantidad`.
  int? maxQuantity;

  /// Se incluye obligatoriamente cuando se ofrece en la cotización.
  bool acceptsBudget;

  bool requiredInQuote;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuoteOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteOption copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? fieldId,
    _if3xhdwb.QuoteField? field,
    String? name,
    String? photoUrl,
    List<String>? photoUrls,
    int? price,
    int? cost,
    _intpdhxa.UnidadCobro? unit,
    int? capacity,
    _isc.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteOption',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'fieldId': fieldId.toJson(),
      if (field != null) 'field': field?.toJson(),
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
      'price': price,
      'cost': cost,
      'unit': unit.toJson(),
      if (capacity != null) 'capacity': capacity,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      if (maxQuantity != null) 'maxQuantity': maxQuantity,
      'acceptsBudget': acceptsBudget,
      'requiredInQuote': requiredInQuote,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteOption',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'fieldId': fieldId.toJson(),
      if (field != null) 'field': field?.toJsonForProtocol(),
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
      'price': price,
      'cost': cost,
      'unit': unit.toJson(),
      if (capacity != null) 'capacity': capacity,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      if (maxQuantity != null) 'maxQuantity': maxQuantity,
      'acceptsBudget': acceptsBudget,
      'requiredInQuote': requiredInQuote,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteOptionImpl extends QuoteOption {
  _QuoteOptionImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue fieldId,
    _if3xhdwb.QuoteField? field,
    required String name,
    String? photoUrl,
    List<String>? photoUrls,
    required int price,
    int? cost,
    required _intpdhxa.UnidadCobro unit,
    int? capacity,
    _isc.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         fieldId: fieldId,
         field: field,
         name: name,
         photoUrl: photoUrl,
         photoUrls: photoUrls,
         price: price,
         cost: cost,
         unit: unit,
         capacity: capacity,
         inventoryItemId: inventoryItemId,
         maxQuantity: maxQuantity,
         acceptsBudget: acceptsBudget,
         requiredInQuote: requiredInQuote,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteOption copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? fieldId,
    Object? field = _Undefined,
    String? name,
    Object? photoUrl = _Undefined,
    Object? photoUrls = _Undefined,
    int? price,
    int? cost,
    _intpdhxa.UnidadCobro? unit,
    Object? capacity = _Undefined,
    Object? inventoryItemId = _Undefined,
    Object? maxQuantity = _Undefined,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteOption(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      fieldId: fieldId ?? this.fieldId,
      field: field is _if3xhdwb.QuoteField? ? field : this.field?.copyWith(),
      name: name ?? this.name,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      photoUrls: photoUrls is List<String>?
          ? photoUrls
          : this.photoUrls?.map((e0) => e0).toList(),
      price: price ?? this.price,
      cost: cost ?? this.cost,
      unit: unit ?? this.unit,
      capacity: capacity is int? ? capacity : this.capacity,
      inventoryItemId: inventoryItemId is _isc.UuidValue?
          ? inventoryItemId
          : this.inventoryItemId,
      maxQuantity: maxQuantity is int? ? maxQuantity : this.maxQuantity,
      acceptsBudget: acceptsBudget ?? this.acceptsBudget,
      requiredInQuote: requiredInQuote ?? this.requiredInQuote,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
