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
import '../quoting/quote_category.dart' as _it7lrnj7;
import '../quoting/rol_campo.dart' as _icnxhv0w;
import '../quoting/tipo_campo.dart' as _i8ln91m7;
import '../tenants/tenant.dart' as _ieya62zs;

/// Campo de una categoría de cotización. Ver CLAUDE.md sección 6.
abstract class QuoteField
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteField._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.categoryId,
    this.category,
    required this.label,
    required this.type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _icnxhv0w.RolCampo.ninguno,
       orderIndex = orderIndex ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteField({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue categoryId,
    _it7lrnj7.QuoteCategory? category,
    required String label,
    required _i8ln91m7.TipoCampo type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteFieldImpl;

  factory QuoteField.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteField(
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
      categoryId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      category: jsonSerialization['category'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_it7lrnj7.QuoteCategory>(
              jsonSerialization['category'],
            ),
      label: jsonSerialization['label'] as String,
      type: _i8ln91m7.TipoCampo.fromJson((jsonSerialization['type'] as String)),
      role: jsonSerialization['role'] == null
          ? null
          : _icnxhv0w.RolCampo.fromJson((jsonSerialization['role'] as String)),
      orderIndex: jsonSerialization['orderIndex'] as int?,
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

  _isc.UuidValue categoryId;

  _it7lrnj7.QuoteCategory? category;

  String label;

  _i8ln91m7.TipoCampo type;

  _icnxhv0w.RolCampo role;

  int orderIndex;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuoteField]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteField copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? categoryId,
    _it7lrnj7.QuoteCategory? category,
    String? label,
    _i8ln91m7.TipoCampo? type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteField',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'categoryId': categoryId.toJson(),
      if (category != null) 'category': category?.toJson(),
      'label': label,
      'type': type.toJson(),
      'role': role.toJson(),
      'orderIndex': orderIndex,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteField',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'categoryId': categoryId.toJson(),
      if (category != null) 'category': category?.toJsonForProtocol(),
      'label': label,
      'type': type.toJson(),
      'role': role.toJson(),
      'orderIndex': orderIndex,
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

class _QuoteFieldImpl extends QuoteField {
  _QuoteFieldImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue categoryId,
    _it7lrnj7.QuoteCategory? category,
    required String label,
    required _i8ln91m7.TipoCampo type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         categoryId: categoryId,
         category: category,
         label: label,
         type: type,
         role: role,
         orderIndex: orderIndex,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteField]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteField copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? categoryId,
    Object? category = _Undefined,
    String? label,
    _i8ln91m7.TipoCampo? type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteField(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      categoryId: categoryId ?? this.categoryId,
      category: category is _it7lrnj7.QuoteCategory?
          ? category
          : this.category?.copyWith(),
      label: label ?? this.label,
      type: type ?? this.type,
      role: role ?? this.role,
      orderIndex: orderIndex ?? this.orderIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
