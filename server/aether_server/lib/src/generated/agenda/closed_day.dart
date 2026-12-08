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
import '../tenants/tenant.dart' as _ieya62zs;

/// Día que el planeador cerró a mano desde la agenda. Solo estos días salen
/// ocupados en el calendario público; los eventos ya no cierran fechas solos.
abstract class ClosedDay
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ClosedDay._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.date,
    this.note,
    this.closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ClosedDay({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required DateTime date,
    String? note,
    _is.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ClosedDayImpl;

  factory ClosedDay.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClosedDay(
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
      date: _is.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      note: jsonSerialization['note'] as String?,
      closedByUserId: jsonSerialization['closedByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['closedByUserId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ClosedDayTable();

  static const db = ClosedDayRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  /// Medianoche UTC del día cerrado, como las fechas de evento.
  DateTime date;

  /// Motivo interno; nunca se muestra en la página pública.
  String? note;

  _is.UuidValue? closedByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ClosedDay]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ClosedDay copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    DateTime? date,
    String? note,
    _is.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClosedDay',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (closedByUserId != null) 'closedByUserId': closedByUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClosedDay',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (closedByUserId != null) 'closedByUserId': closedByUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ClosedDayInclude include({_ieya62zs.TenantInclude? tenant}) {
    return ClosedDayInclude._(tenant: tenant);
  }

  static ClosedDayIncludeList includeList({
    _is.WhereExpressionBuilder<ClosedDayTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    ClosedDayInclude? include,
  }) {
    return ClosedDayIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClosedDayImpl extends ClosedDay {
  _ClosedDayImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required DateTime date,
    String? note,
    _is.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         date: date,
         note: note,
         closedByUserId: closedByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ClosedDay]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ClosedDay copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    DateTime? date,
    Object? note = _Undefined,
    Object? closedByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClosedDay(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      date: date ?? this.date,
      note: note is String? ? note : this.note,
      closedByUserId: closedByUserId is _is.UuidValue?
          ? closedByUserId
          : this.closedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ClosedDayUpdateTable extends _is.UpdateTable<ClosedDayTable> {
  ClosedDayUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> date(DateTime value) => _is.ColumnValue(
    table.date,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> closedByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.closedByUserId,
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

class ClosedDayTable extends _is.Table<_is.UuidValue?> {
  ClosedDayTable({super.tableRelation}) : super(tableName: 'closed_day') {
    updateTable = ClosedDayUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    date = _is.ColumnDateTime(
      'date',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    closedByUserId = _is.ColumnUuid(
      'closedByUserId',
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

  late final ClosedDayUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  /// Medianoche UTC del día cerrado, como las fechas de evento.
  late final _is.ColumnDateTime date;

  /// Motivo interno; nunca se muestra en la página pública.
  late final _is.ColumnString note;

  late final _is.ColumnUuid closedByUserId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: ClosedDay.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    date,
    note,
    closedByUserId,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    return null;
  }
}

class ClosedDayInclude extends _is.IncludeObject {
  ClosedDayInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => ClosedDay.t;
}

class ClosedDayIncludeList extends _is.IncludeList {
  ClosedDayIncludeList._({
    _is.WhereExpressionBuilder<ClosedDayTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ClosedDay.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ClosedDay.t;
}

class ClosedDayRepository {
  const ClosedDayRepository._();

  final attachRow = const ClosedDayAttachRowRepository._();

  /// Returns a list of [ClosedDay]s matching the given query parameters.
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
  Future<List<ClosedDay>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClosedDayTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    _is.Transaction? transaction,
    ClosedDayInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ClosedDay>(
      where: where?.call(ClosedDay.t),
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ClosedDay] matching the given query parameters.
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
  Future<ClosedDay?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClosedDayTable>? where,
    int? offset,
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    _is.Transaction? transaction,
    ClosedDayInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ClosedDay>(
      where: where?.call(ClosedDay.t),
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ClosedDay] by its [id] or null if no such row exists.
  Future<ClosedDay?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ClosedDayInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ClosedDay>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ClosedDay]s in the list and returns the inserted rows.
  ///
  /// The returned [ClosedDay]s will have their `id` fields set.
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
  Future<List<ClosedDay>> insert(
    _is.DatabaseSession session,
    List<ClosedDay> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ClosedDay>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ClosedDay] and returns the inserted row.
  ///
  /// The returned [ClosedDay] will have its `id` field set.
  Future<ClosedDay> insertRow(
    _is.DatabaseSession session,
    ClosedDay row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ClosedDay>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ClosedDay]s in the list and returns the resulting rows.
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
  /// The returned [ClosedDay]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClosedDay>> upsert(
    _is.DatabaseSession session,
    List<ClosedDay> rows, {
    required _is.ColumnSelections<ClosedDayTable> conflictColumns,
    _is.ColumnSelections<ClosedDayTable>? updateColumns,
    _is.WhereExpressionBuilder<ClosedDayTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ClosedDay>(
      rows,
      conflictColumns: conflictColumns(ClosedDay.t),
      updateColumns: updateColumns?.call(ClosedDay.t),
      updateWhere: updateWhere?.call(ClosedDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ClosedDay] and returns the resulting row.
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
  /// The returned [ClosedDay] will have its `id` field set.
  Future<ClosedDay?> upsertRow(
    _is.DatabaseSession session,
    ClosedDay row, {
    required _is.ColumnSelections<ClosedDayTable> conflictColumns,
    _is.ColumnSelections<ClosedDayTable>? updateColumns,
    _is.WhereExpressionBuilder<ClosedDayTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ClosedDay>(
      row,
      conflictColumns: conflictColumns(ClosedDay.t),
      updateColumns: updateColumns?.call(ClosedDay.t),
      updateWhere: updateWhere?.call(ClosedDay.t),
      transaction: transaction,
    );
  }

  /// Updates all [ClosedDay]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClosedDay>> update(
    _is.DatabaseSession session,
    List<ClosedDay> rows, {
    _is.ColumnSelections<ClosedDayTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ClosedDay>(
      rows,
      columns: columns?.call(ClosedDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ClosedDay]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ClosedDay> updateRow(
    _is.DatabaseSession session,
    ClosedDay row, {
    _is.ColumnSelections<ClosedDayTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ClosedDay>(
      row,
      columns: columns?.call(ClosedDay.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ClosedDay] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ClosedDay?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ClosedDayUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ClosedDay>(
      id,
      columnValues: columnValues(ClosedDay.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ClosedDay]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClosedDay>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClosedDayUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClosedDayTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ClosedDay>(
      columnValues: columnValues(ClosedDay.t.updateTable),
      where: where(ClosedDay.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ClosedDay]s in the list and returns the deleted rows.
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
  Future<List<ClosedDay>> delete(
    _is.DatabaseSession session,
    List<ClosedDay> rows, {
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ClosedDay>(
      rows,
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ClosedDay].
  Future<ClosedDay> deleteRow(
    _is.DatabaseSession session,
    ClosedDay row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ClosedDay>(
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
  Future<List<ClosedDay>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClosedDayTable> where,
    _is.OrderByBuilder<ClosedDayTable>? orderBy,
    _is.OrderByListBuilder<ClosedDayTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ClosedDay>(
      where: where(ClosedDay.t),
      orderBy: orderBy?.call(ClosedDay.t),
      orderByList: orderByList?.call(ClosedDay.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClosedDayTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ClosedDay>(
      where: where?.call(ClosedDay.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ClosedDay] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClosedDayTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ClosedDay>(
      where: where(ClosedDay.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ClosedDayAttachRowRepository {
  const ClosedDayAttachRowRepository._();

  /// Creates a relation between the given [ClosedDay] and [Tenant]
  /// by setting the [ClosedDay]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    ClosedDay closedDay,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (closedDay.id == null) {
      throw ArgumentError.notNull('closedDay.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $closedDay = closedDay.copyWith(tenantId: tenant.id);
    await session.db.updateRow<ClosedDay>(
      $closedDay,
      columns: [ClosedDay.t.tenantId],
      transaction: transaction,
    );
  }
}
