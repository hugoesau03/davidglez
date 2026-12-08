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
import '../announcements/portal_aviso.dart' as _iekiamep;
import '../cambios/extra_evento.dart' as _ic8aifry;
import '../cambios/portal_cambio.dart' as _i4ui72lk;
import '../events/estado_evento.dart' as _iyv6fwux;
import '../modulos/portal_modulo.dart' as _ix3go2un;
import '../pagos/portal_pago.dart' as _i4iiaelf;
import '../portal/portal_cita.dart' as _iv834iyp;
import '../programa/portal_programa.dart' as _i2cdtsvh;
import '../quoting/quote_detail.dart' as _i238bdgt;
import '../tasks/portal_tarea.dart' as _ix09i6mc;

/// Lo que el cliente ve de su evento en el portal. Nunca incluye costos ni
/// datos de otros clientes (ver CLAUDE.md sección 13).
abstract class PortalEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalEvent._({
    this.acceptedBaseTotal,
    this.extras,
    required this.eventId,
    required this.tenantName,
    this.logoUrl,
    this.logoOnLightUrl,
    this.primaryColor,
    this.secondaryColor,
    required this.eventType,
    this.eventTypeName,
    required this.date,
    this.place,
    required this.status,
    this.quoteFormId,
    this.quote,
    required this.announcements,
    required this.tasks,
    this.pendingChange,
    required this.payments,
    required this.modules,
    required this.program,
    this.nextAppointment,
    this.depositHint,
    this.guestsQuota,
    this.guestsEnabled,
    this.appointments,
    this.contactWhatsapp,
    this.contactPhone,
    this.inviteMessage,
    this.inviteDressCode,
    required this.inviteGiftLinks,
  });

  factory PortalEvent({
    int? acceptedBaseTotal,
    List<_ic8aifry.ExtraEvento>? extras,
    required _isc.UuidValue eventId,
    required String tenantName,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    required String eventType,
    String? eventTypeName,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    _isc.UuidValue? quoteFormId,
    _i238bdgt.QuoteDetail? quote,
    required List<_iekiamep.PortalAviso> announcements,
    required List<_ix09i6mc.PortalTarea> tasks,
    _i4ui72lk.PortalCambio? pendingChange,
    required List<_i4iiaelf.PortalPago> payments,
    required List<_ix3go2un.PortalModulo> modules,
    required List<_i2cdtsvh.PortalPrograma> program,
    _iv834iyp.PortalCita? nextAppointment,
    int? depositHint,
    int? guestsQuota,
    bool? guestsEnabled,
    List<_iv834iyp.PortalCita>? appointments,
    String? contactWhatsapp,
    String? contactPhone,
    String? inviteMessage,
    String? inviteDressCode,
    required List<String> inviteGiftLinks,
  }) = _PortalEventImpl;

  factory PortalEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalEvent(
      acceptedBaseTotal: jsonSerialization['acceptedBaseTotal'] as int?,
      extras: jsonSerialization['extras'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_ic8aifry.ExtraEvento>>(
              jsonSerialization['extras'],
            ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      tenantName: jsonSerialization['tenantName'] as String,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      logoOnLightUrl: jsonSerialization['logoOnLightUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      eventType: jsonSerialization['eventType'] as String,
      eventTypeName: jsonSerialization['eventTypeName'] as String?,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      quoteFormId: jsonSerialization['quoteFormId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['quoteFormId'],
            ),
      quote: jsonSerialization['quote'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i238bdgt.QuoteDetail>(
              jsonSerialization['quote'],
            ),
      announcements: _i4vlbx5d.Protocol()
          .deserialize<List<_iekiamep.PortalAviso>>(
            jsonSerialization['announcements'],
          ),
      tasks: _i4vlbx5d.Protocol().deserialize<List<_ix09i6mc.PortalTarea>>(
        jsonSerialization['tasks'],
      ),
      pendingChange: jsonSerialization['pendingChange'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i4ui72lk.PortalCambio>(
              jsonSerialization['pendingChange'],
            ),
      payments: _i4vlbx5d.Protocol().deserialize<List<_i4iiaelf.PortalPago>>(
        jsonSerialization['payments'],
      ),
      modules: _i4vlbx5d.Protocol().deserialize<List<_ix3go2un.PortalModulo>>(
        jsonSerialization['modules'],
      ),
      program: _i4vlbx5d.Protocol().deserialize<List<_i2cdtsvh.PortalPrograma>>(
        jsonSerialization['program'],
      ),
      nextAppointment: jsonSerialization['nextAppointment'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_iv834iyp.PortalCita>(
              jsonSerialization['nextAppointment'],
            ),
      depositHint: jsonSerialization['depositHint'] as int?,
      guestsQuota: jsonSerialization['guestsQuota'] as int?,
      guestsEnabled: jsonSerialization['guestsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['guestsEnabled']),
      appointments: jsonSerialization['appointments'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_iv834iyp.PortalCita>>(
              jsonSerialization['appointments'],
            ),
      contactWhatsapp: jsonSerialization['contactWhatsapp'] as String?,
      contactPhone: jsonSerialization['contactPhone'] as String?,
      inviteMessage: jsonSerialization['inviteMessage'] as String?,
      inviteDressCode: jsonSerialization['inviteDressCode'] as String?,
      inviteGiftLinks: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['inviteGiftLinks'],
      ),
    );
  }

  int? acceptedBaseTotal;

  List<_ic8aifry.ExtraEvento>? extras;

  _isc.UuidValue eventId;

  String tenantName;

  String? logoUrl;

  /// Logo para fondos claros; nulo usa [logoUrl].
  String? logoOnLightUrl;

  String? primaryColor;

  String? secondaryColor;

  String eventType;

  /// Nombre del tipo como lo llama el planeador, p. ej. "Boda".
  String? eventTypeName;

  DateTime date;

  String? place;

  _iyv6fwux.EstadoEvento status;

  _isc.UuidValue? quoteFormId;

  /// Última versión enviada o aceptada; nulo si el planeador no ha enviado ninguna.
  _i238bdgt.QuoteDetail? quote;

  /// Avisos del planeador, del más reciente al más antiguo.
  List<_iekiamep.PortalAviso> announcements;

  /// Pendientes del checklist, por fecha límite.
  List<_ix09i6mc.PortalTarea> tasks;

  /// Su propuesta de cotización en revisión, si hay una.
  _i4ui72lk.PortalCambio? pendingChange;

  /// Su plan de pagos, por fecha límite.
  List<_i4iiaelf.PortalPago> payments;

  /// Qué módulos están encendidos y cuáles en solo lectura.
  List<_ix3go2un.PortalModulo> modules;

  /// Programa del día, por hora; vacío si el módulo está apagado.
  List<_i2cdtsvh.PortalPrograma> program;

  /// Próxima cita con el planeador, si hay.
  _iv834iyp.PortalCita? nextAppointment;

  /// Anticipo sugerido (centavos) mientras el evento no se confirma y aún no
  /// hay plan de pagos.
  int? depositHint;

  /// Lugares totales que puede repartir entre sus invitados; nulo = sin tope.
  int? guestsQuota;

  /// Invitados se habilita hasta que hay una cotización aceptada.
  bool? guestsEnabled;

  /// Todas sus citas con el planeador (sin canceladas), por fecha.
  List<_iv834iyp.PortalCita>? appointments;

  /// WhatsApp del planeador para escribirle desde el portal.
  String? contactWhatsapp;

  /// Teléfono público del planeador para llamarle desde el portal.
  String? contactPhone;

  /// Lo que el cliente personalizó de la invitación digital.
  String? inviteMessage;

  String? inviteDressCode;

  List<String> inviteGiftLinks;

  /// Returns a shallow copy of this [PortalEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalEvent copyWith({
    int? acceptedBaseTotal,
    List<_ic8aifry.ExtraEvento>? extras,
    _isc.UuidValue? eventId,
    String? tenantName,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    String? eventType,
    String? eventTypeName,
    DateTime? date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    _isc.UuidValue? quoteFormId,
    _i238bdgt.QuoteDetail? quote,
    List<_iekiamep.PortalAviso>? announcements,
    List<_ix09i6mc.PortalTarea>? tasks,
    _i4ui72lk.PortalCambio? pendingChange,
    List<_i4iiaelf.PortalPago>? payments,
    List<_ix3go2un.PortalModulo>? modules,
    List<_i2cdtsvh.PortalPrograma>? program,
    _iv834iyp.PortalCita? nextAppointment,
    int? depositHint,
    int? guestsQuota,
    bool? guestsEnabled,
    List<_iv834iyp.PortalCita>? appointments,
    String? contactWhatsapp,
    String? contactPhone,
    String? inviteMessage,
    String? inviteDressCode,
    List<String>? inviteGiftLinks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalEvent',
      if (acceptedBaseTotal != null) 'acceptedBaseTotal': acceptedBaseTotal,
      if (extras != null)
        'extras': extras?.toJson(valueToJson: (v) => v.toJson()),
      'eventId': eventId.toJson(),
      'tenantName': tenantName,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'eventType': eventType,
      if (eventTypeName != null) 'eventTypeName': eventTypeName,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (quoteFormId != null) 'quoteFormId': quoteFormId?.toJson(),
      if (quote != null) 'quote': quote?.toJson(),
      'announcements': announcements.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      if (pendingChange != null) 'pendingChange': pendingChange?.toJson(),
      'payments': payments.toJson(valueToJson: (v) => v.toJson()),
      'modules': modules.toJson(valueToJson: (v) => v.toJson()),
      'program': program.toJson(valueToJson: (v) => v.toJson()),
      if (nextAppointment != null) 'nextAppointment': nextAppointment?.toJson(),
      if (depositHint != null) 'depositHint': depositHint,
      if (guestsQuota != null) 'guestsQuota': guestsQuota,
      if (guestsEnabled != null) 'guestsEnabled': guestsEnabled,
      if (appointments != null)
        'appointments': appointments?.toJson(valueToJson: (v) => v.toJson()),
      if (contactWhatsapp != null) 'contactWhatsapp': contactWhatsapp,
      if (contactPhone != null) 'contactPhone': contactPhone,
      if (inviteMessage != null) 'inviteMessage': inviteMessage,
      if (inviteDressCode != null) 'inviteDressCode': inviteDressCode,
      'inviteGiftLinks': inviteGiftLinks.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalEvent',
      if (acceptedBaseTotal != null) 'acceptedBaseTotal': acceptedBaseTotal,
      if (extras != null)
        'extras': extras?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'eventId': eventId.toJson(),
      'tenantName': tenantName,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (logoOnLightUrl != null) 'logoOnLightUrl': logoOnLightUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'eventType': eventType,
      if (eventTypeName != null) 'eventTypeName': eventTypeName,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (quoteFormId != null) 'quoteFormId': quoteFormId?.toJson(),
      if (quote != null) 'quote': quote?.toJsonForProtocol(),
      'announcements': announcements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (pendingChange != null)
        'pendingChange': pendingChange?.toJsonForProtocol(),
      'payments': payments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'modules': modules.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'program': program.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nextAppointment != null)
        'nextAppointment': nextAppointment?.toJsonForProtocol(),
      if (depositHint != null) 'depositHint': depositHint,
      if (guestsQuota != null) 'guestsQuota': guestsQuota,
      if (guestsEnabled != null) 'guestsEnabled': guestsEnabled,
      if (appointments != null)
        'appointments': appointments?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (contactWhatsapp != null) 'contactWhatsapp': contactWhatsapp,
      if (contactPhone != null) 'contactPhone': contactPhone,
      if (inviteMessage != null) 'inviteMessage': inviteMessage,
      if (inviteDressCode != null) 'inviteDressCode': inviteDressCode,
      'inviteGiftLinks': inviteGiftLinks.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalEventImpl extends PortalEvent {
  _PortalEventImpl({
    int? acceptedBaseTotal,
    List<_ic8aifry.ExtraEvento>? extras,
    required _isc.UuidValue eventId,
    required String tenantName,
    String? logoUrl,
    String? logoOnLightUrl,
    String? primaryColor,
    String? secondaryColor,
    required String eventType,
    String? eventTypeName,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    _isc.UuidValue? quoteFormId,
    _i238bdgt.QuoteDetail? quote,
    required List<_iekiamep.PortalAviso> announcements,
    required List<_ix09i6mc.PortalTarea> tasks,
    _i4ui72lk.PortalCambio? pendingChange,
    required List<_i4iiaelf.PortalPago> payments,
    required List<_ix3go2un.PortalModulo> modules,
    required List<_i2cdtsvh.PortalPrograma> program,
    _iv834iyp.PortalCita? nextAppointment,
    int? depositHint,
    int? guestsQuota,
    bool? guestsEnabled,
    List<_iv834iyp.PortalCita>? appointments,
    String? contactWhatsapp,
    String? contactPhone,
    String? inviteMessage,
    String? inviteDressCode,
    required List<String> inviteGiftLinks,
  }) : super._(
         acceptedBaseTotal: acceptedBaseTotal,
         extras: extras,
         eventId: eventId,
         tenantName: tenantName,
         logoUrl: logoUrl,
         logoOnLightUrl: logoOnLightUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
         eventType: eventType,
         eventTypeName: eventTypeName,
         date: date,
         place: place,
         status: status,
         quoteFormId: quoteFormId,
         quote: quote,
         announcements: announcements,
         tasks: tasks,
         pendingChange: pendingChange,
         payments: payments,
         modules: modules,
         program: program,
         nextAppointment: nextAppointment,
         depositHint: depositHint,
         guestsQuota: guestsQuota,
         guestsEnabled: guestsEnabled,
         appointments: appointments,
         contactWhatsapp: contactWhatsapp,
         contactPhone: contactPhone,
         inviteMessage: inviteMessage,
         inviteDressCode: inviteDressCode,
         inviteGiftLinks: inviteGiftLinks,
       );

  /// Returns a shallow copy of this [PortalEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalEvent copyWith({
    Object? acceptedBaseTotal = _Undefined,
    Object? extras = _Undefined,
    _isc.UuidValue? eventId,
    String? tenantName,
    Object? logoUrl = _Undefined,
    Object? logoOnLightUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
    String? eventType,
    Object? eventTypeName = _Undefined,
    DateTime? date,
    Object? place = _Undefined,
    _iyv6fwux.EstadoEvento? status,
    Object? quoteFormId = _Undefined,
    Object? quote = _Undefined,
    List<_iekiamep.PortalAviso>? announcements,
    List<_ix09i6mc.PortalTarea>? tasks,
    Object? pendingChange = _Undefined,
    List<_i4iiaelf.PortalPago>? payments,
    List<_ix3go2un.PortalModulo>? modules,
    List<_i2cdtsvh.PortalPrograma>? program,
    Object? nextAppointment = _Undefined,
    Object? depositHint = _Undefined,
    Object? guestsQuota = _Undefined,
    Object? guestsEnabled = _Undefined,
    Object? appointments = _Undefined,
    Object? contactWhatsapp = _Undefined,
    Object? contactPhone = _Undefined,
    Object? inviteMessage = _Undefined,
    Object? inviteDressCode = _Undefined,
    List<String>? inviteGiftLinks,
  }) {
    return PortalEvent(
      acceptedBaseTotal: acceptedBaseTotal is int?
          ? acceptedBaseTotal
          : this.acceptedBaseTotal,
      extras: extras is List<_ic8aifry.ExtraEvento>?
          ? extras
          : this.extras?.map((e0) => e0.copyWith()).toList(),
      eventId: eventId ?? this.eventId,
      tenantName: tenantName ?? this.tenantName,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      logoOnLightUrl: logoOnLightUrl is String?
          ? logoOnLightUrl
          : this.logoOnLightUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      eventType: eventType ?? this.eventType,
      eventTypeName: eventTypeName is String?
          ? eventTypeName
          : this.eventTypeName,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      quoteFormId: quoteFormId is _isc.UuidValue?
          ? quoteFormId
          : this.quoteFormId,
      quote: quote is _i238bdgt.QuoteDetail? ? quote : this.quote?.copyWith(),
      announcements:
          announcements ??
          this.announcements.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      pendingChange: pendingChange is _i4ui72lk.PortalCambio?
          ? pendingChange
          : this.pendingChange?.copyWith(),
      payments: payments ?? this.payments.map((e0) => e0.copyWith()).toList(),
      modules: modules ?? this.modules.map((e0) => e0.copyWith()).toList(),
      program: program ?? this.program.map((e0) => e0.copyWith()).toList(),
      nextAppointment: nextAppointment is _iv834iyp.PortalCita?
          ? nextAppointment
          : this.nextAppointment?.copyWith(),
      depositHint: depositHint is int? ? depositHint : this.depositHint,
      guestsQuota: guestsQuota is int? ? guestsQuota : this.guestsQuota,
      guestsEnabled: guestsEnabled is bool?
          ? guestsEnabled
          : this.guestsEnabled,
      appointments: appointments is List<_iv834iyp.PortalCita>?
          ? appointments
          : this.appointments?.map((e0) => e0.copyWith()).toList(),
      contactWhatsapp: contactWhatsapp is String?
          ? contactWhatsapp
          : this.contactWhatsapp,
      contactPhone: contactPhone is String? ? contactPhone : this.contactPhone,
      inviteMessage: inviteMessage is String?
          ? inviteMessage
          : this.inviteMessage,
      inviteDressCode: inviteDressCode is String?
          ? inviteDressCode
          : this.inviteDressCode,
      inviteGiftLinks:
          inviteGiftLinks ?? this.inviteGiftLinks.map((e0) => e0).toList(),
    );
  }
}
