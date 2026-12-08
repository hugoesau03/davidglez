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
import '../guests/estado_rsvp.dart' as _iph55yuw;
import '../programa/portal_programa.dart' as _i2cdtsvh;

/// Lo que ve el invitado al abrir su link de invitación.
abstract class Invitacion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Invitacion._({
    required this.guestName,
    required this.tenantName,
    this.tenantSubdomain,
    this.logoUrl,
    this.logoOnLightUrl,
    this.secondaryColor,
    this.heroImageUrl,
    this.primaryColor,
    required this.eventType,
    this.eventTypeName,
    required this.date,
    this.place,
    required this.seatsAssigned,
    required this.rsvp,
    this.seatsConfirmed,
    this.tableLabel,
    this.personalMessage,
    this.message,
    this.dressCode,
    required this.giftLinks,
    required this.program,
    required this.token,
  });

  factory Invitacion({
    required String guestName,
    required String tenantName,
    String? tenantSubdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? secondaryColor,
    String? heroImageUrl,
    String? primaryColor,
    required String eventType,
    String? eventTypeName,
    required DateTime date,
    String? place,
    required int seatsAssigned,
    required _iph55yuw.EstadoRsvp rsvp,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    String? message,
    String? dressCode,
    required List<String> giftLinks,
    required List<_i2cdtsvh.PortalPrograma> program,
    required String token,
  }) = _InvitacionImpl;

  factory Invitacion.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invitacion(
      guestName: jsonSerialization['guestName'] as String,
      tenantName: jsonSerialization['tenantName'] as String,
      tenantSubdomain: jsonSerialization['tenantSubdomain'] as String?,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      logoOnLightUrl: jsonSerialization['logoOnLightUrl'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      heroImageUrl: jsonSerialization['heroImageUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      eventType: jsonSerialization['eventType'] as String,
      eventTypeName: jsonSerialization['eventTypeName'] as String?,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      seatsAssigned: jsonSerialization['seatsAssigned'] as int,
      rsvp: _iph55yuw.EstadoRsvp.fromJson(
        (jsonSerialization['rsvp'] as String),
      ),
      seatsConfirmed: jsonSerialization['seatsConfirmed'] as int?,
      tableLabel: jsonSerialization['tableLabel'] as String?,
      personalMessage: jsonSerialization['personalMessage'] as String?,
      message: jsonSerialization['message'] as String?,
      dressCode: jsonSerialization['dressCode'] as String?,
      giftLinks: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['giftLinks'],
      ),
      program: _i4vlbx5d.Protocol().deserialize<List<_i2cdtsvh.PortalPrograma>>(
        jsonSerialization['program'],
      ),
      token: jsonSerialization['token'] as String,
    );
  }

  String guestName;

  String tenantName;

  /// Subdominio del planeador: la página web solo la muestra en su sitio.
  String? tenantSubdomain;

  String? logoUrl;

  String? logoOnLightUrl;

  String? secondaryColor;

  /// Foto de portada de la página del planeador.
  String? heroImageUrl;

  String? primaryColor;

  String eventType;

  /// Nombre del tipo como lo llama el planeador, p. ej. "Boda".
  String? eventTypeName;

  DateTime date;

  String? place;

  int seatsAssigned;

  _iph55yuw.EstadoRsvp rsvp;

  int? seatsConfirmed;

  String? tableLabel;

  /// Lo que el cliente le escribió solo a este invitado.
  String? personalMessage;

  /// Mensaje, código de vestimenta y mesa de regalos que eligió el cliente.
  String? message;

  String? dressCode;

  List<String> giftLinks;

  /// Programa del día, si el planeador lo armó.
  List<_i2cdtsvh.PortalPrograma> program;

  /// El token, para mostrar el QR de entrada.
  String token;

  /// Returns a shallow copy of this [Invitacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Invitacion copyWith({
    String? guestName,
    String? tenantName,
    String? tenantSubdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? secondaryColor,
    String? heroImageUrl,
    String? primaryColor,
    String? eventType,
    String? eventTypeName,
    DateTime? date,
    String? place,
    int? seatsAssigned,
    _iph55yuw.EstadoRsvp? rsvp,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    String? message,
    String? dressCode,
    List<String>? giftLinks,
    List<_i2cdtsvh.PortalPrograma>? program,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invitacion',
      'guestName': guestName,
      'tenantName': tenantName,
      if (tenantSubdomain != null) 'tenantSubdomain': tenantSubdomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      if (heroImageUrl != null) 'heroImageUrl': heroImageUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      'eventType': eventType,
      if (eventTypeName != null) 'eventTypeName': eventTypeName,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'seatsAssigned': seatsAssigned,
      'rsvp': rsvp.toJson(),
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (message != null) 'message': message,
      if (dressCode != null) 'dressCode': dressCode,
      'giftLinks': giftLinks.toJson(),
      'program': program.toJson(valueToJson: (v) => v.toJson()),
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Invitacion',
      'guestName': guestName,
      'tenantName': tenantName,
      if (tenantSubdomain != null) 'tenantSubdomain': tenantSubdomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      if (heroImageUrl != null) 'heroImageUrl': heroImageUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      'eventType': eventType,
      if (eventTypeName != null) 'eventTypeName': eventTypeName,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'seatsAssigned': seatsAssigned,
      'rsvp': rsvp.toJson(),
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (message != null) 'message': message,
      if (dressCode != null) 'dressCode': dressCode,
      'giftLinks': giftLinks.toJson(),
      'program': program.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'token': token,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InvitacionImpl extends Invitacion {
  _InvitacionImpl({
    required String guestName,
    required String tenantName,
    String? tenantSubdomain,
    String? logoUrl,
    String? logoOnLightUrl,
    String? secondaryColor,
    String? heroImageUrl,
    String? primaryColor,
    required String eventType,
    String? eventTypeName,
    required DateTime date,
    String? place,
    required int seatsAssigned,
    required _iph55yuw.EstadoRsvp rsvp,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    String? message,
    String? dressCode,
    required List<String> giftLinks,
    required List<_i2cdtsvh.PortalPrograma> program,
    required String token,
  }) : super._(
         guestName: guestName,
         tenantName: tenantName,
         tenantSubdomain: tenantSubdomain,
         logoUrl: logoUrl,
         logoOnLightUrl: logoOnLightUrl,
         secondaryColor: secondaryColor,
         heroImageUrl: heroImageUrl,
         primaryColor: primaryColor,
         eventType: eventType,
         eventTypeName: eventTypeName,
         date: date,
         place: place,
         seatsAssigned: seatsAssigned,
         rsvp: rsvp,
         seatsConfirmed: seatsConfirmed,
         tableLabel: tableLabel,
         personalMessage: personalMessage,
         message: message,
         dressCode: dressCode,
         giftLinks: giftLinks,
         program: program,
         token: token,
       );

  /// Returns a shallow copy of this [Invitacion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Invitacion copyWith({
    String? guestName,
    String? tenantName,
    Object? tenantSubdomain = _Undefined,
    Object? logoUrl = _Undefined,
    Object? logoOnLightUrl = _Undefined,
    Object? secondaryColor = _Undefined,
    Object? heroImageUrl = _Undefined,
    Object? primaryColor = _Undefined,
    String? eventType,
    Object? eventTypeName = _Undefined,
    DateTime? date,
    Object? place = _Undefined,
    int? seatsAssigned,
    _iph55yuw.EstadoRsvp? rsvp,
    Object? seatsConfirmed = _Undefined,
    Object? tableLabel = _Undefined,
    Object? personalMessage = _Undefined,
    Object? message = _Undefined,
    Object? dressCode = _Undefined,
    List<String>? giftLinks,
    List<_i2cdtsvh.PortalPrograma>? program,
    String? token,
  }) {
    return Invitacion(
      guestName: guestName ?? this.guestName,
      tenantName: tenantName ?? this.tenantName,
      tenantSubdomain: tenantSubdomain is String?
          ? tenantSubdomain
          : this.tenantSubdomain,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      logoOnLightUrl: logoOnLightUrl is String?
          ? logoOnLightUrl
          : this.logoOnLightUrl,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      heroImageUrl: heroImageUrl is String? ? heroImageUrl : this.heroImageUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      eventType: eventType ?? this.eventType,
      eventTypeName: eventTypeName is String?
          ? eventTypeName
          : this.eventTypeName,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      seatsAssigned: seatsAssigned ?? this.seatsAssigned,
      rsvp: rsvp ?? this.rsvp,
      seatsConfirmed: seatsConfirmed is int?
          ? seatsConfirmed
          : this.seatsConfirmed,
      tableLabel: tableLabel is String? ? tableLabel : this.tableLabel,
      personalMessage: personalMessage is String?
          ? personalMessage
          : this.personalMessage,
      message: message is String? ? message : this.message,
      dressCode: dressCode is String? ? dressCode : this.dressCode,
      giftLinks: giftLinks ?? this.giftLinks.map((e0) => e0).toList(),
      program: program ?? this.program.map((e0) => e0.copyWith()).toList(),
      token: token ?? this.token,
    );
  }
}
