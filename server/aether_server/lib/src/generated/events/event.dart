/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aether_server/src/generated/protocol.dart' as _ioikxmwd;
import 'package:serverpod/serverpod.dart' as _is;
import '../clients/event_client.dart' as _i5v0s3mz;
import '../events/estado_evento.dart' as _iyv6fwux;
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../quoting/seleccion_campo.dart' as _i5u3f52g;
import '../tenants/tenant.dart' as _ieya62zs;
import '../users/app_user.dart' as _ispn7qta;

/// Un evento de un cliente. Ver CLAUDE.md secciones 5 y 11.
abstract class Event
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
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
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue clientId,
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
    _is.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _is.UuidValue? quoteFormId,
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
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      clientId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['clientId'],
      ),
      client: jsonSerialization['client'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_i5v0s3mz.EventClient>(
              jsonSerialization['client'],
            ),
      type: jsonSerialization['type'] as String,
      date: _is.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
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
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['inviteGiftLinks'],
            ),
      coordinatorUserId: jsonSerialization['coordinatorUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['coordinatorUserId'],
            ),
      coordinator: jsonSerialization['coordinator'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_ispn7qta.AppUser>(
              jsonSerialization['coordinator'],
            ),
      quoteFormId: jsonSerialization['quoteFormId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['quoteFormId'],
            ),
      quoteForm: jsonSerialization['quoteForm'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['quoteForm'],
            ),
      quoteItems: jsonSerialization['quoteItems'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_i5u3f52g.SeleccionCampo>>(
              jsonSerialization['quoteItems'],
            ),
      quoteGuestsMin: jsonSerialization['quoteGuestsMin'] as int?,
      quoteGuestsMax: jsonSerialization['quoteGuestsMax'] as int?,
      portalTokenHash: jsonSerialization['portalTokenHash'] as String?,
      portalTokenExpiresAt: jsonSerialization['portalTokenExpiresAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['portalTokenExpiresAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventTable();

  static const db = EventRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue clientId;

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

  _is.UuidValue? coordinatorUserId;

  _ispn7qta.AppUser? coordinator;

  _is.UuidValue? quoteFormId;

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

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Event copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? clientId,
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
    _is.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _is.UuidValue? quoteFormId,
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

  static EventInclude include({
    _ieya62zs.TenantInclude? tenant,
    _i5v0s3mz.EventClientInclude? client,
    _ispn7qta.AppUserInclude? coordinator,
    _i7nhazzf.QuoteFormInclude? quoteForm,
  }) {
    return EventInclude._(
      tenant: tenant,
      client: client,
      coordinator: coordinator,
      quoteForm: quoteForm,
    );
  }

  static EventIncludeList includeList({
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    EventInclude? include,
  }) {
    return EventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventImpl extends Event {
  _EventImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue clientId,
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
    _is.UuidValue? coordinatorUserId,
    _ispn7qta.AppUser? coordinator,
    _is.UuidValue? quoteFormId,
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
  @_is.useResult
  @override
  Event copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? clientId,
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
      id: id is _is.UuidValue? ? id : this.id,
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
      coordinatorUserId: coordinatorUserId is _is.UuidValue?
          ? coordinatorUserId
          : this.coordinatorUserId,
      coordinator: coordinator is _ispn7qta.AppUser?
          ? coordinator
          : this.coordinator?.copyWith(),
      quoteFormId: quoteFormId is _is.UuidValue?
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

class EventUpdateTable extends _is.UpdateTable<EventTable> {
  EventUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> clientId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.clientId,
        value,
      );

  _is.ColumnValue<String, String> type(String value) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> date(DateTime value) => _is.ColumnValue(
    table.date,
    value,
  );

  _is.ColumnValue<String, String> place(String? value) => _is.ColumnValue(
    table.place,
    value,
  );

  _is.ColumnValue<_iyv6fwux.EstadoEvento, _iyv6fwux.EstadoEvento> status(
    _iyv6fwux.EstadoEvento value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> guests(int? value) => _is.ColumnValue(
    table.guests,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<String, String> inviteMessage(String? value) =>
      _is.ColumnValue(
        table.inviteMessage,
        value,
      );

  _is.ColumnValue<String, String> inviteDressCode(String? value) =>
      _is.ColumnValue(
        table.inviteDressCode,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> inviteGiftLinks(
    List<String>? value,
  ) => _is.ColumnValue(
    table.inviteGiftLinks,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> coordinatorUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.coordinatorUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> quoteFormId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.quoteFormId,
    value,
  );

  _is.ColumnValue<
    List<_i5u3f52g.SeleccionCampo>,
    List<_i5u3f52g.SeleccionCampo>
  >
  quoteItems(List<_i5u3f52g.SeleccionCampo>? value) => _is.ColumnValue(
    table.quoteItems,
    value,
  );

  _is.ColumnValue<int, int> quoteGuestsMin(int? value) => _is.ColumnValue(
    table.quoteGuestsMin,
    value,
  );

  _is.ColumnValue<int, int> quoteGuestsMax(int? value) => _is.ColumnValue(
    table.quoteGuestsMax,
    value,
  );

  _is.ColumnValue<String, String> portalTokenHash(String? value) =>
      _is.ColumnValue(
        table.portalTokenHash,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> portalTokenExpiresAt(DateTime? value) =>
      _is.ColumnValue(
        table.portalTokenExpiresAt,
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

class EventTable extends _is.Table<_is.UuidValue?> {
  EventTable({super.tableRelation}) : super(tableName: 'event') {
    updateTable = EventUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    clientId = _is.ColumnUuid(
      'clientId',
      this,
    );
    type = _is.ColumnString(
      'type',
      this,
    );
    date = _is.ColumnDateTime(
      'date',
      this,
    );
    place = _is.ColumnString(
      'place',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    guests = _is.ColumnInt(
      'guests',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    inviteMessage = _is.ColumnString(
      'inviteMessage',
      this,
    );
    inviteDressCode = _is.ColumnString(
      'inviteDressCode',
      this,
    );
    inviteGiftLinks = _is.ColumnSerializable<List<String>>(
      'inviteGiftLinks',
      this,
    );
    coordinatorUserId = _is.ColumnUuid(
      'coordinatorUserId',
      this,
    );
    quoteFormId = _is.ColumnUuid(
      'quoteFormId',
      this,
    );
    quoteItems = _is.ColumnSerializable<List<_i5u3f52g.SeleccionCampo>>(
      'quoteItems',
      this,
    );
    quoteGuestsMin = _is.ColumnInt(
      'quoteGuestsMin',
      this,
    );
    quoteGuestsMax = _is.ColumnInt(
      'quoteGuestsMax',
      this,
    );
    portalTokenHash = _is.ColumnString(
      'portalTokenHash',
      this,
    );
    portalTokenExpiresAt = _is.ColumnDateTime(
      'portalTokenExpiresAt',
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

  late final EventUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid clientId;

  _i5v0s3mz.EventClientTable? _client;

  /// "boda", "xv_anos", "bautizo", "primera_comunion", "empresarial", "renta"...
  late final _is.ColumnString type;

  /// Fecha del evento, sin hora (ver CLAUDE.md sección 15).
  late final _is.ColumnDateTime date;

  late final _is.ColumnString place;

  late final _is.ColumnEnum<_iyv6fwux.EstadoEvento> status;

  /// Invitados aproximados y comentarios que dejó el prospecto al registrarse.
  late final _is.ColumnInt guests;

  late final _is.ColumnString notes;

  /// Personalización de la invitación digital (la elige el cliente).
  late final _is.ColumnString inviteMessage;

  late final _is.ColumnString inviteDressCode;

  /// Links de la mesa de regalos (http o https).
  late final _is.ColumnSerializable<List<String>> inviteGiftLinks;

  late final _is.ColumnUuid coordinatorUserId;

  _ispn7qta.AppUserTable? _coordinator;

  late final _is.ColumnUuid quoteFormId;

  _i7nhazzf.QuoteFormTable? _quoteForm;

  /// Cotización armada para este evento: productos del catálogo, lo fijo
  /// y los precios especiales. Nulo = usa la plantilla de su tipo de evento.
  late final _is.ColumnSerializable<List<_i5u3f52g.SeleccionCampo>> quoteItems;

  /// Rango de invitados de la cotización de este evento; nulo = el de su
  /// plantilla (o 1 a 5000 si no tiene).
  late final _is.ColumnInt quoteGuestsMin;

  late final _is.ColumnInt quoteGuestsMax;

  /// HMAC del token del link del portal; el token en claro solo existe en el
  /// link que comparte el planeador. Generar uno nuevo revoca el anterior.
  late final _is.ColumnString portalTokenHash;

  late final _is.ColumnDateTime portalTokenExpiresAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Event.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _i5v0s3mz.EventClientTable get client {
    if (_client != null) return _client!;
    _client = _is.createRelationTable(
      relationFieldName: 'client',
      field: Event.t.clientId,
      foreignField: _i5v0s3mz.EventClient.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5v0s3mz.EventClientTable(tableRelation: foreignTableRelation),
    );
    return _client!;
  }

  _ispn7qta.AppUserTable get coordinator {
    if (_coordinator != null) return _coordinator!;
    _coordinator = _is.createRelationTable(
      relationFieldName: 'coordinator',
      field: Event.t.coordinatorUserId,
      foreignField: _ispn7qta.AppUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ispn7qta.AppUserTable(tableRelation: foreignTableRelation),
    );
    return _coordinator!;
  }

  _i7nhazzf.QuoteFormTable get quoteForm {
    if (_quoteForm != null) return _quoteForm!;
    _quoteForm = _is.createRelationTable(
      relationFieldName: 'quoteForm',
      field: Event.t.quoteFormId,
      foreignField: _i7nhazzf.QuoteForm.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7nhazzf.QuoteFormTable(tableRelation: foreignTableRelation),
    );
    return _quoteForm!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    clientId,
    type,
    date,
    place,
    status,
    guests,
    notes,
    inviteMessage,
    inviteDressCode,
    inviteGiftLinks,
    coordinatorUserId,
    quoteFormId,
    quoteItems,
    quoteGuestsMin,
    quoteGuestsMax,
    portalTokenHash,
    portalTokenExpiresAt,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'client') {
      return client;
    }
    if (relationField == 'coordinator') {
      return coordinator;
    }
    if (relationField == 'quoteForm') {
      return quoteForm;
    }
    return null;
  }
}

class EventInclude extends _is.IncludeObject {
  EventInclude._({
    _ieya62zs.TenantInclude? tenant,
    _i5v0s3mz.EventClientInclude? client,
    _ispn7qta.AppUserInclude? coordinator,
    _i7nhazzf.QuoteFormInclude? quoteForm,
  }) {
    _tenant = tenant;
    _client = client;
    _coordinator = coordinator;
    _quoteForm = quoteForm;
  }

  _ieya62zs.TenantInclude? _tenant;

  _i5v0s3mz.EventClientInclude? _client;

  _ispn7qta.AppUserInclude? _coordinator;

  _i7nhazzf.QuoteFormInclude? _quoteForm;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'client': _client,
    'coordinator': _coordinator,
    'quoteForm': _quoteForm,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Event.t;
}

class EventIncludeList extends _is.IncludeList {
  EventIncludeList._({
    _is.WhereExpressionBuilder<EventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Event.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Event.t;
}

class EventRepository {
  const EventRepository._();

  final attachRow = const EventAttachRowRepository._();

  final detachRow = const EventDetachRowRepository._();

  /// Returns a list of [Event]s matching the given query parameters.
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
  Future<List<Event>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Event>(
      where: where?.call(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Event] matching the given query parameters.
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
  Future<Event?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Event>(
      where: where?.call(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Event] by its [id] or null if no such row exists.
  Future<Event?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Event>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Event]s in the list and returns the inserted rows.
  ///
  /// The returned [Event]s will have their `id` fields set.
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
  Future<List<Event>> insert(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Event>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Event] and returns the inserted row.
  ///
  /// The returned [Event] will have its `id` field set.
  Future<Event> insertRow(
    _is.DatabaseSession session,
    Event row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Event>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Event]s in the list and returns the resulting rows.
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
  /// The returned [Event]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> upsert(
    _is.DatabaseSession session,
    List<Event> rows, {
    required _is.ColumnSelections<EventTable> conflictColumns,
    _is.ColumnSelections<EventTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Event>(
      rows,
      conflictColumns: conflictColumns(Event.t),
      updateColumns: updateColumns?.call(Event.t),
      updateWhere: updateWhere?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Event] and returns the resulting row.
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
  /// The returned [Event] will have its `id` field set.
  Future<Event?> upsertRow(
    _is.DatabaseSession session,
    Event row, {
    required _is.ColumnSelections<EventTable> conflictColumns,
    _is.ColumnSelections<EventTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Event>(
      row,
      conflictColumns: conflictColumns(Event.t),
      updateColumns: updateColumns?.call(Event.t),
      updateWhere: updateWhere?.call(Event.t),
      transaction: transaction,
    );
  }

  /// Updates all [Event]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> update(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.ColumnSelections<EventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Event>(
      rows,
      columns: columns?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Event]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Event> updateRow(
    _is.DatabaseSession session,
    Event row, {
    _is.ColumnSelections<EventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Event>(
      row,
      columns: columns?.call(Event.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Event] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Event?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Event>(
      id,
      columnValues: columnValues(Event.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Event]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Event>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Event>(
      columnValues: columnValues(Event.t.updateTable),
      where: where(Event.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Event]s in the list and returns the deleted rows.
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
  Future<List<Event>> delete(
    _is.DatabaseSession session,
    List<Event> rows, {
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Event>(
      rows,
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Event].
  Future<Event> deleteRow(
    _is.DatabaseSession session,
    Event row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Event>(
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
  Future<List<Event>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTable> where,
    _is.OrderByBuilder<EventTable>? orderBy,
    _is.OrderByListBuilder<EventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Event>(
      where: where(Event.t),
      orderBy: orderBy?.call(Event.t),
      orderByList: orderByList?.call(Event.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Event>(
      where: where?.call(Event.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Event] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Event>(
      where: where(Event.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventAttachRowRepository {
  const EventAttachRowRepository._();

  /// Creates a relation between the given [Event] and [Tenant]
  /// by setting the [Event]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Event event,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $event = event.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Event] and [EventClient]
  /// by setting the [Event]'s foreign key `clientId` to refer to the [EventClient].
  Future<void> client(
    _is.DatabaseSession session,
    Event event,
    _i5v0s3mz.EventClient client, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }
    if (client.id == null) {
      throw ArgumentError.notNull('client.id');
    }

    var $event = event.copyWith(clientId: client.id);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.clientId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Event] and [AppUser]
  /// by setting the [Event]'s foreign key `coordinatorUserId` to refer to the [AppUser].
  Future<void> coordinator(
    _is.DatabaseSession session,
    Event event,
    _ispn7qta.AppUser coordinator, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }
    if (coordinator.id == null) {
      throw ArgumentError.notNull('coordinator.id');
    }

    var $event = event.copyWith(coordinatorUserId: coordinator.id);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.coordinatorUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Event] and [QuoteForm]
  /// by setting the [Event]'s foreign key `quoteFormId` to refer to the [QuoteForm].
  Future<void> quoteForm(
    _is.DatabaseSession session,
    Event event,
    _i7nhazzf.QuoteForm quoteForm, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }
    if (quoteForm.id == null) {
      throw ArgumentError.notNull('quoteForm.id');
    }

    var $event = event.copyWith(quoteFormId: quoteForm.id);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.quoteFormId],
      transaction: transaction,
    );
  }
}

class EventDetachRowRepository {
  const EventDetachRowRepository._();

  /// Detaches the relation between this [Event] and the [AppUser] set in `coordinator`
  /// by setting the [Event]'s foreign key `coordinatorUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> coordinator(
    _is.DatabaseSession session,
    Event event, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $event = event.copyWith(coordinatorUserId: null);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.coordinatorUserId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [Event] and the [QuoteForm] set in `quoteForm`
  /// by setting the [Event]'s foreign key `quoteFormId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> quoteForm(
    _is.DatabaseSession session,
    Event event, {
    _is.Transaction? transaction,
  }) async {
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $event = event.copyWith(quoteFormId: null);
    await session.db.updateRow<Event>(
      $event,
      columns: [Event.t.quoteFormId],
      transaction: transaction,
    );
  }
}
