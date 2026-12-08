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
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../tenants/tenant.dart' as _ieya62zs;

/// Categoría de un formulario de cotización (Banquete, Mobiliario...).
/// No se borra físicamente si ya se usó en una cotización: se marca
/// como inactiva (ver CLAUDE.md sección 11).
abstract class QuoteCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteCategory._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.formId,
    this.form,
    required this.name,
    int? orderIndex,
    this.imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : orderIndex = orderIndex ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteCategory({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required String name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteCategoryImpl;

  factory QuoteCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteCategory(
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
      formId: jsonSerialization['formId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      form: jsonSerialization['form'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['form'],
            ),
      name: jsonSerialization['name'] as String,
      orderIndex: jsonSerialization['orderIndex'] as int?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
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

  /// Formulario de donde vino (antes del catálogo). Las categorías nuevas son
  /// del catálogo del planeador y no llevan formulario.
  _isc.UuidValue? formId;

  _i7nhazzf.QuoteForm? form;

  String name;

  int orderIndex;

  String? imageUrl;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuoteCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteCategory copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    String? name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteCategory',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJson(),
      'name': name,
      'orderIndex': orderIndex,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteCategory',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJsonForProtocol(),
      'name': name,
      'orderIndex': orderIndex,
      if (imageUrl != null) 'imageUrl': imageUrl,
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

class _QuoteCategoryImpl extends QuoteCategory {
  _QuoteCategoryImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required String name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         formId: formId,
         form: form,
         name: name,
         orderIndex: orderIndex,
         imageUrl: imageUrl,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteCategory copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? formId = _Undefined,
    Object? form = _Undefined,
    String? name,
    int? orderIndex,
    Object? imageUrl = _Undefined,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteCategory(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      formId: formId is _isc.UuidValue? ? formId : this.formId,
      form: form is _i7nhazzf.QuoteForm? ? form : this.form?.copyWith(),
      name: name ?? this.name,
      orderIndex: orderIndex ?? this.orderIndex,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
