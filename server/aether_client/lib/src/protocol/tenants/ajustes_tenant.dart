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
import '../tenants/foto_galeria.dart' as _i6jj8ol8;
import '../tenants/paso_sitio.dart' as _inl2pmaw;
import '../tenants/resena_sitio.dart' as _iglsl1lg;

/// Ajustes del planeador: precios, pagos, plantillas y pagina web (P21, P23, P24).
abstract class AjustesTenant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AjustesTenant._({
    required this.ivaIncluido,
    required this.quoteValidityDays,
    required this.paymentMethods,
    required this.paymentPlanTemplate,
    required this.baseChecklist,
    this.siteHeadline,
    this.siteSubheadline,
    this.siteWhatsapp,
    this.sitePhone,
    this.siteEmail,
    this.siteAddress,
    this.siteInstagram,
    this.siteFacebook,
    this.siteEventsDone,
    this.siteRating,
    required this.siteFaq,
    this.siteAbout,
    this.siteHeroImageUrl,
    this.siteHeroVideoUrl,
    this.siteReelUrl,
    this.siteAboutImageUrl,
    this.siteBannerImageUrl,
    this.siteReviews,
    this.siteGallery,
    this.siteCelebrations,
    this.siteProcess,
    this.siteValues,
    int? siteMaxEventsPerDay,
    this.privacyNoticeUrl,
  }) : siteMaxEventsPerDay = siteMaxEventsPerDay ?? 1;

  factory AjustesTenant({
    required bool ivaIncluido,
    required int quoteValidityDays,
    required List<String> paymentMethods,
    required List<int> paymentPlanTemplate,
    required List<String> baseChecklist,
    String? siteHeadline,
    String? siteSubheadline,
    String? siteWhatsapp,
    String? sitePhone,
    String? siteEmail,
    String? siteAddress,
    String? siteInstagram,
    String? siteFacebook,
    int? siteEventsDone,
    double? siteRating,
    required List<_i8o8iiln.FaqItem> siteFaq,
    String? siteAbout,
    String? siteHeroImageUrl,
    String? siteHeroVideoUrl,
    String? siteReelUrl,
    String? siteAboutImageUrl,
    String? siteBannerImageUrl,
    List<_iglsl1lg.ResenaSitio>? siteReviews,
    List<_i6jj8ol8.FotoGaleria>? siteGallery,
    List<_i6jj8ol8.FotoGaleria>? siteCelebrations,
    List<_inl2pmaw.PasoSitio>? siteProcess,
    List<_inl2pmaw.PasoSitio>? siteValues,
    int? siteMaxEventsPerDay,
    String? privacyNoticeUrl,
  }) = _AjustesTenantImpl;

  factory AjustesTenant.fromJson(Map<String, dynamic> jsonSerialization) {
    return AjustesTenant(
      ivaIncluido: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['ivaIncluido'],
      ),
      quoteValidityDays: jsonSerialization['quoteValidityDays'] as int,
      paymentMethods: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['paymentMethods'],
      ),
      paymentPlanTemplate: _i4vlbx5d.Protocol().deserialize<List<int>>(
        jsonSerialization['paymentPlanTemplate'],
      ),
      baseChecklist: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['baseChecklist'],
      ),
      siteHeadline: jsonSerialization['siteHeadline'] as String?,
      siteSubheadline: jsonSerialization['siteSubheadline'] as String?,
      siteWhatsapp: jsonSerialization['siteWhatsapp'] as String?,
      sitePhone: jsonSerialization['sitePhone'] as String?,
      siteEmail: jsonSerialization['siteEmail'] as String?,
      siteAddress: jsonSerialization['siteAddress'] as String?,
      siteInstagram: jsonSerialization['siteInstagram'] as String?,
      siteFacebook: jsonSerialization['siteFacebook'] as String?,
      siteEventsDone: jsonSerialization['siteEventsDone'] as int?,
      siteRating: (jsonSerialization['siteRating'] as num?)?.toDouble(),
      siteFaq: _i4vlbx5d.Protocol().deserialize<List<_i8o8iiln.FaqItem>>(
        jsonSerialization['siteFaq'],
      ),
      siteAbout: jsonSerialization['siteAbout'] as String?,
      siteHeroImageUrl: jsonSerialization['siteHeroImageUrl'] as String?,
      siteHeroVideoUrl: jsonSerialization['siteHeroVideoUrl'] as String?,
      siteReelUrl: jsonSerialization['siteReelUrl'] as String?,
      siteAboutImageUrl: jsonSerialization['siteAboutImageUrl'] as String?,
      siteBannerImageUrl: jsonSerialization['siteBannerImageUrl'] as String?,
      siteReviews: jsonSerialization['siteReviews'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_iglsl1lg.ResenaSitio>>(
              jsonSerialization['siteReviews'],
            ),
      siteGallery: jsonSerialization['siteGallery'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_i6jj8ol8.FotoGaleria>>(
              jsonSerialization['siteGallery'],
            ),
      siteCelebrations: jsonSerialization['siteCelebrations'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_i6jj8ol8.FotoGaleria>>(
              jsonSerialization['siteCelebrations'],
            ),
      siteProcess: jsonSerialization['siteProcess'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
              jsonSerialization['siteProcess'],
            ),
      siteValues: jsonSerialization['siteValues'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
              jsonSerialization['siteValues'],
            ),
      siteMaxEventsPerDay: jsonSerialization['siteMaxEventsPerDay'] as int?,
      privacyNoticeUrl: jsonSerialization['privacyNoticeUrl'] as String?,
    );
  }

  bool ivaIncluido;

  int quoteValidityDays;

  List<String> paymentMethods;

  /// Porcentajes del plan de pagos base; deben sumar 100.
  List<int> paymentPlanTemplate;

  List<String> baseChecklist;

  String? siteHeadline;

  String? siteSubheadline;

  String? siteWhatsapp;

  String? sitePhone;

  String? siteEmail;

  String? siteAddress;

  String? siteInstagram;

  String? siteFacebook;

  int? siteEventsDone;

  double? siteRating;

  List<_i8o8iiln.FaqItem> siteFaq;

  String? siteAbout;

  String? siteHeroImageUrl;

  String? siteHeroVideoUrl;

  String? siteReelUrl;

  String? siteAboutImageUrl;

  String? siteBannerImageUrl;

  List<_iglsl1lg.ResenaSitio>? siteReviews;

  List<_i6jj8ol8.FotoGaleria>? siteGallery;

  List<_i6jj8ol8.FotoGaleria>? siteCelebrations;

  List<_inl2pmaw.PasoSitio>? siteProcess;

  List<_inl2pmaw.PasoSitio>? siteValues;

  int siteMaxEventsPerDay;

  /// Link al aviso de privacidad; solo http o https.
  String? privacyNoticeUrl;

  /// Returns a shallow copy of this [AjustesTenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AjustesTenant copyWith({
    bool? ivaIncluido,
    int? quoteValidityDays,
    List<String>? paymentMethods,
    List<int>? paymentPlanTemplate,
    List<String>? baseChecklist,
    String? siteHeadline,
    String? siteSubheadline,
    String? siteWhatsapp,
    String? sitePhone,
    String? siteEmail,
    String? siteAddress,
    String? siteInstagram,
    String? siteFacebook,
    int? siteEventsDone,
    double? siteRating,
    List<_i8o8iiln.FaqItem>? siteFaq,
    String? siteAbout,
    String? siteHeroImageUrl,
    String? siteHeroVideoUrl,
    String? siteReelUrl,
    String? siteAboutImageUrl,
    String? siteBannerImageUrl,
    List<_iglsl1lg.ResenaSitio>? siteReviews,
    List<_i6jj8ol8.FotoGaleria>? siteGallery,
    List<_i6jj8ol8.FotoGaleria>? siteCelebrations,
    List<_inl2pmaw.PasoSitio>? siteProcess,
    List<_inl2pmaw.PasoSitio>? siteValues,
    int? siteMaxEventsPerDay,
    String? privacyNoticeUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AjustesTenant',
      'ivaIncluido': ivaIncluido,
      'quoteValidityDays': quoteValidityDays,
      'paymentMethods': paymentMethods.toJson(),
      'paymentPlanTemplate': paymentPlanTemplate.toJson(),
      'baseChecklist': baseChecklist.toJson(),
      if (siteHeadline != null) 'siteHeadline': siteHeadline,
      if (siteSubheadline != null) 'siteSubheadline': siteSubheadline,
      if (siteWhatsapp != null) 'siteWhatsapp': siteWhatsapp,
      if (sitePhone != null) 'sitePhone': sitePhone,
      if (siteEmail != null) 'siteEmail': siteEmail,
      if (siteAddress != null) 'siteAddress': siteAddress,
      if (siteInstagram != null) 'siteInstagram': siteInstagram,
      if (siteFacebook != null) 'siteFacebook': siteFacebook,
      if (siteEventsDone != null) 'siteEventsDone': siteEventsDone,
      if (siteRating != null) 'siteRating': siteRating,
      'siteFaq': siteFaq.toJson(valueToJson: (v) => v.toJson()),
      if (siteAbout != null) 'siteAbout': siteAbout,
      if (siteHeroImageUrl != null) 'siteHeroImageUrl': siteHeroImageUrl,
      if (siteHeroVideoUrl != null) 'siteHeroVideoUrl': siteHeroVideoUrl,
      if (siteReelUrl != null) 'siteReelUrl': siteReelUrl,
      if (siteAboutImageUrl != null) 'siteAboutImageUrl': siteAboutImageUrl,
      if (siteBannerImageUrl != null) 'siteBannerImageUrl': siteBannerImageUrl,
      if (siteReviews != null)
        'siteReviews': siteReviews?.toJson(valueToJson: (v) => v.toJson()),
      if (siteGallery != null)
        'siteGallery': siteGallery?.toJson(valueToJson: (v) => v.toJson()),
      if (siteCelebrations != null)
        'siteCelebrations': siteCelebrations?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (siteProcess != null)
        'siteProcess': siteProcess?.toJson(valueToJson: (v) => v.toJson()),
      if (siteValues != null)
        'siteValues': siteValues?.toJson(valueToJson: (v) => v.toJson()),
      'siteMaxEventsPerDay': siteMaxEventsPerDay,
      if (privacyNoticeUrl != null) 'privacyNoticeUrl': privacyNoticeUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AjustesTenant',
      'ivaIncluido': ivaIncluido,
      'quoteValidityDays': quoteValidityDays,
      'paymentMethods': paymentMethods.toJson(),
      'paymentPlanTemplate': paymentPlanTemplate.toJson(),
      'baseChecklist': baseChecklist.toJson(),
      if (siteHeadline != null) 'siteHeadline': siteHeadline,
      if (siteSubheadline != null) 'siteSubheadline': siteSubheadline,
      if (siteWhatsapp != null) 'siteWhatsapp': siteWhatsapp,
      if (sitePhone != null) 'sitePhone': sitePhone,
      if (siteEmail != null) 'siteEmail': siteEmail,
      if (siteAddress != null) 'siteAddress': siteAddress,
      if (siteInstagram != null) 'siteInstagram': siteInstagram,
      if (siteFacebook != null) 'siteFacebook': siteFacebook,
      if (siteEventsDone != null) 'siteEventsDone': siteEventsDone,
      if (siteRating != null) 'siteRating': siteRating,
      'siteFaq': siteFaq.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (siteAbout != null) 'siteAbout': siteAbout,
      if (siteHeroImageUrl != null) 'siteHeroImageUrl': siteHeroImageUrl,
      if (siteHeroVideoUrl != null) 'siteHeroVideoUrl': siteHeroVideoUrl,
      if (siteReelUrl != null) 'siteReelUrl': siteReelUrl,
      if (siteAboutImageUrl != null) 'siteAboutImageUrl': siteAboutImageUrl,
      if (siteBannerImageUrl != null) 'siteBannerImageUrl': siteBannerImageUrl,
      if (siteReviews != null)
        'siteReviews': siteReviews?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (siteGallery != null)
        'siteGallery': siteGallery?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (siteCelebrations != null)
        'siteCelebrations': siteCelebrations?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (siteProcess != null)
        'siteProcess': siteProcess?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (siteValues != null)
        'siteValues': siteValues?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      'siteMaxEventsPerDay': siteMaxEventsPerDay,
      if (privacyNoticeUrl != null) 'privacyNoticeUrl': privacyNoticeUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AjustesTenantImpl extends AjustesTenant {
  _AjustesTenantImpl({
    required bool ivaIncluido,
    required int quoteValidityDays,
    required List<String> paymentMethods,
    required List<int> paymentPlanTemplate,
    required List<String> baseChecklist,
    String? siteHeadline,
    String? siteSubheadline,
    String? siteWhatsapp,
    String? sitePhone,
    String? siteEmail,
    String? siteAddress,
    String? siteInstagram,
    String? siteFacebook,
    int? siteEventsDone,
    double? siteRating,
    required List<_i8o8iiln.FaqItem> siteFaq,
    String? siteAbout,
    String? siteHeroImageUrl,
    String? siteHeroVideoUrl,
    String? siteReelUrl,
    String? siteAboutImageUrl,
    String? siteBannerImageUrl,
    List<_iglsl1lg.ResenaSitio>? siteReviews,
    List<_i6jj8ol8.FotoGaleria>? siteGallery,
    List<_i6jj8ol8.FotoGaleria>? siteCelebrations,
    List<_inl2pmaw.PasoSitio>? siteProcess,
    List<_inl2pmaw.PasoSitio>? siteValues,
    int? siteMaxEventsPerDay,
    String? privacyNoticeUrl,
  }) : super._(
         ivaIncluido: ivaIncluido,
         quoteValidityDays: quoteValidityDays,
         paymentMethods: paymentMethods,
         paymentPlanTemplate: paymentPlanTemplate,
         baseChecklist: baseChecklist,
         siteHeadline: siteHeadline,
         siteSubheadline: siteSubheadline,
         siteWhatsapp: siteWhatsapp,
         sitePhone: sitePhone,
         siteEmail: siteEmail,
         siteAddress: siteAddress,
         siteInstagram: siteInstagram,
         siteFacebook: siteFacebook,
         siteEventsDone: siteEventsDone,
         siteRating: siteRating,
         siteFaq: siteFaq,
         siteAbout: siteAbout,
         siteHeroImageUrl: siteHeroImageUrl,
         siteHeroVideoUrl: siteHeroVideoUrl,
         siteReelUrl: siteReelUrl,
         siteAboutImageUrl: siteAboutImageUrl,
         siteBannerImageUrl: siteBannerImageUrl,
         siteReviews: siteReviews,
         siteGallery: siteGallery,
         siteCelebrations: siteCelebrations,
         siteProcess: siteProcess,
         siteValues: siteValues,
         siteMaxEventsPerDay: siteMaxEventsPerDay,
         privacyNoticeUrl: privacyNoticeUrl,
       );

  /// Returns a shallow copy of this [AjustesTenant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AjustesTenant copyWith({
    bool? ivaIncluido,
    int? quoteValidityDays,
    List<String>? paymentMethods,
    List<int>? paymentPlanTemplate,
    List<String>? baseChecklist,
    Object? siteHeadline = _Undefined,
    Object? siteSubheadline = _Undefined,
    Object? siteWhatsapp = _Undefined,
    Object? sitePhone = _Undefined,
    Object? siteEmail = _Undefined,
    Object? siteAddress = _Undefined,
    Object? siteInstagram = _Undefined,
    Object? siteFacebook = _Undefined,
    Object? siteEventsDone = _Undefined,
    Object? siteRating = _Undefined,
    List<_i8o8iiln.FaqItem>? siteFaq,
    Object? siteAbout = _Undefined,
    Object? siteHeroImageUrl = _Undefined,
    Object? siteHeroVideoUrl = _Undefined,
    Object? siteReelUrl = _Undefined,
    Object? siteAboutImageUrl = _Undefined,
    Object? siteBannerImageUrl = _Undefined,
    Object? siteReviews = _Undefined,
    Object? siteGallery = _Undefined,
    Object? siteCelebrations = _Undefined,
    Object? siteProcess = _Undefined,
    Object? siteValues = _Undefined,
    int? siteMaxEventsPerDay,
    Object? privacyNoticeUrl = _Undefined,
  }) {
    return AjustesTenant(
      ivaIncluido: ivaIncluido ?? this.ivaIncluido,
      quoteValidityDays: quoteValidityDays ?? this.quoteValidityDays,
      paymentMethods:
          paymentMethods ?? this.paymentMethods.map((e0) => e0).toList(),
      paymentPlanTemplate:
          paymentPlanTemplate ??
          this.paymentPlanTemplate.map((e0) => e0).toList(),
      baseChecklist:
          baseChecklist ?? this.baseChecklist.map((e0) => e0).toList(),
      siteHeadline: siteHeadline is String? ? siteHeadline : this.siteHeadline,
      siteSubheadline: siteSubheadline is String?
          ? siteSubheadline
          : this.siteSubheadline,
      siteWhatsapp: siteWhatsapp is String? ? siteWhatsapp : this.siteWhatsapp,
      sitePhone: sitePhone is String? ? sitePhone : this.sitePhone,
      siteEmail: siteEmail is String? ? siteEmail : this.siteEmail,
      siteAddress: siteAddress is String? ? siteAddress : this.siteAddress,
      siteInstagram: siteInstagram is String?
          ? siteInstagram
          : this.siteInstagram,
      siteFacebook: siteFacebook is String? ? siteFacebook : this.siteFacebook,
      siteEventsDone: siteEventsDone is int?
          ? siteEventsDone
          : this.siteEventsDone,
      siteRating: siteRating is double? ? siteRating : this.siteRating,
      siteFaq: siteFaq ?? this.siteFaq.map((e0) => e0.copyWith()).toList(),
      siteAbout: siteAbout is String? ? siteAbout : this.siteAbout,
      siteHeroImageUrl: siteHeroImageUrl is String?
          ? siteHeroImageUrl
          : this.siteHeroImageUrl,
      siteHeroVideoUrl: siteHeroVideoUrl is String?
          ? siteHeroVideoUrl
          : this.siteHeroVideoUrl,
      siteReelUrl: siteReelUrl is String? ? siteReelUrl : this.siteReelUrl,
      siteAboutImageUrl: siteAboutImageUrl is String?
          ? siteAboutImageUrl
          : this.siteAboutImageUrl,
      siteBannerImageUrl: siteBannerImageUrl is String?
          ? siteBannerImageUrl
          : this.siteBannerImageUrl,
      siteReviews: siteReviews is List<_iglsl1lg.ResenaSitio>?
          ? siteReviews
          : this.siteReviews?.map((e0) => e0.copyWith()).toList(),
      siteGallery: siteGallery is List<_i6jj8ol8.FotoGaleria>?
          ? siteGallery
          : this.siteGallery?.map((e0) => e0.copyWith()).toList(),
      siteCelebrations: siteCelebrations is List<_i6jj8ol8.FotoGaleria>?
          ? siteCelebrations
          : this.siteCelebrations?.map((e0) => e0.copyWith()).toList(),
      siteProcess: siteProcess is List<_inl2pmaw.PasoSitio>?
          ? siteProcess
          : this.siteProcess?.map((e0) => e0.copyWith()).toList(),
      siteValues: siteValues is List<_inl2pmaw.PasoSitio>?
          ? siteValues
          : this.siteValues?.map((e0) => e0.copyWith()).toList(),
      siteMaxEventsPerDay: siteMaxEventsPerDay ?? this.siteMaxEventsPerDay,
      privacyNoticeUrl: privacyNoticeUrl is String?
          ? privacyNoticeUrl
          : this.privacyNoticeUrl,
    );
  }
}
