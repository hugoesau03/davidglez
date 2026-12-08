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
import '../events/event.dart' as _inam5zsn;
import '../guests/estado_rsvp.dart' as _iph55yuw;
import '../tenants/tenant.dart' as _ieya62zs;

/// Un invitado de un evento. Una invitación (y un QR) por invitado, no por persona.
abstract class Guest
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Guest._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.name,
    this.phone,
    int? seatsAssigned,
    this.seatsConfirmed,
    this.tableLabel,
    this.personalMessage,
    this.openedAt,
    this.lastOpenedAt,
    int? openCount,
    this.respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : seatsAssigned = seatsAssigned ?? 1,
       openCount = openCount ?? 0,
       rsvp = rsvp ?? _iph55yuw.EstadoRsvp.pendiente,
       optOut = optOut ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Guest({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _GuestImpl;

  factory Guest.fromJson(Map<String, dynamic> jsonSerialization) {
    return Guest(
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
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      seatsAssigned: jsonSerialization['seatsAssigned'] as int?,
      seatsConfirmed: jsonSerialization['seatsConfirmed'] as int?,
      tableLabel: jsonSerialization['tableLabel'] as String?,
      personalMessage: jsonSerialization['personalMessage'] as String?,
      openedAt: jsonSerialization['openedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['openedAt']),
      lastOpenedAt: jsonSerialization['lastOpenedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastOpenedAt'],
            ),
      openCount: jsonSerialization['openCount'] as int?,
      respondedAt: jsonSerialization['respondedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['respondedAt'],
            ),
      rsvp: jsonSerialization['rsvp'] == null
          ? null
          : _iph55yuw.EstadoRsvp.fromJson(
              (jsonSerialization['rsvp'] as String),
            ),
      optOut: jsonSerialization['optOut'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['optOut']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = GuestTable();

  static const db = GuestRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  String name;

  /// E.164 (+52...).
  String? phone;

  int seatsAssigned;

  int? seatsConfirmed;

  String? tableLabel;

  /// Texto personal que sale en su invitación ("Tía Rosa, te esperamos…").
  String? personalMessage;

  /// Seguimiento de la invitación web: cuándo la abrió por primera y última
  /// vez, cuántas veces, y cuándo respondió.
  DateTime? openedAt;

  DateTime? lastOpenedAt;

  int openCount;

  DateTime? respondedAt;

  _iph55yuw.EstadoRsvp rsvp;

  /// Pidió no recibir mensajes (BAJA).
  bool optOut;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Guest copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Guest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      'seatsAssigned': seatsAssigned,
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (openedAt != null) 'openedAt': openedAt?.toJson(),
      if (lastOpenedAt != null) 'lastOpenedAt': lastOpenedAt?.toJson(),
      'openCount': openCount,
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'rsvp': rsvp.toJson(),
      'optOut': optOut,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Guest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'name': name,
      if (phone != null) 'phone': phone,
      'seatsAssigned': seatsAssigned,
      if (seatsConfirmed != null) 'seatsConfirmed': seatsConfirmed,
      if (tableLabel != null) 'tableLabel': tableLabel,
      if (personalMessage != null) 'personalMessage': personalMessage,
      if (openedAt != null) 'openedAt': openedAt?.toJson(),
      if (lastOpenedAt != null) 'lastOpenedAt': lastOpenedAt?.toJson(),
      'openCount': openCount,
      if (respondedAt != null) 'respondedAt': respondedAt?.toJson(),
      'rsvp': rsvp.toJson(),
      'optOut': optOut,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static GuestInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return GuestInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static GuestIncludeList includeList({
    _is.WhereExpressionBuilder<GuestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    GuestInclude? include,
  }) {
    return GuestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestImpl extends Guest {
  _GuestImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String name,
    String? phone,
    int? seatsAssigned,
    int? seatsConfirmed,
    String? tableLabel,
    String? personalMessage,
    DateTime? openedAt,
    DateTime? lastOpenedAt,
    int? openCount,
    DateTime? respondedAt,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         name: name,
         phone: phone,
         seatsAssigned: seatsAssigned,
         seatsConfirmed: seatsConfirmed,
         tableLabel: tableLabel,
         personalMessage: personalMessage,
         openedAt: openedAt,
         lastOpenedAt: lastOpenedAt,
         openCount: openCount,
         respondedAt: respondedAt,
         rsvp: rsvp,
         optOut: optOut,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Guest copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    String? name,
    Object? phone = _Undefined,
    int? seatsAssigned,
    Object? seatsConfirmed = _Undefined,
    Object? tableLabel = _Undefined,
    Object? personalMessage = _Undefined,
    Object? openedAt = _Undefined,
    Object? lastOpenedAt = _Undefined,
    int? openCount,
    Object? respondedAt = _Undefined,
    _iph55yuw.EstadoRsvp? rsvp,
    bool? optOut,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Guest(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      seatsAssigned: seatsAssigned ?? this.seatsAssigned,
      seatsConfirmed: seatsConfirmed is int?
          ? seatsConfirmed
          : this.seatsConfirmed,
      tableLabel: tableLabel is String? ? tableLabel : this.tableLabel,
      personalMessage: personalMessage is String?
          ? personalMessage
          : this.personalMessage,
      openedAt: openedAt is DateTime? ? openedAt : this.openedAt,
      lastOpenedAt: lastOpenedAt is DateTime?
          ? lastOpenedAt
          : this.lastOpenedAt,
      openCount: openCount ?? this.openCount,
      respondedAt: respondedAt is DateTime? ? respondedAt : this.respondedAt,
      rsvp: rsvp ?? this.rsvp,
      optOut: optOut ?? this.optOut,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class GuestUpdateTable extends _is.UpdateTable<GuestTable> {
  GuestUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<int, int> seatsAssigned(int value) => _is.ColumnValue(
    table.seatsAssigned,
    value,
  );

  _is.ColumnValue<int, int> seatsConfirmed(int? value) => _is.ColumnValue(
    table.seatsConfirmed,
    value,
  );

  _is.ColumnValue<String, String> tableLabel(String? value) => _is.ColumnValue(
    table.tableLabel,
    value,
  );

  _is.ColumnValue<String, String> personalMessage(String? value) =>
      _is.ColumnValue(
        table.personalMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> openedAt(DateTime? value) =>
      _is.ColumnValue(
        table.openedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastOpenedAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastOpenedAt,
        value,
      );

  _is.ColumnValue<int, int> openCount(int value) => _is.ColumnValue(
    table.openCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> respondedAt(DateTime? value) =>
      _is.ColumnValue(
        table.respondedAt,
        value,
      );

  _is.ColumnValue<_iph55yuw.EstadoRsvp, _iph55yuw.EstadoRsvp> rsvp(
    _iph55yuw.EstadoRsvp value,
  ) => _is.ColumnValue(
    table.rsvp,
    value,
  );

  _is.ColumnValue<bool, bool> optOut(bool value) => _is.ColumnValue(
    table.optOut,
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

class GuestTable extends _is.Table<_is.UuidValue?> {
  GuestTable({super.tableRelation}) : super(tableName: 'guest') {
    updateTable = GuestUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    seatsAssigned = _is.ColumnInt(
      'seatsAssigned',
      this,
      hasDefault: true,
    );
    seatsConfirmed = _is.ColumnInt(
      'seatsConfirmed',
      this,
    );
    tableLabel = _is.ColumnString(
      'tableLabel',
      this,
    );
    personalMessage = _is.ColumnString(
      'personalMessage',
      this,
    );
    openedAt = _is.ColumnDateTime(
      'openedAt',
      this,
    );
    lastOpenedAt = _is.ColumnDateTime(
      'lastOpenedAt',
      this,
    );
    openCount = _is.ColumnInt(
      'openCount',
      this,
      hasDefault: true,
    );
    respondedAt = _is.ColumnDateTime(
      'respondedAt',
      this,
    );
    rsvp = _is.ColumnEnum(
      'rsvp',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    optOut = _is.ColumnBool(
      'optOut',
      this,
      hasDefault: true,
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

  late final GuestUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnString name;

  /// E.164 (+52...).
  late final _is.ColumnString phone;

  late final _is.ColumnInt seatsAssigned;

  late final _is.ColumnInt seatsConfirmed;

  late final _is.ColumnString tableLabel;

  /// Texto personal que sale en su invitación ("Tía Rosa, te esperamos…").
  late final _is.ColumnString personalMessage;

  /// Seguimiento de la invitación web: cuándo la abrió por primera y última
  /// vez, cuántas veces, y cuándo respondió.
  late final _is.ColumnDateTime openedAt;

  late final _is.ColumnDateTime lastOpenedAt;

  late final _is.ColumnInt openCount;

  late final _is.ColumnDateTime respondedAt;

  late final _is.ColumnEnum<_iph55yuw.EstadoRsvp> rsvp;

  /// Pidió no recibir mensajes (BAJA).
  late final _is.ColumnBool optOut;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Guest.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _inam5zsn.EventTable get event {
    if (_event != null) return _event!;
    _event = _is.createRelationTable(
      relationFieldName: 'event',
      field: Guest.t.eventId,
      foreignField: _inam5zsn.Event.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _inam5zsn.EventTable(tableRelation: foreignTableRelation),
    );
    return _event!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    eventId,
    name,
    phone,
    seatsAssigned,
    seatsConfirmed,
    tableLabel,
    personalMessage,
    openedAt,
    lastOpenedAt,
    openCount,
    respondedAt,
    rsvp,
    optOut,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'event') {
      return event;
    }
    return null;
  }
}

class GuestInclude extends _is.IncludeObject {
  GuestInclude._({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    _tenant = tenant;
    _event = event;
  }

  _ieya62zs.TenantInclude? _tenant;

  _inam5zsn.EventInclude? _event;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'event': _event,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Guest.t;
}

class GuestIncludeList extends _is.IncludeList {
  GuestIncludeList._({
    _is.WhereExpressionBuilder<GuestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Guest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Guest.t;
}

class GuestRepository {
  const GuestRepository._();

  final attachRow = const GuestAttachRowRepository._();

  /// Returns a list of [Guest]s matching the given query parameters.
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
  Future<List<Guest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    _is.Transaction? transaction,
    GuestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Guest>(
      where: where?.call(Guest.t),
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Guest] matching the given query parameters.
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
  Future<Guest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestTable>? where,
    int? offset,
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    _is.Transaction? transaction,
    GuestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Guest>(
      where: where?.call(Guest.t),
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Guest] by its [id] or null if no such row exists.
  Future<Guest?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    GuestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Guest>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Guest]s in the list and returns the inserted rows.
  ///
  /// The returned [Guest]s will have their `id` fields set.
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
  Future<List<Guest>> insert(
    _is.DatabaseSession session,
    List<Guest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Guest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Guest] and returns the inserted row.
  ///
  /// The returned [Guest] will have its `id` field set.
  Future<Guest> insertRow(
    _is.DatabaseSession session,
    Guest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Guest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Guest]s in the list and returns the resulting rows.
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
  /// The returned [Guest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Guest>> upsert(
    _is.DatabaseSession session,
    List<Guest> rows, {
    required _is.ColumnSelections<GuestTable> conflictColumns,
    _is.ColumnSelections<GuestTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Guest>(
      rows,
      conflictColumns: conflictColumns(Guest.t),
      updateColumns: updateColumns?.call(Guest.t),
      updateWhere: updateWhere?.call(Guest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Guest] and returns the resulting row.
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
  /// The returned [Guest] will have its `id` field set.
  Future<Guest?> upsertRow(
    _is.DatabaseSession session,
    Guest row, {
    required _is.ColumnSelections<GuestTable> conflictColumns,
    _is.ColumnSelections<GuestTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Guest>(
      row,
      conflictColumns: conflictColumns(Guest.t),
      updateColumns: updateColumns?.call(Guest.t),
      updateWhere: updateWhere?.call(Guest.t),
      transaction: transaction,
    );
  }

  /// Updates all [Guest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Guest>> update(
    _is.DatabaseSession session,
    List<Guest> rows, {
    _is.ColumnSelections<GuestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Guest>(
      rows,
      columns: columns?.call(Guest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Guest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Guest> updateRow(
    _is.DatabaseSession session,
    Guest row, {
    _is.ColumnSelections<GuestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Guest>(
      row,
      columns: columns?.call(Guest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Guest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Guest?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<GuestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Guest>(
      id,
      columnValues: columnValues(Guest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Guest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Guest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GuestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Guest>(
      columnValues: columnValues(Guest.t.updateTable),
      where: where(Guest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Guest]s in the list and returns the deleted rows.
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
  Future<List<Guest>> delete(
    _is.DatabaseSession session,
    List<Guest> rows, {
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Guest>(
      rows,
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Guest].
  Future<Guest> deleteRow(
    _is.DatabaseSession session,
    Guest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Guest>(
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
  Future<List<Guest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestTable> where,
    _is.OrderByBuilder<GuestTable>? orderBy,
    _is.OrderByListBuilder<GuestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Guest>(
      where: where(Guest.t),
      orderBy: orderBy?.call(Guest.t),
      orderByList: orderByList?.call(Guest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Guest>(
      where: where?.call(Guest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Guest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Guest>(
      where: where(Guest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class GuestAttachRowRepository {
  const GuestAttachRowRepository._();

  /// Creates a relation between the given [Guest] and [Tenant]
  /// by setting the [Guest]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Guest guest,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (guest.id == null) {
      throw ArgumentError.notNull('guest.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $guest = guest.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Guest>(
      $guest,
      columns: [Guest.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Guest] and [Event]
  /// by setting the [Guest]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    Guest guest,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (guest.id == null) {
      throw ArgumentError.notNull('guest.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $guest = guest.copyWith(eventId: event.id);
    await session.db.updateRow<Guest>(
      $guest,
      columns: [Guest.t.eventId],
      transaction: transaction,
    );
  }
}
