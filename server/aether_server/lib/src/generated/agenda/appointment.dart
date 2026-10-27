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
import '../agenda/confirmacion_cita.dart' as _ikhwtkt8;
import '../agenda/estado_cita.dart' as _is10hc4s;
import '../agenda/tipo_cita.dart' as _ikfpzdi7;
import '../events/event.dart' as _inam5zsn;
import '../tenants/tenant.dart' as _ieya62zs;

/// Cita de la agenda: visitas, degustaciones, pruebas y juntas.
/// Ver CLAUDE.md secciones 9 y 11.
abstract class Appointment
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Appointment._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.eventId,
    this.event,
    this.responsibleUserId,
    required this.type,
    required this.title,
    required this.startsAt,
    int? durationMinutes,
    this.place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    this.reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : durationMinutes = durationMinutes ?? 60,
       status = status ?? _is10hc4s.EstadoCita.pendiente,
       confirmation = confirmation ?? _ikhwtkt8.ConfirmacionCita.sinConfirmar,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Appointment({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? responsibleUserId,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppointmentImpl;

  factory Appointment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Appointment(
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
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      event: jsonSerialization['event'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      responsibleUserId: jsonSerialization['responsibleUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['responsibleUserId'],
            ),
      type: _ikfpzdi7.TipoCita.fromJson((jsonSerialization['type'] as String)),
      title: jsonSerialization['title'] as String,
      startsAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int?,
      place: jsonSerialization['place'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _is10hc4s.EstadoCita.fromJson(
              (jsonSerialization['status'] as String),
            ),
      confirmation: jsonSerialization['confirmation'] == null
          ? null
          : _ikhwtkt8.ConfirmacionCita.fromJson(
              (jsonSerialization['confirmation'] as String),
            ),
      reminderSentAt: jsonSerialization['reminderSentAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['reminderSentAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AppointmentTable();

  static const db = AppointmentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  /// Evento al que pertenece; opcional (p. ej. una visita sin evento aún).
  _is.UuidValue? eventId;

  _inam5zsn.Event? event;

  /// Quién atiende la cita; sirve para evitar choques de horario.
  _is.UuidValue? responsibleUserId;

  _ikfpzdi7.TipoCita type;

  String title;

  /// Inicio en UTC.
  DateTime startsAt;

  int durationMinutes;

  String? place;

  _is10hc4s.EstadoCita status;

  /// Seguimiento del WhatsApp de confirmacion y recordatorio.
  _ikhwtkt8.ConfirmacionCita confirmation;

  DateTime? reminderSentAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Appointment copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? responsibleUserId,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (responsibleUserId != null)
        'responsibleUserId': responsibleUserId?.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      'durationMinutes': durationMinutes,
      if (place != null) 'place': place,
      'status': status.toJson(),
      'confirmation': confirmation.toJson(),
      if (reminderSentAt != null) 'reminderSentAt': reminderSentAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Appointment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (responsibleUserId != null)
        'responsibleUserId': responsibleUserId?.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      'durationMinutes': durationMinutes,
      if (place != null) 'place': place,
      'status': status.toJson(),
      'confirmation': confirmation.toJson(),
      if (reminderSentAt != null) 'reminderSentAt': reminderSentAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AppointmentInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return AppointmentInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static AppointmentIncludeList includeList({
    _is.WhereExpressionBuilder<AppointmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    AppointmentInclude? include,
  }) {
    return AppointmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppointmentImpl extends Appointment {
  _AppointmentImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? responsibleUserId,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    int? durationMinutes,
    String? place,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    DateTime? reminderSentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         responsibleUserId: responsibleUserId,
         type: type,
         title: title,
         startsAt: startsAt,
         durationMinutes: durationMinutes,
         place: place,
         status: status,
         confirmation: confirmation,
         reminderSentAt: reminderSentAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Appointment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Appointment copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? eventId = _Undefined,
    Object? event = _Undefined,
    Object? responsibleUserId = _Undefined,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    int? durationMinutes,
    Object? place = _Undefined,
    _is10hc4s.EstadoCita? status,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    Object? reminderSentAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Appointment(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId is _is.UuidValue? ? eventId : this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      responsibleUserId: responsibleUserId is _is.UuidValue?
          ? responsibleUserId
          : this.responsibleUserId,
      type: type ?? this.type,
      title: title ?? this.title,
      startsAt: startsAt ?? this.startsAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      confirmation: confirmation ?? this.confirmation,
      reminderSentAt: reminderSentAt is DateTime?
          ? reminderSentAt
          : this.reminderSentAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AppointmentUpdateTable extends _is.UpdateTable<AppointmentTable> {
  AppointmentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> responsibleUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.responsibleUserId,
    value,
  );

  _is.ColumnValue<_ikfpzdi7.TipoCita, _ikfpzdi7.TipoCita> type(
    _ikfpzdi7.TipoCita value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startsAt(DateTime value) =>
      _is.ColumnValue(
        table.startsAt,
        value,
      );

  _is.ColumnValue<int, int> durationMinutes(int value) => _is.ColumnValue(
    table.durationMinutes,
    value,
  );

  _is.ColumnValue<String, String> place(String? value) => _is.ColumnValue(
    table.place,
    value,
  );

  _is.ColumnValue<_is10hc4s.EstadoCita, _is10hc4s.EstadoCita> status(
    _is10hc4s.EstadoCita value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_ikhwtkt8.ConfirmacionCita, _ikhwtkt8.ConfirmacionCita>
  confirmation(_ikhwtkt8.ConfirmacionCita value) => _is.ColumnValue(
    table.confirmation,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> reminderSentAt(DateTime? value) =>
      _is.ColumnValue(
        table.reminderSentAt,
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

class AppointmentTable extends _is.Table<_is.UuidValue?> {
  AppointmentTable({super.tableRelation}) : super(tableName: 'appointment') {
    updateTable = AppointmentUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    responsibleUserId = _is.ColumnUuid(
      'responsibleUserId',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    startsAt = _is.ColumnDateTime(
      'startsAt',
      this,
    );
    durationMinutes = _is.ColumnInt(
      'durationMinutes',
      this,
      hasDefault: true,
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
    confirmation = _is.ColumnEnum(
      'confirmation',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    reminderSentAt = _is.ColumnDateTime(
      'reminderSentAt',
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

  late final AppointmentUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  /// Evento al que pertenece; opcional (p. ej. una visita sin evento aún).
  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  /// Quién atiende la cita; sirve para evitar choques de horario.
  late final _is.ColumnUuid responsibleUserId;

  late final _is.ColumnEnum<_ikfpzdi7.TipoCita> type;

  late final _is.ColumnString title;

  /// Inicio en UTC.
  late final _is.ColumnDateTime startsAt;

  late final _is.ColumnInt durationMinutes;

  late final _is.ColumnString place;

  late final _is.ColumnEnum<_is10hc4s.EstadoCita> status;

  /// Seguimiento del WhatsApp de confirmacion y recordatorio.
  late final _is.ColumnEnum<_ikhwtkt8.ConfirmacionCita> confirmation;

  late final _is.ColumnDateTime reminderSentAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Appointment.t.tenantId,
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
      field: Appointment.t.eventId,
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
    responsibleUserId,
    type,
    title,
    startsAt,
    durationMinutes,
    place,
    status,
    confirmation,
    reminderSentAt,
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

class AppointmentInclude extends _is.IncludeObject {
  AppointmentInclude._({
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
  _is.Table<_is.UuidValue?> get table => Appointment.t;
}

class AppointmentIncludeList extends _is.IncludeList {
  AppointmentIncludeList._({
    _is.WhereExpressionBuilder<AppointmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Appointment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Appointment.t;
}

class AppointmentRepository {
  const AppointmentRepository._();

  final attachRow = const AppointmentAttachRowRepository._();

  final detachRow = const AppointmentDetachRowRepository._();

  /// Returns a list of [Appointment]s matching the given query parameters.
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
  Future<List<Appointment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    _is.Transaction? transaction,
    AppointmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Appointment>(
      where: where?.call(Appointment.t),
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Appointment] matching the given query parameters.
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
  Future<Appointment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentTable>? where,
    int? offset,
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    _is.Transaction? transaction,
    AppointmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Appointment>(
      where: where?.call(Appointment.t),
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Appointment] by its [id] or null if no such row exists.
  Future<Appointment?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AppointmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Appointment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Appointment]s in the list and returns the inserted rows.
  ///
  /// The returned [Appointment]s will have their `id` fields set.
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
  Future<List<Appointment>> insert(
    _is.DatabaseSession session,
    List<Appointment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Appointment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Appointment] and returns the inserted row.
  ///
  /// The returned [Appointment] will have its `id` field set.
  Future<Appointment> insertRow(
    _is.DatabaseSession session,
    Appointment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Appointment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Appointment]s in the list and returns the resulting rows.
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
  /// The returned [Appointment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Appointment>> upsert(
    _is.DatabaseSession session,
    List<Appointment> rows, {
    required _is.ColumnSelections<AppointmentTable> conflictColumns,
    _is.ColumnSelections<AppointmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AppointmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Appointment>(
      rows,
      conflictColumns: conflictColumns(Appointment.t),
      updateColumns: updateColumns?.call(Appointment.t),
      updateWhere: updateWhere?.call(Appointment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Appointment] and returns the resulting row.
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
  /// The returned [Appointment] will have its `id` field set.
  Future<Appointment?> upsertRow(
    _is.DatabaseSession session,
    Appointment row, {
    required _is.ColumnSelections<AppointmentTable> conflictColumns,
    _is.ColumnSelections<AppointmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AppointmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Appointment>(
      row,
      conflictColumns: conflictColumns(Appointment.t),
      updateColumns: updateColumns?.call(Appointment.t),
      updateWhere: updateWhere?.call(Appointment.t),
      transaction: transaction,
    );
  }

  /// Updates all [Appointment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Appointment>> update(
    _is.DatabaseSession session,
    List<Appointment> rows, {
    _is.ColumnSelections<AppointmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Appointment>(
      rows,
      columns: columns?.call(Appointment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Appointment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Appointment> updateRow(
    _is.DatabaseSession session,
    Appointment row, {
    _is.ColumnSelections<AppointmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Appointment>(
      row,
      columns: columns?.call(Appointment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Appointment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Appointment?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AppointmentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Appointment>(
      id,
      columnValues: columnValues(Appointment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Appointment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Appointment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AppointmentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AppointmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Appointment>(
      columnValues: columnValues(Appointment.t.updateTable),
      where: where(Appointment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Appointment]s in the list and returns the deleted rows.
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
  Future<List<Appointment>> delete(
    _is.DatabaseSession session,
    List<Appointment> rows, {
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Appointment>(
      rows,
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Appointment].
  Future<Appointment> deleteRow(
    _is.DatabaseSession session,
    Appointment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Appointment>(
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
  Future<List<Appointment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppointmentTable> where,
    _is.OrderByBuilder<AppointmentTable>? orderBy,
    _is.OrderByListBuilder<AppointmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Appointment>(
      where: where(Appointment.t),
      orderBy: orderBy?.call(Appointment.t),
      orderByList: orderByList?.call(Appointment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Appointment>(
      where: where?.call(Appointment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Appointment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppointmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Appointment>(
      where: where(Appointment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AppointmentAttachRowRepository {
  const AppointmentAttachRowRepository._();

  /// Creates a relation between the given [Appointment] and [Tenant]
  /// by setting the [Appointment]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Appointment appointment,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (appointment.id == null) {
      throw ArgumentError.notNull('appointment.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $appointment = appointment.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Appointment>(
      $appointment,
      columns: [Appointment.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Appointment] and [Event]
  /// by setting the [Appointment]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    Appointment appointment,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (appointment.id == null) {
      throw ArgumentError.notNull('appointment.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $appointment = appointment.copyWith(eventId: event.id);
    await session.db.updateRow<Appointment>(
      $appointment,
      columns: [Appointment.t.eventId],
      transaction: transaction,
    );
  }
}

class AppointmentDetachRowRepository {
  const AppointmentDetachRowRepository._();

  /// Detaches the relation between this [Appointment] and the [Event] set in `event`
  /// by setting the [Appointment]'s foreign key `eventId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> event(
    _is.DatabaseSession session,
    Appointment appointment, {
    _is.Transaction? transaction,
  }) async {
    if (appointment.id == null) {
      throw ArgumentError.notNull('appointment.id');
    }

    var $appointment = appointment.copyWith(eventId: null);
    await session.db.updateRow<Appointment>(
      $appointment,
      columns: [Appointment.t.eventId],
      transaction: transaction,
    );
  }
}
