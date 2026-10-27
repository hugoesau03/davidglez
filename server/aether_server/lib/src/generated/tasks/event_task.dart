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
import '../tenants/tenant.dart' as _ieya62zs;

/// Pendiente del checklist de un evento. Ver CLAUDE.md secciones 7 y 11.
abstract class EventTask
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventTask._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.title,
    this.dueDate,
    bool? done,
    this.doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : done = done ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventTask({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventTaskImpl;

  factory EventTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventTask(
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
      title: jsonSerialization['title'] as String,
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      done: jsonSerialization['done'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['done']),
      doneAt: jsonSerialization['doneAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['doneAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventTaskTable();

  static const db = EventTaskRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  String title;

  /// Fecha límite, sin hora.
  DateTime? dueDate;

  bool done;

  DateTime? doneAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventTask copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventTask',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventTask',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventTaskInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return EventTaskInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static EventTaskIncludeList includeList({
    _is.WhereExpressionBuilder<EventTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    EventTaskInclude? include,
  }) {
    return EventTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventTaskImpl extends EventTask {
  _EventTaskImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         title: title,
         dueDate: dueDate,
         done: done,
         doneAt: doneAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventTask copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    String? title,
    Object? dueDate = _Undefined,
    bool? done,
    Object? doneAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventTask(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      title: title ?? this.title,
      dueDate: dueDate is DateTime? ? dueDate : this.dueDate,
      done: done ?? this.done,
      doneAt: doneAt is DateTime? ? doneAt : this.doneAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventTaskUpdateTable extends _is.UpdateTable<EventTaskTable> {
  EventTaskUpdateTable(super.table);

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

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime? value) =>
      _is.ColumnValue(
        table.dueDate,
        value,
      );

  _is.ColumnValue<bool, bool> done(bool value) => _is.ColumnValue(
    table.done,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> doneAt(DateTime? value) =>
      _is.ColumnValue(
        table.doneAt,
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

class EventTaskTable extends _is.Table<_is.UuidValue?> {
  EventTaskTable({super.tableRelation}) : super(tableName: 'event_task') {
    updateTable = EventTaskUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
      this,
    );
    done = _is.ColumnBool(
      'done',
      this,
      hasDefault: true,
    );
    doneAt = _is.ColumnDateTime(
      'doneAt',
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

  late final EventTaskUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnString title;

  /// Fecha límite, sin hora.
  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnBool done;

  late final _is.ColumnDateTime doneAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventTask.t.tenantId,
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
      field: EventTask.t.eventId,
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
    title,
    dueDate,
    done,
    doneAt,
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

class EventTaskInclude extends _is.IncludeObject {
  EventTaskInclude._({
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
  _is.Table<_is.UuidValue?> get table => EventTask.t;
}

class EventTaskIncludeList extends _is.IncludeList {
  EventTaskIncludeList._({
    _is.WhereExpressionBuilder<EventTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventTask.t;
}

class EventTaskRepository {
  const EventTaskRepository._();

  final attachRow = const EventTaskAttachRowRepository._();

  /// Returns a list of [EventTask]s matching the given query parameters.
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
  Future<List<EventTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    _is.Transaction? transaction,
    EventTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventTask>(
      where: where?.call(EventTask.t),
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventTask] matching the given query parameters.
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
  Future<EventTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    _is.Transaction? transaction,
    EventTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventTask>(
      where: where?.call(EventTask.t),
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventTask] by its [id] or null if no such row exists.
  Future<EventTask?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventTask>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventTask]s in the list and returns the inserted rows.
  ///
  /// The returned [EventTask]s will have their `id` fields set.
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
  Future<List<EventTask>> insert(
    _is.DatabaseSession session,
    List<EventTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventTask] and returns the inserted row.
  ///
  /// The returned [EventTask] will have its `id` field set.
  Future<EventTask> insertRow(
    _is.DatabaseSession session,
    EventTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventTask]s in the list and returns the resulting rows.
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
  /// The returned [EventTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTask>> upsert(
    _is.DatabaseSession session,
    List<EventTask> rows, {
    required _is.ColumnSelections<EventTaskTable> conflictColumns,
    _is.ColumnSelections<EventTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventTask>(
      rows,
      conflictColumns: conflictColumns(EventTask.t),
      updateColumns: updateColumns?.call(EventTask.t),
      updateWhere: updateWhere?.call(EventTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventTask] and returns the resulting row.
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
  /// The returned [EventTask] will have its `id` field set.
  Future<EventTask?> upsertRow(
    _is.DatabaseSession session,
    EventTask row, {
    required _is.ColumnSelections<EventTaskTable> conflictColumns,
    _is.ColumnSelections<EventTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventTask>(
      row,
      conflictColumns: conflictColumns(EventTask.t),
      updateColumns: updateColumns?.call(EventTask.t),
      updateWhere: updateWhere?.call(EventTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTask>> update(
    _is.DatabaseSession session,
    List<EventTask> rows, {
    _is.ColumnSelections<EventTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventTask>(
      rows,
      columns: columns?.call(EventTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventTask> updateRow(
    _is.DatabaseSession session,
    EventTask row, {
    _is.ColumnSelections<EventTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventTask>(
      row,
      columns: columns?.call(EventTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventTask?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventTask>(
      id,
      columnValues: columnValues(EventTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventTask>(
      columnValues: columnValues(EventTask.t.updateTable),
      where: where(EventTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventTask]s in the list and returns the deleted rows.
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
  Future<List<EventTask>> delete(
    _is.DatabaseSession session,
    List<EventTask> rows, {
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventTask>(
      rows,
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventTask].
  Future<EventTask> deleteRow(
    _is.DatabaseSession session,
    EventTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventTask>(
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
  Future<List<EventTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTaskTable> where,
    _is.OrderByBuilder<EventTaskTable>? orderBy,
    _is.OrderByListBuilder<EventTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventTask>(
      where: where(EventTask.t),
      orderBy: orderBy?.call(EventTask.t),
      orderByList: orderByList?.call(EventTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventTask>(
      where: where?.call(EventTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventTask>(
      where: where(EventTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventTaskAttachRowRepository {
  const EventTaskAttachRowRepository._();

  /// Creates a relation between the given [EventTask] and [Tenant]
  /// by setting the [EventTask]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventTask eventTask,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventTask.id == null) {
      throw ArgumentError.notNull('eventTask.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventTask = eventTask.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventTask>(
      $eventTask,
      columns: [EventTask.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventTask] and [Event]
  /// by setting the [EventTask]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventTask eventTask,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventTask.id == null) {
      throw ArgumentError.notNull('eventTask.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventTask = eventTask.copyWith(eventId: event.id);
    await session.db.updateRow<EventTask>(
      $eventTask,
      columns: [EventTask.t.eventId],
      transaction: transaction,
    );
  }
}
