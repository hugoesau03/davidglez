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

/// Marca del planeador que edita el admin en Configuración → Mi marca (P20).
abstract class MarcaTenant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MarcaTenant._({
    required this.name,
    required this.subdomain,
    this.logoUrl,
    this.logoOnLightUrl,
    this.primaryColor,
    this.secondaryColor,
  });

  factory MarcaTenant({
    required String name,
    required String subdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
  }) = _MarcaTenantImpl;

  factory MarcaTenant.fromJson(Map<String, dynamic> jsonSerialization) {
    return MarcaTenant(
      name: jsonSerialization['name'] as String,
      subdomain: jsonSerialization['subdomain'] as String,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      logoOnLightUrl: jsonSerialization['logoOnLightUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
    );
  }

  String name;

  /// Subdominio del link de registro; solo lectura.
  String subdomain;

  /// Logo para fondos oscuros.
  String? logoUrl;

  /// Logo para fondos claros; nulo usa [logoUrl].
  String? logoOnLightUrl;

  /// "#RRGGBB"; nulo usa los colores de Aether.
  String? primaryColor;

  String? secondaryColor;

  /// Returns a shallow copy of this [MarcaTenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MarcaTenant copyWith({
    String? name,
    String? subdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MarcaTenant',
      'name': name,
      'subdomain': subdomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MarcaTenant',
      'name': name,
      'subdomain': subdomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MarcaTenantImpl extends MarcaTenant {
  _MarcaTenantImpl({
    required String name,
    required String subdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
  }) : super._(
         name: name,
         subdomain: subdomain,
         logoUrl: logoUrl,
         logoOnLightUrl: logoOnLightUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
       );

  /// Returns a shallow copy of this [MarcaTenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MarcaTenant copyWith({
    String? name,
    String? subdomain,
    Object? logoUrl = _Undefined,
    Object? logoOnLightUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
  }) {
    return MarcaTenant(
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      logoOnLightUrl: logoOnLightUrl is String?
          ? logoOnLightUrl
          : this.logoOnLightUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
    );
  }
}
