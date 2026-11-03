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

/// Marca pública del planeador para la pantalla de registro (A4).
abstract class RegistroInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RegistroInfo._({
    required this.tenantName,
    this.logoUrl,
    this.primaryColor,
    this.secondaryColor,
    this.privacyNoticeUrl,
  });

  factory RegistroInfo({
    required String tenantName,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? privacyNoticeUrl,
  }) = _RegistroInfoImpl;

  factory RegistroInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegistroInfo(
      tenantName: jsonSerialization['tenantName'] as String,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      privacyNoticeUrl: jsonSerialization['privacyNoticeUrl'] as String?,
    );
  }

  String tenantName;

  String? logoUrl;

  String? primaryColor;

  String? secondaryColor;

  String? privacyNoticeUrl;

  /// Returns a shallow copy of this [RegistroInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RegistroInfo copyWith({
    String? tenantName,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? privacyNoticeUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistroInfo',
      'tenantName': tenantName,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      if (privacyNoticeUrl != null) 'privacyNoticeUrl': privacyNoticeUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegistroInfo',
      'tenantName': tenantName,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      if (privacyNoticeUrl != null) 'privacyNoticeUrl': privacyNoticeUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RegistroInfoImpl extends RegistroInfo {
  _RegistroInfoImpl({
    required String tenantName,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? privacyNoticeUrl,
  }) : super._(
         tenantName: tenantName,
         logoUrl: logoUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
         privacyNoticeUrl: privacyNoticeUrl,
       );

  /// Returns a shallow copy of this [RegistroInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RegistroInfo copyWith({
    String? tenantName,
    Object? logoUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
    Object? privacyNoticeUrl = _Undefined,
  }) {
    return RegistroInfo(
      tenantName: tenantName ?? this.tenantName,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      privacyNoticeUrl: privacyNoticeUrl is String?
          ? privacyNoticeUrl
          : this.privacyNoticeUrl,
    );
  }
}
