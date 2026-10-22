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
import '../quoting/tipo_pricing_rule.dart' as _i87eeyes;
import '../tenants/tenant.dart' as _ieya62zs;

/// Regla de precio de un tenant (recargos, descuentos, mínimos de compra).
/// Ver CLAUDE.md sección 6. El filtrado por zona, si aplica, ocurre antes
/// de pasar las reglas al motor de cotización.
abstract class PricingRule
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PricingRule._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    required this.type,
    int? orderIndex,
    this.percentageValue,
    this.fixedValue,
    this.weekdays,
    this.eventTypes,
    this.validFrom,
    this.validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : orderIndex = orderIndex ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory PricingRule({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    required _i87eeyes.TipoPricingRule type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PricingRuleImpl;

  factory PricingRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return PricingRule(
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
      name: jsonSerialization['name'] as String,
      type: _i87eeyes.TipoPricingRule.fromJson(
        (jsonSerialization['type'] as String),
      ),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      percentageValue: (jsonSerialization['percentageValue'] as num?)
          ?.toDouble(),
      fixedValue: jsonSerialization['fixedValue'] as int?,
      weekdays: jsonSerialization['weekdays'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<int>>(
              jsonSerialization['weekdays'],
            ),
      eventTypes: jsonSerialization['eventTypes'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['eventTypes'],
            ),
      validFrom: jsonSerialization['validFrom'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['validFrom']),
      validUntil: jsonSerialization['validUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['validUntil'],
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

  String name;

  _i87eeyes.TipoPricingRule type;

  /// Orden de aplicación sobre el subtotal acumulado; menor primero.
  int orderIndex;

  /// Fracción (0.10 = 10%). Para recargoPorcentaje y descuentoPorcentaje.
  double? percentageValue;

  /// Centavos. Para descuentoFijo (monto a descontar) y minimoCompra
  /// (monto mínimo del evento).
  int? fixedValue;

  /// DateTime.monday(1)..DateTime.sunday(7). Nulo = aplica cualquier día.
  List<int>? weekdays;

  /// Nulo = aplica a cualquier tipo de evento.
  List<String>? eventTypes;

  DateTime? validFrom;

  DateTime? validUntil;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PricingRule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PricingRule copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    _i87eeyes.TipoPricingRule? type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PricingRule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      'type': type.toJson(),
      'orderIndex': orderIndex,
      if (percentageValue != null) 'percentageValue': percentageValue,
      if (fixedValue != null) 'fixedValue': fixedValue,
      if (weekdays != null) 'weekdays': weekdays?.toJson(),
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      if (validFrom != null) 'validFrom': validFrom?.toJson(),
      if (validUntil != null) 'validUntil': validUntil?.toJson(),
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PricingRule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      'type': type.toJson(),
      'orderIndex': orderIndex,
      if (percentageValue != null) 'percentageValue': percentageValue,
      if (fixedValue != null) 'fixedValue': fixedValue,
      if (weekdays != null) 'weekdays': weekdays?.toJson(),
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      if (validFrom != null) 'validFrom': validFrom?.toJson(),
      if (validUntil != null) 'validUntil': validUntil?.toJson(),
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

class _PricingRuleImpl extends PricingRule {
  _PricingRuleImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    required _i87eeyes.TipoPricingRule type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         type: type,
         orderIndex: orderIndex,
         percentageValue: percentageValue,
         fixedValue: fixedValue,
         weekdays: weekdays,
         eventTypes: eventTypes,
         validFrom: validFrom,
         validUntil: validUntil,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PricingRule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PricingRule copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    _i87eeyes.TipoPricingRule? type,
    int? orderIndex,
    Object? percentageValue = _Undefined,
    Object? fixedValue = _Undefined,
    Object? weekdays = _Undefined,
    Object? eventTypes = _Undefined,
    Object? validFrom = _Undefined,
    Object? validUntil = _Undefined,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PricingRule(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      type: type ?? this.type,
      orderIndex: orderIndex ?? this.orderIndex,
      percentageValue: percentageValue is double?
          ? percentageValue
          : this.percentageValue,
      fixedValue: fixedValue is int? ? fixedValue : this.fixedValue,
      weekdays: weekdays is List<int>?
          ? weekdays
          : this.weekdays?.map((e0) => e0).toList(),
      eventTypes: eventTypes is List<String>?
          ? eventTypes
          : this.eventTypes?.map((e0) => e0).toList(),
      validFrom: validFrom is DateTime? ? validFrom : this.validFrom,
      validUntil: validUntil is DateTime? ? validUntil : this.validUntil,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
