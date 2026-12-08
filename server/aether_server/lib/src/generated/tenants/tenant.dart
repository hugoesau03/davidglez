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
import 'package:aether_server/src/generated/protocol.dart' as _ioikxmwd;
import 'package:serverpod/serverpod.dart' as _is;
import '../tenants/faq_item.dart' as _i8o8iiln;
import '../tenants/foto_galeria.dart' as _i6jj8ol8;
import '../tenants/paso_sitio.dart' as _inl2pmaw;
import '../tenants/resena_sitio.dart' as _iglsl1lg;

/// Un planeador de eventos (tenant). Ver CLAUDE.md secciones 1 y 11.
abstract class Tenant
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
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
    _is.UuidValue? id,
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
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
      quoteValidityDays: jsonSerialization['quoteValidityDays'] as int?,
      paymentMethods: jsonSerialization['paymentMethods'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['paymentMethods'],
            ),
      paymentPlanTemplate: jsonSerialization['paymentPlanTemplate'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<int>>(
              jsonSerialization['paymentPlanTemplate'],
            ),
      baseChecklist: jsonSerialization['baseChecklist'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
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
          : _ioikxmwd.Protocol().deserialize<List<_i8o8iiln.FaqItem>>(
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
          : _ioikxmwd.Protocol().deserialize<List<_iglsl1lg.ResenaSitio>>(
              jsonSerialization['siteReviews'],
            ),
      siteGallery: jsonSerialization['siteGallery'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_i6jj8ol8.FotoGaleria>>(
              jsonSerialization['siteGallery'],
            ),
      siteCelebrations: jsonSerialization['siteCelebrations'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_i6jj8ol8.FotoGaleria>>(
              jsonSerialization['siteCelebrations'],
            ),
      siteProcess: jsonSerialization['siteProcess'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
              jsonSerialization['siteProcess'],
            ),
      siteValues: jsonSerialization['siteValues'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_inl2pmaw.PasoSitio>>(
              jsonSerialization['siteValues'],
            ),
      siteMaxEventsPerDay: jsonSerialization['siteMaxEventsPerDay'] as int?,
      privacyNoticeUrl: jsonSerialization['privacyNoticeUrl'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TenantTable();

  static const db = TenantRepository._();

  @override
  _is.UuidValue? id;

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

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Tenant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Tenant copyWith({
    _is.UuidValue? id,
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

  static TenantInclude include() {
    return TenantInclude._();
  }

  static TenantIncludeList includeList({
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    TenantInclude? include,
  }) {
    return TenantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TenantImpl extends Tenant {
  _TenantImpl({
    _is.UuidValue? id,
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
  @_is.useResult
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
      id: id is _is.UuidValue? ? id : this.id,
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

class TenantUpdateTable extends _is.UpdateTable<TenantTable> {
  TenantUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> subdomain(String value) => _is.ColumnValue(
    table.subdomain,
    value,
  );

  _is.ColumnValue<String, String> customDomain(String? value) =>
      _is.ColumnValue(
        table.customDomain,
        value,
      );

  _is.ColumnValue<String, String> logoUrl(String? value) => _is.ColumnValue(
    table.logoUrl,
    value,
  );

  _is.ColumnValue<String, String> logoOnLightUrl(String? value) =>
      _is.ColumnValue(
        table.logoOnLightUrl,
        value,
      );

  _is.ColumnValue<String, String> primaryColor(String? value) =>
      _is.ColumnValue(
        table.primaryColor,
        value,
      );

  _is.ColumnValue<String, String> secondaryColor(String? value) =>
      _is.ColumnValue(
        table.secondaryColor,
        value,
      );

  _is.ColumnValue<String, String> plan(String value) => _is.ColumnValue(
    table.plan,
    value,
  );

  _is.ColumnValue<bool, bool> ivaIncluido(bool value) => _is.ColumnValue(
    table.ivaIncluido,
    value,
  );

  _is.ColumnValue<int, int> quoteValidityDays(int value) => _is.ColumnValue(
    table.quoteValidityDays,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> paymentMethods(
    List<String>? value,
  ) => _is.ColumnValue(
    table.paymentMethods,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> paymentPlanTemplate(List<int>? value) =>
      _is.ColumnValue(
        table.paymentPlanTemplate,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> baseChecklist(
    List<String>? value,
  ) => _is.ColumnValue(
    table.baseChecklist,
    value,
  );

  _is.ColumnValue<String, String> siteHeadline(String? value) =>
      _is.ColumnValue(
        table.siteHeadline,
        value,
      );

  _is.ColumnValue<String, String> siteSubheadline(String? value) =>
      _is.ColumnValue(
        table.siteSubheadline,
        value,
      );

  _is.ColumnValue<String, String> siteWhatsapp(String? value) =>
      _is.ColumnValue(
        table.siteWhatsapp,
        value,
      );

  _is.ColumnValue<String, String> sitePhone(String? value) => _is.ColumnValue(
    table.sitePhone,
    value,
  );

  _is.ColumnValue<String, String> siteEmail(String? value) => _is.ColumnValue(
    table.siteEmail,
    value,
  );

  _is.ColumnValue<String, String> siteAddress(String? value) => _is.ColumnValue(
    table.siteAddress,
    value,
  );

  _is.ColumnValue<String, String> siteInstagram(String? value) =>
      _is.ColumnValue(
        table.siteInstagram,
        value,
      );

  _is.ColumnValue<String, String> siteFacebook(String? value) =>
      _is.ColumnValue(
        table.siteFacebook,
        value,
      );

  _is.ColumnValue<int, int> siteEventsDone(int? value) => _is.ColumnValue(
    table.siteEventsDone,
    value,
  );

  _is.ColumnValue<double, double> siteRating(double? value) => _is.ColumnValue(
    table.siteRating,
    value,
  );

  _is.ColumnValue<List<_i8o8iiln.FaqItem>, List<_i8o8iiln.FaqItem>> siteFaq(
    List<_i8o8iiln.FaqItem>? value,
  ) => _is.ColumnValue(
    table.siteFaq,
    value,
  );

  _is.ColumnValue<String, String> siteAbout(String? value) => _is.ColumnValue(
    table.siteAbout,
    value,
  );

  _is.ColumnValue<String, String> siteHeroImageUrl(String? value) =>
      _is.ColumnValue(
        table.siteHeroImageUrl,
        value,
      );

  _is.ColumnValue<String, String> siteHeroVideoUrl(String? value) =>
      _is.ColumnValue(
        table.siteHeroVideoUrl,
        value,
      );

  _is.ColumnValue<String, String> siteReelUrl(String? value) => _is.ColumnValue(
    table.siteReelUrl,
    value,
  );

  _is.ColumnValue<String, String> siteAboutImageUrl(String? value) =>
      _is.ColumnValue(
        table.siteAboutImageUrl,
        value,
      );

  _is.ColumnValue<String, String> siteBannerImageUrl(String? value) =>
      _is.ColumnValue(
        table.siteBannerImageUrl,
        value,
      );

  _is.ColumnValue<List<_iglsl1lg.ResenaSitio>, List<_iglsl1lg.ResenaSitio>>
  siteReviews(List<_iglsl1lg.ResenaSitio>? value) => _is.ColumnValue(
    table.siteReviews,
    value,
  );

  _is.ColumnValue<List<_i6jj8ol8.FotoGaleria>, List<_i6jj8ol8.FotoGaleria>>
  siteGallery(List<_i6jj8ol8.FotoGaleria>? value) => _is.ColumnValue(
    table.siteGallery,
    value,
  );

  _is.ColumnValue<List<_i6jj8ol8.FotoGaleria>, List<_i6jj8ol8.FotoGaleria>>
  siteCelebrations(List<_i6jj8ol8.FotoGaleria>? value) => _is.ColumnValue(
    table.siteCelebrations,
    value,
  );

  _is.ColumnValue<List<_inl2pmaw.PasoSitio>, List<_inl2pmaw.PasoSitio>>
  siteProcess(List<_inl2pmaw.PasoSitio>? value) => _is.ColumnValue(
    table.siteProcess,
    value,
  );

  _is.ColumnValue<List<_inl2pmaw.PasoSitio>, List<_inl2pmaw.PasoSitio>>
  siteValues(List<_inl2pmaw.PasoSitio>? value) => _is.ColumnValue(
    table.siteValues,
    value,
  );

  _is.ColumnValue<int, int> siteMaxEventsPerDay(int value) => _is.ColumnValue(
    table.siteMaxEventsPerDay,
    value,
  );

  _is.ColumnValue<String, String> privacyNoticeUrl(String? value) =>
      _is.ColumnValue(
        table.privacyNoticeUrl,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class TenantTable extends _is.Table<_is.UuidValue?> {
  TenantTable({super.tableRelation}) : super(tableName: 'tenant') {
    updateTable = TenantUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    subdomain = _is.ColumnString(
      'subdomain',
      this,
    );
    customDomain = _is.ColumnString(
      'customDomain',
      this,
    );
    logoUrl = _is.ColumnString(
      'logoUrl',
      this,
    );
    logoOnLightUrl = _is.ColumnString(
      'logoOnLightUrl',
      this,
    );
    primaryColor = _is.ColumnString(
      'primaryColor',
      this,
    );
    secondaryColor = _is.ColumnString(
      'secondaryColor',
      this,
    );
    plan = _is.ColumnString(
      'plan',
      this,
      hasDefault: true,
    );
    ivaIncluido = _is.ColumnBool(
      'ivaIncluido',
      this,
      hasDefault: true,
    );
    quoteValidityDays = _is.ColumnInt(
      'quoteValidityDays',
      this,
      hasDefault: true,
    );
    paymentMethods = _is.ColumnSerializable<List<String>>(
      'paymentMethods',
      this,
    );
    paymentPlanTemplate = _is.ColumnSerializable<List<int>>(
      'paymentPlanTemplate',
      this,
    );
    baseChecklist = _is.ColumnSerializable<List<String>>(
      'baseChecklist',
      this,
    );
    siteHeadline = _is.ColumnString(
      'siteHeadline',
      this,
    );
    siteSubheadline = _is.ColumnString(
      'siteSubheadline',
      this,
    );
    siteWhatsapp = _is.ColumnString(
      'siteWhatsapp',
      this,
    );
    sitePhone = _is.ColumnString(
      'sitePhone',
      this,
    );
    siteEmail = _is.ColumnString(
      'siteEmail',
      this,
    );
    siteAddress = _is.ColumnString(
      'siteAddress',
      this,
    );
    siteInstagram = _is.ColumnString(
      'siteInstagram',
      this,
    );
    siteFacebook = _is.ColumnString(
      'siteFacebook',
      this,
    );
    siteEventsDone = _is.ColumnInt(
      'siteEventsDone',
      this,
    );
    siteRating = _is.ColumnDouble(
      'siteRating',
      this,
    );
    siteFaq = _is.ColumnSerializable<List<_i8o8iiln.FaqItem>>(
      'siteFaq',
      this,
    );
    siteAbout = _is.ColumnString(
      'siteAbout',
      this,
    );
    siteHeroImageUrl = _is.ColumnString(
      'siteHeroImageUrl',
      this,
    );
    siteHeroVideoUrl = _is.ColumnString(
      'siteHeroVideoUrl',
      this,
    );
    siteReelUrl = _is.ColumnString(
      'siteReelUrl',
      this,
    );
    siteAboutImageUrl = _is.ColumnString(
      'siteAboutImageUrl',
      this,
    );
    siteBannerImageUrl = _is.ColumnString(
      'siteBannerImageUrl',
      this,
    );
    siteReviews = _is.ColumnSerializable<List<_iglsl1lg.ResenaSitio>>(
      'siteReviews',
      this,
    );
    siteGallery = _is.ColumnSerializable<List<_i6jj8ol8.FotoGaleria>>(
      'siteGallery',
      this,
    );
    siteCelebrations = _is.ColumnSerializable<List<_i6jj8ol8.FotoGaleria>>(
      'siteCelebrations',
      this,
    );
    siteProcess = _is.ColumnSerializable<List<_inl2pmaw.PasoSitio>>(
      'siteProcess',
      this,
    );
    siteValues = _is.ColumnSerializable<List<_inl2pmaw.PasoSitio>>(
      'siteValues',
      this,
    );
    siteMaxEventsPerDay = _is.ColumnInt(
      'siteMaxEventsPerDay',
      this,
      hasDefault: true,
    );
    privacyNoticeUrl = _is.ColumnString(
      'privacyNoticeUrl',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final TenantUpdateTable updateTable;

  /// Nombre comercial.
  late final _is.ColumnString name;

  /// Subdominio propio, p. ej. "boda-feliz" -> boda-feliz.aethereventos.mx
  late final _is.ColumnString subdomain;

  /// Dominio propio del planeador, si lo tiene.
  late final _is.ColumnString customDomain;

  /// Marca (tenant_branding), ver CLAUDE.md sección 10.
  /// Logo para fondos oscuros (menú del panel, encabezado de la página web).
  late final _is.ColumnString logoUrl;

  /// Logo para fondos claros; nulo usa [logoUrl].
  late final _is.ColumnString logoOnLightUrl;

  late final _is.ColumnString primaryColor;

  late final _is.ColumnString secondaryColor;

  /// Plan de suscripción.
  late final _is.ColumnString plan;

  /// Si el IVA se muestra desglosado o incluido en los precios por defecto.
  late final _is.ColumnBool ivaIncluido;

  /// Días que una cotización enviada sigue vigente.
  late final _is.ColumnInt quoteValidityDays;

  /// Métodos de pago que acepta el planeador.
  late final _is.ColumnSerializable<List<String>> paymentMethods;

  /// Plan de pagos base en porcentajes que suman 100 (p. ej. 30 / 35 / 35).
  late final _is.ColumnSerializable<List<int>> paymentPlanTemplate;

  /// Pendientes que se crean en cada evento nuevo.
  late final _is.ColumnSerializable<List<String>> baseChecklist;

  /// Contenido de la página web pública (P21).
  late final _is.ColumnString siteHeadline;

  late final _is.ColumnString siteSubheadline;

  late final _is.ColumnString siteWhatsapp;

  late final _is.ColumnString sitePhone;

  late final _is.ColumnString siteEmail;

  late final _is.ColumnString siteAddress;

  late final _is.ColumnString siteInstagram;

  late final _is.ColumnString siteFacebook;

  late final _is.ColumnInt siteEventsDone;

  late final _is.ColumnDouble siteRating;

  late final _is.ColumnSerializable<List<_i8o8iiln.FaqItem>> siteFaq;

  /// Pagina web: texto de presentacion, portada, resenas y galeria.
  late final _is.ColumnString siteAbout;

  late final _is.ColumnString siteHeroImageUrl;

  /// Video de fondo de la portada, sin sonido y ligero.
  late final _is.ColumnString siteHeroVideoUrl;

  /// Video con sonido y controles, en su propia seccion.
  late final _is.ColumnString siteReelUrl;

  late final _is.ColumnString siteAboutImageUrl;

  late final _is.ColumnString siteBannerImageUrl;

  late final _is.ColumnSerializable<List<_iglsl1lg.ResenaSitio>> siteReviews;

  late final _is.ColumnSerializable<List<_i6jj8ol8.FotoGaleria>> siteGallery;

  /// Tipos de celebracion con foto (el nombre va en eventLabel).
  late final _is.ColumnSerializable<List<_i6jj8ol8.FotoGaleria>>
  siteCelebrations;

  /// Forma de trabajar del planeador, paso a paso.
  late final _is.ColumnSerializable<List<_inl2pmaw.PasoSitio>> siteProcess;

  /// Lo que distingue al planeador (titulo y texto).
  late final _is.ColumnSerializable<List<_inl2pmaw.PasoSitio>> siteValues;

  /// Eventos que acepta por dia antes de marcar la fecha como ocupada.
  late final _is.ColumnInt siteMaxEventsPerDay;

  /// Link al aviso de privacidad del planeador (LFPDPPP).
  late final _is.ColumnString privacyNoticeUrl;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    subdomain,
    customDomain,
    logoUrl,
    logoOnLightUrl,
    primaryColor,
    secondaryColor,
    plan,
    ivaIncluido,
    quoteValidityDays,
    paymentMethods,
    paymentPlanTemplate,
    baseChecklist,
    siteHeadline,
    siteSubheadline,
    siteWhatsapp,
    sitePhone,
    siteEmail,
    siteAddress,
    siteInstagram,
    siteFacebook,
    siteEventsDone,
    siteRating,
    siteFaq,
    siteAbout,
    siteHeroImageUrl,
    siteHeroVideoUrl,
    siteReelUrl,
    siteAboutImageUrl,
    siteBannerImageUrl,
    siteReviews,
    siteGallery,
    siteCelebrations,
    siteProcess,
    siteValues,
    siteMaxEventsPerDay,
    privacyNoticeUrl,
    createdAt,
    updatedAt,
  ];
}

class TenantInclude extends _is.IncludeObject {
  TenantInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Tenant.t;
}

class TenantIncludeList extends _is.IncludeList {
  TenantIncludeList._({
    _is.WhereExpressionBuilder<TenantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Tenant.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Tenant.t;
}

class TenantRepository {
  const TenantRepository._();

  /// Returns a list of [Tenant]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Tenant>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Tenant>(
      where: where?.call(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Tenant] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Tenant?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Tenant>(
      where: where?.call(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Tenant] by its [id] or null if no such row exists.
  Future<Tenant?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Tenant>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Tenant]s in the list and returns the inserted rows.
  ///
  /// The returned [Tenant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> insert(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Tenant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Tenant] and returns the inserted row.
  ///
  /// The returned [Tenant] will have its `id` field set.
  Future<Tenant> insertRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Tenant>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Tenant]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Tenant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> upsert(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    required _is.ColumnSelections<TenantTable> conflictColumns,
    _is.ColumnSelections<TenantTable>? updateColumns,
    _is.WhereExpressionBuilder<TenantTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Tenant>(
      rows,
      conflictColumns: conflictColumns(Tenant.t),
      updateColumns: updateColumns?.call(Tenant.t),
      updateWhere: updateWhere?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Tenant] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Tenant] will have its `id` field set.
  Future<Tenant?> upsertRow(
    _is.DatabaseSession session,
    Tenant row, {
    required _is.ColumnSelections<TenantTable> conflictColumns,
    _is.ColumnSelections<TenantTable>? updateColumns,
    _is.WhereExpressionBuilder<TenantTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Tenant>(
      row,
      conflictColumns: conflictColumns(Tenant.t),
      updateColumns: updateColumns?.call(Tenant.t),
      updateWhere: updateWhere?.call(Tenant.t),
      transaction: transaction,
    );
  }

  /// Updates all [Tenant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> update(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.ColumnSelections<TenantTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Tenant>(
      rows,
      columns: columns?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Tenant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Tenant> updateRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.ColumnSelections<TenantTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Tenant>(
      row,
      columns: columns?.call(Tenant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Tenant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Tenant?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<TenantUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Tenant>(
      id,
      columnValues: columnValues(Tenant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Tenant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TenantUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TenantTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Tenant>(
      columnValues: columnValues(Tenant.t.updateTable),
      where: where(Tenant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Tenant]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> delete(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Tenant>(
      rows,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Tenant].
  Future<Tenant> deleteRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Tenant>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TenantTable> where,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Tenant>(
      where: where(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Tenant>(
      where: where?.call(Tenant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Tenant] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TenantTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Tenant>(
      where: where(Tenant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
