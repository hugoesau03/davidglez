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

/// Un planeador de eventos (tenant). Ver CLAUDE.md secciones 1 y 11.
abstract class Tenant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Tenant._({
    this.id,
    required this.name,
    required this.subdomain,
    this.customDomain,
    this.logoUrl,
    this.logoOnLightUrl,
    this.primaryColor,
    this.secondaryColor,
    String? plan,
    bool? ivaIncluido,
    int? quoteValidityDays,
    this.paymentMethods,
    this.paymentPlanTemplate,
    this.baseChecklist,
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
    this.siteFaq,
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
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : plan = plan ?? 'fundador',
       ivaIncluido = ivaIncluido ?? false,
       quoteValidityDays = quoteValidityDays ?? 15,
       siteMaxEventsPerDay = siteMaxEventsPerDay ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Tenant({
    _isc.UuidValue? id,
    required String name,
    required String subdomain,
    String? customDomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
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
      logoOnLightUrl: jsonSerialization['logoOnLightUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      plan: jsonSerialization['plan'] as String?,
      ivaIncluido: jsonSerialization['ivaIncluido'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
      quoteValidityDays: jsonSerialization['quoteValidityDays'] as int?,
      paymentMethods: jsonSerialization['paymentMethods'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['paymentMethods'],
            ),
      paymentPlanTemplate: jsonSerialization['paymentPlanTemplate'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<int>>(
              jsonSerialization['paymentPlanTemplate'],
            ),
      baseChecklist: jsonSerialization['baseChecklist'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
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
      siteFaq: jsonSerialization['siteFaq'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_i8o8iiln.FaqItem>>(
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
  /// Logo para fondos oscuros (menú del panel, encabezado de la página web).
  String? logoUrl;

  /// Logo para fondos claros; nulo usa [logoUrl].
  String? logoOnLightUrl;

  String? primaryColor;

  String? secondaryColor;

  /// Plan de suscripción.
  String plan;

  /// Si el IVA se muestra desglosado o incluido en los precios por defecto.
  bool ivaIncluido;

  /// Días que una cotización enviada sigue vigente.
  int quoteValidityDays;

  /// Métodos de pago que acepta el planeador.
  List<String>? paymentMethods;

  /// Plan de pagos base en porcentajes que suman 100 (p. ej. 30 / 35 / 35).
  List<int>? paymentPlanTemplate;

  /// Pendientes que se crean en cada evento nuevo.
  List<String>? baseChecklist;

  /// Contenido de la página web pública (P21).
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

  List<_i8o8iiln.FaqItem>? siteFaq;

  /// Pagina web: texto de presentacion, portada, resenas y galeria.
  String? siteAbout;

  String? siteHeroImageUrl;

  /// Video de fondo de la portada, sin sonido y ligero.
  String? siteHeroVideoUrl;

  /// Video con sonido y controles, en su propia seccion.
  String? siteReelUrl;

  String? siteAboutImageUrl;

  String? siteBannerImageUrl;

  List<_iglsl1lg.ResenaSitio>? siteReviews;

  List<_i6jj8ol8.FotoGaleria>? siteGallery;

  /// Tipos de celebracion con foto (el nombre va en eventLabel).
  List<_i6jj8ol8.FotoGaleria>? siteCelebrations;

  /// Forma de trabajar del planeador, paso a paso.
  List<_inl2pmaw.PasoSitio>? siteProcess;

  /// Lo que distingue al planeador (titulo y texto).
  List<_inl2pmaw.PasoSitio>? siteValues;

  /// Eventos que acepta por dia antes de marcar la fecha como ocupada.
  int siteMaxEventsPerDay;

  /// Link al aviso de privacidad del planeador (LFPDPPP).
  String? privacyNoticeUrl;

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
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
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
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
      'quoteValidityDays': quoteValidityDays,
      if (paymentMethods != null) 'paymentMethods': paymentMethods?.toJson(),
      if (paymentPlanTemplate != null)
        'paymentPlanTemplate': paymentPlanTemplate?.toJson(),
      if (baseChecklist != null) 'baseChecklist': baseChecklist?.toJson(),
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
      if (siteFaq != null)
        'siteFaq': siteFaq?.toJson(valueToJson: (v) => v.toJson()),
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
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
      'quoteValidityDays': quoteValidityDays,
      if (paymentMethods != null) 'paymentMethods': paymentMethods?.toJson(),
      if (paymentPlanTemplate != null)
        'paymentPlanTemplate': paymentPlanTemplate?.toJson(),
      if (baseChecklist != null) 'baseChecklist': baseChecklist?.toJson(),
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
      if (siteFaq != null)
        'siteFaq': siteFaq?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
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
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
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
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         subdomain: subdomain,
         customDomain: customDomain,
         logoUrl: logoUrl,
         logoOnLightUrl: logoOnLightUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
         plan: plan,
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
    Object? logoOnLightUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
    String? plan,
    bool? ivaIncluido,
    int? quoteValidityDays,
    Object? paymentMethods = _Undefined,
    Object? paymentPlanTemplate = _Undefined,
    Object? baseChecklist = _Undefined,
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
    Object? siteFaq = _Undefined,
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
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Tenant(
      id: id is _isc.UuidValue? ? id : this.id,
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      customDomain: customDomain is String? ? customDomain : this.customDomain,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      logoOnLightUrl: logoOnLightUrl is String?
          ? logoOnLightUrl
          : this.logoOnLightUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      plan: plan ?? this.plan,
      ivaIncluido: ivaIncluido ?? this.ivaIncluido,
      quoteValidityDays: quoteValidityDays ?? this.quoteValidityDays,
      paymentMethods: paymentMethods is List<String>?
          ? paymentMethods
          : this.paymentMethods?.map((e0) => e0).toList(),
      paymentPlanTemplate: paymentPlanTemplate is List<int>?
          ? paymentPlanTemplate
          : this.paymentPlanTemplate?.map((e0) => e0).toList(),
      baseChecklist: baseChecklist is List<String>?
          ? baseChecklist
          : this.baseChecklist?.map((e0) => e0).toList(),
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
      siteFaq: siteFaq is List<_i8o8iiln.FaqItem>?
          ? siteFaq
          : this.siteFaq?.map((e0) => e0.copyWith()).toList(),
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
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
