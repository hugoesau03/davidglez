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
import '../clients/event_client.dart' as _i5v0s3mz;
import '../events/estado_evento.dart' as _iyv6fwux;
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../quoting/seleccion_campo.dart' as _i5u3f52g;
import '../tenants/tenant.dart' as _ieya62zs;
import '../users/app_user.dart' as _ispn7qta;

/// Un evento de un cliente. Ver CLAUDE.md secciones 5 y 11.
abstract class Event
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Event._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.clientId,
    this.client,
    required this.type,
    required this.date,
    this.place,
    _iyv6fwux.EstadoEvento? status,
    this.guests,
    this.notes,
    this.inviteMessage,
    this.inviteDressCode,
    this.inviteGiftLinks,
    this.coordinatorUserId,
    this.coordinator,
    this.quoteFormId,
    this.quoteForm,
    this.quoteItems,
    this.quoteGuestsMin,
    this.quoteGuestsMax,
    this.portalTokenHash,
    this.portalTokenExpiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _iyv6fwux.EstadoEvento.prospecto,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Event({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue clientId,
    _i5v0s3mz.EventClient? client,
    required String type,
    required DateTime date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    int? guests,
    String? notes,
    String? inviteMessage,
    String? inviteDressCode,
    List<String>? inviteGiftLinks,
    _isc.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _isc.UuidValue? quoteFormId,
    _i7nhazzf.QuoteForm? quoteForm,
    List<_i5u3f52g.SeleccionCampo>? quoteItems,
    int? quoteGuestsMin,
    int? quoteGuestsMax,
    String? portalTokenHash,
    DateTime? portalTokenExpiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventImpl;

  factory Event.fromJson(Map<String, dynamic> jsonSerialization) {
    return Event(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      clientId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['clientId'],
      ),
      client: jsonSerialization['client'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i5v0s3mz.EventClient>(
              jsonSerialization['client'],
            ),
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _iyv6fwux.EstadoEvento.fromJson(
              (jsonSerialization['status'] as String),
            ),
      guests: jsonSerialization['guests'] as int?,
      notes: jsonSerialization['notes'] as String?,
      inviteMessage: jsonSerialization['inviteMessage'] as String?,
      inviteDressCode: jsonSerialization['inviteDressCode'] as String?,
      inviteGiftLinks: jsonSerialization['inviteGiftLinks'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['inviteGiftLinks'],
            ),
      coordinatorUserId: jsonSerialization['coordinatorUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['coordinatorUserId'],
            ),
      coordinator: jsonSerialization['coordinator'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ispn7qta.AppUser>(
              jsonSerialization['coordinator'],
            ),
      quoteFormId: jsonSerialization['quoteFormId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['quoteFormId'],
            ),
      quoteForm: jsonSerialization['quoteForm'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['quoteForm'],
            ),
      quoteItems: jsonSerialization['quoteItems'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_i5u3f52g.SeleccionCampo>>(
              jsonSerialization['quoteItems'],
            ),
      quoteGuestsMin: jsonSerialization['quoteGuestsMin'] as int?,
      quoteGuestsMax: jsonSerialization['quoteGuestsMax'] as int?,
      portalTokenHash: jsonSerialization['portalTokenHash'] as String?,
      portalTokenExpiresAt: jsonSerialization['portalTokenExpiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['portalTokenExpiresAt'],
            ),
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

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue clientId;

  _i5v0s3mz.EventClient? client;

  /// "boda", "xv_anos", "bautizo", "primera_comunion", "empresarial", "renta"...
  String type;

  /// Fecha del evento, sin hora (ver CLAUDE.md sección 15).
  DateTime date;

  String? place;

  _iyv6fwux.EstadoEvento status;

  /// Invitados aproximados y comentarios que dejó el prospecto al registrarse.
  int? guests;

  String? notes;

  /// Personalización de la invitación digital (la elige el cliente).
  String? inviteMessage;

  String? inviteDressCode;

  /// Links de la mesa de regalos (http o https).
  List<String>? inviteGiftLinks;

  _isc.UuidValue? coordinatorUserId;

  _ispn7qta.AppUser? coordinator;

  _isc.UuidValue? quoteFormId;

  _i7nhazzf.QuoteForm? quoteForm;

  /// Cotización armada para este evento: productos del catálogo, lo fijo
  /// y los precios especiales. Nulo = usa la plantilla de su tipo de evento.
  List<_i5u3f52g.SeleccionCampo>? quoteItems;

  /// Rango de invitados de la cotización de este evento; nulo = el de su
  /// plantilla (o 1 a 5000 si no tiene).
  int? quoteGuestsMin;

  int? quoteGuestsMax;

  /// HMAC del token del link del portal; el token en claro solo existe en el
  /// link que comparte el planeador. Generar uno nuevo revoca el anterior.
  String? portalTokenHash;

  DateTime? portalTokenExpiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Event copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? clientId,
    _i5v0s3mz.EventClient? client,
    String? type,
    DateTime? date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    int? guests,
    String? notes,
    String? inviteMessage,
    String? inviteDressCode,
    List<String>? inviteGiftLinks,
    _isc.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _isc.UuidValue? quoteFormId,
    _i7nhazzf.QuoteForm? quoteForm,
    List<_i5u3f52g.SeleccionCampo>? quoteItems,
    int? quoteGuestsMin,
    int? quoteGuestsMax,
    String? portalTokenHash,
    DateTime? portalTokenExpiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'clientId': clientId.toJson(),
      if (client != null) 'client': client?.toJson(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (guests != null) 'guests': guests,
      if (notes != null) 'notes': notes,
      if (inviteMessage != null) 'inviteMessage': inviteMessage,
      if (inviteDressCode != null) 'inviteDressCode': inviteDressCode,
      if (inviteGiftLinks != null) 'inviteGiftLinks': inviteGiftLinks?.toJson(),
      if (coordinatorUserId != null)
        'coordinatorUserId': coordinatorUserId?.toJson(),
      if (coordinator != null) 'coordinator': coordinator?.toJson(),
      if (quoteFormId != null) 'quoteFormId': quoteFormId?.toJson(),
      if (quoteForm != null) 'quoteForm': quoteForm?.toJson(),
      if (quoteItems != null)
        'quoteItems': quoteItems?.toJson(valueToJson: (v) => v.toJson()),
      if (quoteGuestsMin != null) 'quoteGuestsMin': quoteGuestsMin,
      if (quoteGuestsMax != null) 'quoteGuestsMax': quoteGuestsMax,
      if (portalTokenHash != null) 'portalTokenHash': portalTokenHash,
      if (portalTokenExpiresAt != null)
        'portalTokenExpiresAt': portalTokenExpiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'clientId': clientId.toJson(),
      if (client != null) 'client': client?.toJsonForProtocol(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      if (guests != null) 'guests': guests,
      if (notes != null) 'notes': notes,
      if (inviteMessage != null) 'inviteMessage': inviteMessage,
      if (inviteDressCode != null) 'inviteDressCode': inviteDressCode,
      if (inviteGiftLinks != null) 'inviteGiftLinks': inviteGiftLinks?.toJson(),
      if (coordinatorUserId != null)
        'coordinatorUserId': coordinatorUserId?.toJson(),
      if (coordinator != null) 'coordinator': coordinator?.toJsonForProtocol(),
      if (quoteFormId != null) 'quoteFormId': quoteFormId?.toJson(),
      if (quoteForm != null) 'quoteForm': quoteForm?.toJsonForProtocol(),
      if (quoteItems != null)
        'quoteItems': quoteItems?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (quoteGuestsMin != null) 'quoteGuestsMin': quoteGuestsMin,
      if (quoteGuestsMax != null) 'quoteGuestsMax': quoteGuestsMax,
      if (portalTokenHash != null) 'portalTokenHash': portalTokenHash,
      if (portalTokenExpiresAt != null)
        'portalTokenExpiresAt': portalTokenExpiresAt?.toJson(),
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

class _EventImpl extends Event {
  _EventImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue clientId,
    _i5v0s3mz.EventClient? client,
    required String type,
    required DateTime date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    int? guests,
    String? notes,
    String? inviteMessage,
    String? inviteDressCode,
    List<String>? inviteGiftLinks,
    _isc.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _isc.UuidValue? quoteFormId,
    _i7nhazzf.QuoteForm? quoteForm,
    List<_i5u3f52g.SeleccionCampo>? quoteItems,
    int? quoteGuestsMin,
    int? quoteGuestsMax,
    String? portalTokenHash,
    DateTime? portalTokenExpiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         clientId: clientId,
         client: client,
         type: type,
         date: date,
         place: place,
         status: status,
         guests: guests,
         notes: notes,
         inviteMessage: inviteMessage,
         inviteDressCode: inviteDressCode,
         inviteGiftLinks: inviteGiftLinks,
         coordinatorUserId: coordinatorUserId,
         coordinator: coordinator,
         quoteFormId: quoteFormId,
         quoteForm: quoteForm,
         quoteItems: quoteItems,
         quoteGuestsMin: quoteGuestsMin,
         quoteGuestsMax: quoteGuestsMax,
         portalTokenHash: portalTokenHash,
         portalTokenExpiresAt: portalTokenExpiresAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Event copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? clientId,
    Object? client = _Undefined,
    String? type,
    DateTime? date,
    Object? place = _Undefined,
    _iyv6fwux.EstadoEvento? status,
    Object? guests = _Undefined,
    Object? notes = _Undefined,
    Object? inviteMessage = _Undefined,
    Object? inviteDressCode = _Undefined,
    Object? inviteGiftLinks = _Undefined,
    Object? coordinatorUserId = _Undefined,
    Object? coordinator = _Undefined,
    Object? quoteFormId = _Undefined,
    Object? quoteForm = _Undefined,
    Object? quoteItems = _Undefined,
    Object? quoteGuestsMin = _Undefined,
    Object? quoteGuestsMax = _Undefined,
    Object? portalTokenHash = _Undefined,
    Object? portalTokenExpiresAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Event(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      clientId: clientId ?? this.clientId,
      client: client is _i5v0s3mz.EventClient?
          ? client
          : this.client?.copyWith(),
      type: type ?? this.type,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      guests: guests is int? ? guests : this.guests,
      notes: notes is String? ? notes : this.notes,
      inviteMessage: inviteMessage is String?
          ? inviteMessage
          : this.inviteMessage,
      inviteDressCode: inviteDressCode is String?
          ? inviteDressCode
          : this.inviteDressCode,
      inviteGiftLinks: inviteGiftLinks is List<String>?
          ? inviteGiftLinks
          : this.inviteGiftLinks?.map((e0) => e0).toList(),
      coordinatorUserId: coordinatorUserId is _isc.UuidValue?
          ? coordinatorUserId
          : this.coordinatorUserId,
      coordinator: coordinator is _ispn7qta.AppUser?
          ? coordinator
          : this.coordinator?.copyWith(),
      quoteFormId: quoteFormId is _isc.UuidValue?
          ? quoteFormId
          : this.quoteFormId,
      quoteForm: quoteForm is _i7nhazzf.QuoteForm?
          ? quoteForm
          : this.quoteForm?.copyWith(),
      quoteItems: quoteItems is List<_i5u3f52g.SeleccionCampo>?
          ? quoteItems
          : this.quoteItems?.map((e0) => e0.copyWith()).toList(),
      quoteGuestsMin: quoteGuestsMin is int?
          ? quoteGuestsMin
          : this.quoteGuestsMin,
      quoteGuestsMax: quoteGuestsMax is int?
          ? quoteGuestsMax
          : this.quoteGuestsMax,
      portalTokenHash: portalTokenHash is String?
          ? portalTokenHash
          : this.portalTokenHash,
      portalTokenExpiresAt: portalTokenExpiresAt is DateTime?
          ? portalTokenExpiresAt
          : this.portalTokenExpiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
