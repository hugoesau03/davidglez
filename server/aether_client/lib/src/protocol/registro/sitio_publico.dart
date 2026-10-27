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
import '../tenants/faq_item.dart' as _i8o8iiln;

/// Contenido publico de la pagina web del planeador (W1, W5, P21).
abstract class SitioPublico
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SitioPublico._({
    required this.tenantName,
    this.headline,
    this.subheadline,
    this.whatsapp,
    this.phone,
    this.email,
    this.address,
    this.instagram,
    this.facebook,
    this.eventsDone,
    this.rating,
    required this.faq,
  });

  factory SitioPublico({
    required String tenantName,
    String? headline,
    String? subheadline,
    String? whatsapp,
    String? phone,
    String? email,
    String? address,
    String? instagram,
    String? facebook,
    int? eventsDone,
    double? rating,
    required List<_i8o8iiln.FaqItem> faq,
  }) = _SitioPublicoImpl;

  factory SitioPublico.fromJson(Map<String, dynamic> jsonSerialization) {
    return SitioPublico(
      tenantName: jsonSerialization['tenantName'] as String,
      headline: jsonSerialization['headline'] as String?,
      subheadline: jsonSerialization['subheadline'] as String?,
      whatsapp: jsonSerialization['whatsapp'] as String?,
      phone: jsonSerialization['phone'] as String?,
      email: jsonSerialization['email'] as String?,
      address: jsonSerialization['address'] as String?,
      instagram: jsonSerialization['instagram'] as String?,
      facebook: jsonSerialization['facebook'] as String?,
      eventsDone: jsonSerialization['eventsDone'] as int?,
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      faq: _i4vlbx5d.Protocol().deserialize<List<_i8o8iiln.FaqItem>>(
        jsonSerialization['faq'],
      ),
    );
  }

  String tenantName;

  String? headline;

  String? subheadline;

  String? whatsapp;

  String? phone;

  String? email;

  String? address;

  String? instagram;

  String? facebook;

  int? eventsDone;

  double? rating;

  List<_i8o8iiln.FaqItem> faq;

  /// Returns a shallow copy of this [SitioPublico]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SitioPublico copyWith({
    String? tenantName,
    String? headline,
    String? subheadline,
    String? whatsapp,
    String? phone,
    String? email,
    String? address,
    String? instagram,
    String? facebook,
    int? eventsDone,
    double? rating,
    List<_i8o8iiln.FaqItem>? faq,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SitioPublico',
      'tenantName': tenantName,
      if (headline != null) 'headline': headline,
      if (subheadline != null) 'subheadline': subheadline,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (instagram != null) 'instagram': instagram,
      if (facebook != null) 'facebook': facebook,
      if (eventsDone != null) 'eventsDone': eventsDone,
      if (rating != null) 'rating': rating,
      'faq': faq.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SitioPublico',
      'tenantName': tenantName,
      if (headline != null) 'headline': headline,
      if (subheadline != null) 'subheadline': subheadline,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (instagram != null) 'instagram': instagram,
      if (facebook != null) 'facebook': facebook,
      if (eventsDone != null) 'eventsDone': eventsDone,
      if (rating != null) 'rating': rating,
      'faq': faq.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SitioPublicoImpl extends SitioPublico {
  _SitioPublicoImpl({
    required String tenantName,
    String? headline,
    String? subheadline,
    String? whatsapp,
    String? phone,
    String? email,
    String? address,
    String? instagram,
    String? facebook,
    int? eventsDone,
    double? rating,
    required List<_i8o8iiln.FaqItem> faq,
  }) : super._(
         tenantName: tenantName,
         headline: headline,
         subheadline: subheadline,
         whatsapp: whatsapp,
         phone: phone,
         email: email,
         address: address,
         instagram: instagram,
         facebook: facebook,
         eventsDone: eventsDone,
         rating: rating,
         faq: faq,
       );

  /// Returns a shallow copy of this [SitioPublico]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SitioPublico copyWith({
    String? tenantName,
    Object? headline = _Undefined,
    Object? subheadline = _Undefined,
    Object? whatsapp = _Undefined,
    Object? phone = _Undefined,
    Object? email = _Undefined,
    Object? address = _Undefined,
    Object? instagram = _Undefined,
    Object? facebook = _Undefined,
    Object? eventsDone = _Undefined,
    Object? rating = _Undefined,
    List<_i8o8iiln.FaqItem>? faq,
  }) {
    return SitioPublico(
      tenantName: tenantName ?? this.tenantName,
      headline: headline is String? ? headline : this.headline,
      subheadline: subheadline is String? ? subheadline : this.subheadline,
      whatsapp: whatsapp is String? ? whatsapp : this.whatsapp,
      phone: phone is String? ? phone : this.phone,
      email: email is String? ? email : this.email,
      address: address is String? ? address : this.address,
      instagram: instagram is String? ? instagram : this.instagram,
      facebook: facebook is String? ? facebook : this.facebook,
      eventsDone: eventsDone is int? ? eventsDone : this.eventsDone,
      rating: rating is double? ? rating : this.rating,
      faq: faq ?? this.faq.map((e0) => e0.copyWith()).toList(),
    );
  }
}
