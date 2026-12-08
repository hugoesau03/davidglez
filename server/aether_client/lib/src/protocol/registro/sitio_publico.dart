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
import '../registro/tipo_evento_publico.dart' as _iqfnjgnz;
import '../tenants/faq_item.dart' as _i8o8iiln;
import '../tenants/foto_galeria.dart' as _i6jj8ol8;
import '../tenants/paso_sitio.dart' as _inl2pmaw;
import '../tenants/resena_sitio.dart' as _iglsl1lg;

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
    this.about,
    this.heroImageUrl,
    this.heroVideoUrl,
    this.reelUrl,
    this.aboutImageUrl,
    this.bannerImageUrl,
    required this.reviews,
    required this.gallery,
    required this.celebrations,
    required this.process,
    required this.values,
    required this.eventTypes,
    this.eventTypeNames,
    this.eventTypeOptions,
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
    String? about,
    String? heroImageUrl,
    String? heroVideoUrl,
    String? reelUrl,
    String? aboutImageUrl,
    String? bannerImageUrl,
    required List<_iglsl1lg.ResenaSitio> reviews,
    required List<_i6jj8ol8.FotoGaleria> gallery,
    required List<_i6jj8ol8.FotoGaleria> celebrations,
    required List<_inl2pmaw.PasoSitio> process,
    required List<_inl2pmaw.PasoSitio> values,
    required List<String> eventTypes,
    Map<String, String>? eventTypeNames,
    List<_iqfnjgnz.TipoEventoPublico>? eventTypeOptions,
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
      about: jsonSerialization['about'] as String?,
      heroImageUrl: jsonSerialization['heroImageUrl'] as String?,
      heroVideoUrl: jsonSerialization['heroVideoUrl'] as String?,
      reelUrl: jsonSerialization['reelUrl'] as String?,
      aboutImageUrl: jsonSerialization['aboutImageUrl'] as String?,
      bannerImageUrl: jsonSerialization['bannerImageUrl'] as String?,
      reviews: _i4vlbx5d.Protocol().deserialize<List<_iglsl1lg.ResenaSitio>>(
        jsonSerialization['reviews'],
      ),
      gallery: _i4vlbx5d.Protocol().deserialize<List<_i6jj8ol8.FotoGaleria>>(
        jsonSerialization['gallery'],
      ),
      celebrations: _i4vlbx5d.Protocol()
          .deserialize<List<_i6jj8ol8.FotoGaleria>>(
            jsonSerialization['celebrations'],
          ),
      process: _i4vlbx5d.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
        jsonSerialization['process'],
      ),
      values: _i4vlbx5d.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
        jsonSerialization['values'],
      ),
      eventTypes: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['eventTypes'],
      ),
      eventTypeNames: jsonSerialization['eventTypeNames'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['eventTypeNames'],
            ),
      eventTypeOptions: jsonSerialization['eventTypeOptions'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_iqfnjgnz.TipoEventoPublico>>(
              jsonSerialization['eventTypeOptions'],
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

  String? about;

  String? heroImageUrl;

  String? heroVideoUrl;

  String? reelUrl;

  String? aboutImageUrl;

  String? bannerImageUrl;

  List<_iglsl1lg.ResenaSitio> reviews;

  List<_i6jj8ol8.FotoGaleria> gallery;

  List<_i6jj8ol8.FotoGaleria> celebrations;

  List<_inl2pmaw.PasoSitio> process;

  List<_inl2pmaw.PasoSitio> values;

  /// Tipos de evento que organiza, segun sus formularios.
  List<String> eventTypes;

  /// Nombre de cada tipo (clave → nombre), incluso los inactivos.
  Map<String, String>? eventTypeNames;

  /// Tipos activos para el formulario de registro, en el orden del planeador.
  List<_iqfnjgnz.TipoEventoPublico>? eventTypeOptions;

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
    String? about,
    String? heroImageUrl,
    String? heroVideoUrl,
    String? reelUrl,
    String? aboutImageUrl,
    String? bannerImageUrl,
    List<_iglsl1lg.ResenaSitio>? reviews,
    List<_i6jj8ol8.FotoGaleria>? gallery,
    List<_i6jj8ol8.FotoGaleria>? celebrations,
    List<_inl2pmaw.PasoSitio>? process,
    List<_inl2pmaw.PasoSitio>? values,
    List<String>? eventTypes,
    Map<String, String>? eventTypeNames,
    List<_iqfnjgnz.TipoEventoPublico>? eventTypeOptions,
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
      if (about != null) 'about': about,
      if (heroImageUrl != null) 'heroImageUrl': heroImageUrl,
      if (heroVideoUrl != null) 'heroVideoUrl': heroVideoUrl,
      if (reelUrl != null) 'reelUrl': reelUrl,
      if (aboutImageUrl != null) 'aboutImageUrl': aboutImageUrl,
      if (bannerImageUrl != null) 'bannerImageUrl': bannerImageUrl,
      'reviews': reviews.toJson(valueToJson: (v) => v.toJson()),
      'gallery': gallery.toJson(valueToJson: (v) => v.toJson()),
      'celebrations': celebrations.toJson(valueToJson: (v) => v.toJson()),
      'process': process.toJson(valueToJson: (v) => v.toJson()),
      'values': values.toJson(valueToJson: (v) => v.toJson()),
      'eventTypes': eventTypes.toJson(),
      if (eventTypeNames != null) 'eventTypeNames': eventTypeNames?.toJson(),
      if (eventTypeOptions != null)
        'eventTypeOptions': eventTypeOptions?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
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
      if (about != null) 'about': about,
      if (heroImageUrl != null) 'heroImageUrl': heroImageUrl,
      if (heroVideoUrl != null) 'heroVideoUrl': heroVideoUrl,
      if (reelUrl != null) 'reelUrl': reelUrl,
      if (aboutImageUrl != null) 'aboutImageUrl': aboutImageUrl,
      if (bannerImageUrl != null) 'bannerImageUrl': bannerImageUrl,
      'reviews': reviews.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'gallery': gallery.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'celebrations': celebrations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'process': process.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'values': values.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'eventTypes': eventTypes.toJson(),
      if (eventTypeNames != null) 'eventTypeNames': eventTypeNames?.toJson(),
      if (eventTypeOptions != null)
        'eventTypeOptions': eventTypeOptions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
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
    String? about,
    String? heroImageUrl,
    String? heroVideoUrl,
    String? reelUrl,
    String? aboutImageUrl,
    String? bannerImageUrl,
    required List<_iglsl1lg.ResenaSitio> reviews,
    required List<_i6jj8ol8.FotoGaleria> gallery,
    required List<_i6jj8ol8.FotoGaleria> celebrations,
    required List<_inl2pmaw.PasoSitio> process,
    required List<_inl2pmaw.PasoSitio> values,
    required List<String> eventTypes,
    Map<String, String>? eventTypeNames,
    List<_iqfnjgnz.TipoEventoPublico>? eventTypeOptions,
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
         about: about,
         heroImageUrl: heroImageUrl,
         heroVideoUrl: heroVideoUrl,
         reelUrl: reelUrl,
         aboutImageUrl: aboutImageUrl,
         bannerImageUrl: bannerImageUrl,
         reviews: reviews,
         gallery: gallery,
         celebrations: celebrations,
         process: process,
         values: values,
         eventTypes: eventTypes,
         eventTypeNames: eventTypeNames,
         eventTypeOptions: eventTypeOptions,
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
    Object? about = _Undefined,
    Object? heroImageUrl = _Undefined,
    Object? heroVideoUrl = _Undefined,
    Object? reelUrl = _Undefined,
    Object? aboutImageUrl = _Undefined,
    Object? bannerImageUrl = _Undefined,
    List<_iglsl1lg.ResenaSitio>? reviews,
    List<_i6jj8ol8.FotoGaleria>? gallery,
    List<_i6jj8ol8.FotoGaleria>? celebrations,
    List<_inl2pmaw.PasoSitio>? process,
    List<_inl2pmaw.PasoSitio>? values,
    List<String>? eventTypes,
    Object? eventTypeNames = _Undefined,
    Object? eventTypeOptions = _Undefined,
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
      about: about is String? ? about : this.about,
      heroImageUrl: heroImageUrl is String? ? heroImageUrl : this.heroImageUrl,
      heroVideoUrl: heroVideoUrl is String? ? heroVideoUrl : this.heroVideoUrl,
      reelUrl: reelUrl is String? ? reelUrl : this.reelUrl,
      aboutImageUrl: aboutImageUrl is String?
          ? aboutImageUrl
          : this.aboutImageUrl,
      bannerImageUrl: bannerImageUrl is String?
          ? bannerImageUrl
          : this.bannerImageUrl,
      reviews: reviews ?? this.reviews.map((e0) => e0.copyWith()).toList(),
      gallery: gallery ?? this.gallery.map((e0) => e0.copyWith()).toList(),
      celebrations:
          celebrations ?? this.celebrations.map((e0) => e0.copyWith()).toList(),
      process: process ?? this.process.map((e0) => e0.copyWith()).toList(),
      values: values ?? this.values.map((e0) => e0.copyWith()).toList(),
      eventTypes: eventTypes ?? this.eventTypes.map((e0) => e0).toList(),
      eventTypeNames: eventTypeNames is Map<String, String>?
          ? eventTypeNames
          : this.eventTypeNames?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      eventTypeOptions: eventTypeOptions is List<_iqfnjgnz.TipoEventoPublico>?
          ? eventTypeOptions
          : this.eventTypeOptions?.map((e0) => e0.copyWith()).toList(),
    );
  }
}
