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
import '../modulos/modulo_portal.dart' as _i696chcw;
import '../tenants/tenant.dart' as _ieya62zs;

/// Un modulo del portal en un evento. Sin fila, el modulo esta activo.
abstract class EventModule
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventModule._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.module,
    bool? active,
    this.closesAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventModule({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required _i696chcw.ModuloPortal module,
    bool? active,
    DateTime? closesAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventModuleImpl;

  factory EventModule.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventModule(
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
      module: _i696chcw.ModuloPortal.fromJson(
        (jsonSerialization['module'] as String),
      ),
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      closesAt: jsonSerialization['closesAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closesAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventModuleTable();

  static const db = EventModuleRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  _i696chcw.ModuloPortal module;

  bool active;

  /// Despues de esta fecha el cliente lo ve en solo lectura.
  DateTime? closesAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventModule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventModule copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    _i696chcw.ModuloPortal? module,
    bool? active,
    DateTime? closesAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventModule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'module': module.toJson(),
      'active': active,
      if (closesAt != null) 'closesAt': closesAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventModule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'module': module.toJson(),
      'active': active,
      if (closesAt != null) 'closesAt': closesAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventModuleInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return EventModuleInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static EventModuleIncludeList includeList({
    _is.WhereExpressionBuilder<EventModuleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    EventModuleInclude? include,
  }) {
    return EventModuleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventModuleImpl extends EventModule {
  _EventModuleImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required _i696chcw.ModuloPortal module,
    bool? active,
    DateTime? closesAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         module: module,
         active: active,
         closesAt: closesAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventModule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventModule copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    _i696chcw.ModuloPortal? module,
    bool? active,
    Object? closesAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventModule(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      module: module ?? this.module,
      active: active ?? this.active,
      closesAt: closesAt is DateTime? ? closesAt : this.closesAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventModuleUpdateTable extends _is.UpdateTable<EventModuleTable> {
  EventModuleUpdateTable(super.table);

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

  _is.ColumnValue<_i696chcw.ModuloPortal, _i696chcw.ModuloPortal> module(
    _i696chcw.ModuloPortal value,
  ) => _is.ColumnValue(
    table.module,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> closesAt(DateTime? value) =>
      _is.ColumnValue(
        table.closesAt,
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

class EventModuleTable extends _is.Table<_is.UuidValue?> {
  EventModuleTable({super.tableRelation}) : super(tableName: 'event_module') {
    updateTable = EventModuleUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    module = _is.ColumnEnum(
      'module',
      this,
      _is.EnumSerialization.byName,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    closesAt = _is.ColumnDateTime(
      'closesAt',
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

  late final EventModuleUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnEnum<_i696chcw.ModuloPortal> module;

  late final _is.ColumnBool active;

  /// Despues de esta fecha el cliente lo ve en solo lectura.
  late final _is.ColumnDateTime closesAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventModule.t.tenantId,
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
      field: EventModule.t.eventId,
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
    module,
    active,
    closesAt,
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

class EventModuleInclude extends _is.IncludeObject {
  EventModuleInclude._({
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
  _is.Table<_is.UuidValue?> get table => EventModule.t;
}

class EventModuleIncludeList extends _is.IncludeList {
  EventModuleIncludeList._({
    _is.WhereExpressionBuilder<EventModuleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventModule.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventModule.t;
}

class EventModuleRepository {
  const EventModuleRepository._();

  final attachRow = const EventModuleAttachRowRepository._();

  /// Returns a list of [EventModule]s matching the given query parameters.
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
  Future<List<EventModule>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventModuleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    _is.Transaction? transaction,
    EventModuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventModule>(
      where: where?.call(EventModule.t),
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventModule] matching the given query parameters.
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
  Future<EventModule?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventModuleTable>? where,
    int? offset,
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    _is.Transaction? transaction,
    EventModuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventModule>(
      where: where?.call(EventModule.t),
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventModule] by its [id] or null if no such row exists.
  Future<EventModule?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventModuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventModule>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventModule]s in the list and returns the inserted rows.
  ///
  /// The returned [EventModule]s will have their `id` fields set.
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
  Future<List<EventModule>> insert(
    _is.DatabaseSession session,
    List<EventModule> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventModule>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventModule] and returns the inserted row.
  ///
  /// The returned [EventModule] will have its `id` field set.
  Future<EventModule> insertRow(
    _is.DatabaseSession session,
    EventModule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventModule>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventModule]s in the list and returns the resulting rows.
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
  /// The returned [EventModule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventModule>> upsert(
    _is.DatabaseSession session,
    List<EventModule> rows, {
    required _is.ColumnSelections<EventModuleTable> conflictColumns,
    _is.ColumnSelections<EventModuleTable>? updateColumns,
    _is.WhereExpressionBuilder<EventModuleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventModule>(
      rows,
      conflictColumns: conflictColumns(EventModule.t),
      updateColumns: updateColumns?.call(EventModule.t),
      updateWhere: updateWhere?.call(EventModule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventModule] and returns the resulting row.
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
  /// The returned [EventModule] will have its `id` field set.
  Future<EventModule?> upsertRow(
    _is.DatabaseSession session,
    EventModule row, {
    required _is.ColumnSelections<EventModuleTable> conflictColumns,
    _is.ColumnSelections<EventModuleTable>? updateColumns,
    _is.WhereExpressionBuilder<EventModuleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventModule>(
      row,
      conflictColumns: conflictColumns(EventModule.t),
      updateColumns: updateColumns?.call(EventModule.t),
      updateWhere: updateWhere?.call(EventModule.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventModule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventModule>> update(
    _is.DatabaseSession session,
    List<EventModule> rows, {
    _is.ColumnSelections<EventModuleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventModule>(
      rows,
      columns: columns?.call(EventModule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventModule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventModule> updateRow(
    _is.DatabaseSession session,
    EventModule row, {
    _is.ColumnSelections<EventModuleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventModule>(
      row,
      columns: columns?.call(EventModule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventModule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventModule?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventModuleUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventModule>(
      id,
      columnValues: columnValues(EventModule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventModule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventModule>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventModuleUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventModuleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventModule>(
      columnValues: columnValues(EventModule.t.updateTable),
      where: where(EventModule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventModule]s in the list and returns the deleted rows.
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
  Future<List<EventModule>> delete(
    _is.DatabaseSession session,
    List<EventModule> rows, {
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventModule>(
      rows,
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventModule].
  Future<EventModule> deleteRow(
    _is.DatabaseSession session,
    EventModule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventModule>(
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
  Future<List<EventModule>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventModuleTable> where,
    _is.OrderByBuilder<EventModuleTable>? orderBy,
    _is.OrderByListBuilder<EventModuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventModule>(
      where: where(EventModule.t),
      orderBy: orderBy?.call(EventModule.t),
      orderByList: orderByList?.call(EventModule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventModuleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventModule>(
      where: where?.call(EventModule.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventModule] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventModuleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventModule>(
      where: where(EventModule.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventModuleAttachRowRepository {
  const EventModuleAttachRowRepository._();

  /// Creates a relation between the given [EventModule] and [Tenant]
  /// by setting the [EventModule]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventModule eventModule,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventModule.id == null) {
      throw ArgumentError.notNull('eventModule.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventModule = eventModule.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventModule>(
      $eventModule,
      columns: [EventModule.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventModule] and [Event]
  /// by setting the [EventModule]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventModule eventModule,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventModule.id == null) {
      throw ArgumentError.notNull('eventModule.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventModule = eventModule.copyWith(eventId: event.id);
    await session.db.updateRow<EventModule>(
      $eventModule,
      columns: [EventModule.t.eventId],
      transaction: transaction,
    );
  }
}
