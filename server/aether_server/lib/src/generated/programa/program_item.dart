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

/// Un momento del programa del dia de un evento (C7).
abstract class ProgramItem
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ProgramItem._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.minuteOfDay,
    required this.title,
    this.notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ProgramItem({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required int minuteOfDay,
    required String title,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProgramItemImpl;

  factory ProgramItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProgramItem(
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
      minuteOfDay: jsonSerialization['minuteOfDay'] as int,
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ProgramItemTable();

  static const db = ProgramItemRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  /// Minutos desde la medianoche (0 a 1439).
  int minuteOfDay;

  String title;

  String? notes;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ProgramItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProgramItem copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    int? minuteOfDay,
    String? title,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProgramItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'minuteOfDay': minuteOfDay,
      'title': title,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProgramItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'minuteOfDay': minuteOfDay,
      'title': title,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProgramItemInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return ProgramItemInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static ProgramItemIncludeList includeList({
    _is.WhereExpressionBuilder<ProgramItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    ProgramItemInclude? include,
  }) {
    return ProgramItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProgramItemImpl extends ProgramItem {
  _ProgramItemImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required int minuteOfDay,
    required String title,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         minuteOfDay: minuteOfDay,
         title: title,
         notes: notes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProgramItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProgramItem copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    int? minuteOfDay,
    String? title,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProgramItem(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      minuteOfDay: minuteOfDay ?? this.minuteOfDay,
      title: title ?? this.title,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProgramItemUpdateTable extends _is.UpdateTable<ProgramItemTable> {
  ProgramItemUpdateTable(super.table);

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

  _is.ColumnValue<int, int> minuteOfDay(int value) => _is.ColumnValue(
    table.minuteOfDay,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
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

class ProgramItemTable extends _is.Table<_is.UuidValue?> {
  ProgramItemTable({super.tableRelation}) : super(tableName: 'program_item') {
    updateTable = ProgramItemUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    minuteOfDay = _is.ColumnInt(
      'minuteOfDay',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    notes = _is.ColumnString(
      'notes',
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

  late final ProgramItemUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  /// Minutos desde la medianoche (0 a 1439).
  late final _is.ColumnInt minuteOfDay;

  late final _is.ColumnString title;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: ProgramItem.t.tenantId,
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
      field: ProgramItem.t.eventId,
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
    minuteOfDay,
    title,
    notes,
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

class ProgramItemInclude extends _is.IncludeObject {
  ProgramItemInclude._({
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
  _is.Table<_is.UuidValue?> get table => ProgramItem.t;
}

class ProgramItemIncludeList extends _is.IncludeList {
  ProgramItemIncludeList._({
    _is.WhereExpressionBuilder<ProgramItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProgramItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ProgramItem.t;
}

class ProgramItemRepository {
  const ProgramItemRepository._();

  final attachRow = const ProgramItemAttachRowRepository._();

  /// Returns a list of [ProgramItem]s matching the given query parameters.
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
  Future<List<ProgramItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProgramItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    _is.Transaction? transaction,
    ProgramItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProgramItem>(
      where: where?.call(ProgramItem.t),
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProgramItem] matching the given query parameters.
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
  Future<ProgramItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProgramItemTable>? where,
    int? offset,
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    _is.Transaction? transaction,
    ProgramItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProgramItem>(
      where: where?.call(ProgramItem.t),
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProgramItem] by its [id] or null if no such row exists.
  Future<ProgramItem?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ProgramItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProgramItem>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProgramItem]s in the list and returns the inserted rows.
  ///
  /// The returned [ProgramItem]s will have their `id` fields set.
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
  Future<List<ProgramItem>> insert(
    _is.DatabaseSession session,
    List<ProgramItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProgramItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProgramItem] and returns the inserted row.
  ///
  /// The returned [ProgramItem] will have its `id` field set.
  Future<ProgramItem> insertRow(
    _is.DatabaseSession session,
    ProgramItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProgramItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProgramItem]s in the list and returns the resulting rows.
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
  /// The returned [ProgramItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProgramItem>> upsert(
    _is.DatabaseSession session,
    List<ProgramItem> rows, {
    required _is.ColumnSelections<ProgramItemTable> conflictColumns,
    _is.ColumnSelections<ProgramItemTable>? updateColumns,
    _is.WhereExpressionBuilder<ProgramItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProgramItem>(
      rows,
      conflictColumns: conflictColumns(ProgramItem.t),
      updateColumns: updateColumns?.call(ProgramItem.t),
      updateWhere: updateWhere?.call(ProgramItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProgramItem] and returns the resulting row.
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
  /// The returned [ProgramItem] will have its `id` field set.
  Future<ProgramItem?> upsertRow(
    _is.DatabaseSession session,
    ProgramItem row, {
    required _is.ColumnSelections<ProgramItemTable> conflictColumns,
    _is.ColumnSelections<ProgramItemTable>? updateColumns,
    _is.WhereExpressionBuilder<ProgramItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProgramItem>(
      row,
      conflictColumns: conflictColumns(ProgramItem.t),
      updateColumns: updateColumns?.call(ProgramItem.t),
      updateWhere: updateWhere?.call(ProgramItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProgramItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProgramItem>> update(
    _is.DatabaseSession session,
    List<ProgramItem> rows, {
    _is.ColumnSelections<ProgramItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProgramItem>(
      rows,
      columns: columns?.call(ProgramItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProgramItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProgramItem> updateRow(
    _is.DatabaseSession session,
    ProgramItem row, {
    _is.ColumnSelections<ProgramItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProgramItem>(
      row,
      columns: columns?.call(ProgramItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProgramItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProgramItem?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ProgramItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProgramItem>(
      id,
      columnValues: columnValues(ProgramItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProgramItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProgramItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProgramItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProgramItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProgramItem>(
      columnValues: columnValues(ProgramItem.t.updateTable),
      where: where(ProgramItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProgramItem]s in the list and returns the deleted rows.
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
  Future<List<ProgramItem>> delete(
    _is.DatabaseSession session,
    List<ProgramItem> rows, {
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProgramItem>(
      rows,
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProgramItem].
  Future<ProgramItem> deleteRow(
    _is.DatabaseSession session,
    ProgramItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProgramItem>(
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
  Future<List<ProgramItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProgramItemTable> where,
    _is.OrderByBuilder<ProgramItemTable>? orderBy,
    _is.OrderByListBuilder<ProgramItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProgramItem>(
      where: where(ProgramItem.t),
      orderBy: orderBy?.call(ProgramItem.t),
      orderByList: orderByList?.call(ProgramItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProgramItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProgramItem>(
      where: where?.call(ProgramItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProgramItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProgramItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProgramItem>(
      where: where(ProgramItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProgramItemAttachRowRepository {
  const ProgramItemAttachRowRepository._();

  /// Creates a relation between the given [ProgramItem] and [Tenant]
  /// by setting the [ProgramItem]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    ProgramItem programItem,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (programItem.id == null) {
      throw ArgumentError.notNull('programItem.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $programItem = programItem.copyWith(tenantId: tenant.id);
    await session.db.updateRow<ProgramItem>(
      $programItem,
      columns: [ProgramItem.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ProgramItem] and [Event]
  /// by setting the [ProgramItem]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    ProgramItem programItem,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (programItem.id == null) {
      throw ArgumentError.notNull('programItem.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $programItem = programItem.copyWith(eventId: event.id);
    await session.db.updateRow<ProgramItem>(
      $programItem,
      columns: [ProgramItem.t.eventId],
      transaction: transaction,
    );
  }
}
