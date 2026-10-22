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

/// Un planeador de eventos (tenant). Ver CLAUDE.md secciones 1 y 11.
abstract class Tenant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Tenant._({
    this.id,
    required this.name,
    required this.subdomain,
    this.customDomain,
    this.logoUrl,
    this.primaryColor,
    this.secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : plan = plan ?? 'fundador',
       ivaIncluido = ivaIncluido ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Tenant({
    _isc.UuidValue? id,
    required String name,
    required String subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TenantImpl;

  factory Tenant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Tenant(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      subdomain: jsonSerialization['subdomain'] as String,
      customDomain: jsonSerialization['customDomain'] as String?,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      plan: jsonSerialization['plan'] as String?,
      ivaIncluido: jsonSerialization['ivaIncluido'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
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

  /// Nombre comercial.
  String name;

  /// Subdominio propio, p. ej. "boda-feliz" -> boda-feliz.aethereventos.mx
  String subdomain;

  /// Dominio propio del planeador, si lo tiene.
  String? customDomain;

  /// Marca (tenant_branding), ver CLAUDE.md sección 10.
  String? logoUrl;

  String? primaryColor;

  String? secondaryColor;

  /// Plan de suscripción.
  String plan;

  /// Si el IVA se muestra desglosado o incluido en los precios por defecto.
  bool ivaIncluido;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Tenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Tenant copyWith({
    _isc.UuidValue? id,
    String? name,
    String? subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Tenant',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'subdomain': subdomain,
      if (customDomain != null) 'customDomain': customDomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Tenant',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'subdomain': subdomain,
      if (customDomain != null) 'customDomain': customDomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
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

class _TenantImpl extends Tenant {
  _TenantImpl({
    _isc.UuidValue? id,
    required String name,
    required String subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         subdomain: subdomain,
         customDomain: customDomain,
         logoUrl: logoUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
         plan: plan,
         ivaIncluido: ivaIncluido,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Tenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Tenant copyWith({
    Object? id = _Undefined,
    String? name,
    String? subdomain,
    Object? customDomain = _Undefined,
    Object? logoUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Tenant(
      id: id is _isc.UuidValue? ? id : this.id,
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      customDomain: customDomain is String? ? customDomain : this.customDomain,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      plan: plan ?? this.plan,
      ivaIncluido: ivaIncluido ?? this.ivaIncluido,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
