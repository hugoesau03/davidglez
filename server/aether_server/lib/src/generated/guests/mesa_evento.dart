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
import 'package:serverpod/serverpod.dart' as _is;

abstract class MesaEvento
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  MesaEvento._({
    this.id,
    required this.tenantId,
    required this.eventId,
    required this.label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) : capacity = capacity ?? 10,
       x = x ?? 40.0,
       y = y ?? 40.0,
       shape = shape ?? 'redonda',
       width = width ?? 170.0,
       height = height ?? 160.0;

  factory MesaEvento({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    required _is.UuidValue eventId,
    required String label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) = _MesaEventoImpl;

  factory MesaEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return MesaEvento(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      label: jsonSerialization['label'] as String,
      capacity: jsonSerialization['capacity'] as int?,
      x: (jsonSerialization['x'] as num?)?.toDouble(),
      y: (jsonSerialization['y'] as num?)?.toDouble(),
      shape: jsonSerialization['shape'] as String?,
      width: (jsonSerialization['width'] as num?)?.toDouble(),
      height: (jsonSerialization['height'] as num?)?.toDouble(),
    );
  }

  static final t = MesaEventoTable();

  static const db = MesaEventoRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _is.UuidValue eventId;

  String label;

  int capacity;

  double x;

  double y;

  String shape;

  double width;

  double height;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [MesaEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MesaEvento copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _is.UuidValue? eventId,
    String? label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MesaEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
      'width': width,
      'height': height,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MesaEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
      'width': width,
      'height': height,
    };
  }

  static MesaEventoInclude include() {
    return MesaEventoInclude._();
  }

  static MesaEventoIncludeList includeList({
    _is.WhereExpressionBuilder<MesaEventoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    MesaEventoInclude? include,
  }) {
    return MesaEventoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MesaEventoImpl extends MesaEvento {
  _MesaEventoImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    required _is.UuidValue eventId,
    required String label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) : super._(
         id: id,
         tenantId: tenantId,
         eventId: eventId,
         label: label,
         capacity: capacity,
         x: x,
         y: y,
         shape: shape,
         width: width,
         height: height,
       );

  /// Returns a shallow copy of this [MesaEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MesaEvento copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    _is.UuidValue? eventId,
    String? label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) {
    return MesaEvento(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      eventId: eventId ?? this.eventId,
      label: label ?? this.label,
      capacity: capacity ?? this.capacity,
      x: x ?? this.x,
      y: y ?? this.y,
      shape: shape ?? this.shape,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}

class MesaEventoUpdateTable extends _is.UpdateTable<MesaEventoTable> {
  MesaEventoUpdateTable(super.table);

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

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<int, int> capacity(int value) => _is.ColumnValue(
    table.capacity,
    value,
  );

  _is.ColumnValue<double, double> x(double value) => _is.ColumnValue(
    table.x,
    value,
  );

  _is.ColumnValue<double, double> y(double value) => _is.ColumnValue(
    table.y,
    value,
  );

  _is.ColumnValue<String, String> shape(String value) => _is.ColumnValue(
    table.shape,
    value,
  );

  _is.ColumnValue<double, double> width(double value) => _is.ColumnValue(
    table.width,
    value,
  );

  _is.ColumnValue<double, double> height(double value) => _is.ColumnValue(
    table.height,
    value,
  );
}

class MesaEventoTable extends _is.Table<_is.UuidValue?> {
  MesaEventoTable({super.tableRelation}) : super(tableName: 'mesa_evento') {
    updateTable = MesaEventoUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    capacity = _is.ColumnInt(
      'capacity',
      this,
      hasDefault: true,
    );
    x = _is.ColumnDouble(
      'x',
      this,
      hasDefault: true,
    );
    y = _is.ColumnDouble(
      'y',
      this,
      hasDefault: true,
    );
    shape = _is.ColumnString(
      'shape',
      this,
      hasDefault: true,
    );
    width = _is.ColumnDouble(
      'width',
      this,
      hasDefault: true,
    );
    height = _is.ColumnDouble(
      'height',
      this,
      hasDefault: true,
    );
  }

  late final MesaEventoUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  late final _is.ColumnUuid eventId;

  late final _is.ColumnString label;

  late final _is.ColumnInt capacity;

  late final _is.ColumnDouble x;

  late final _is.ColumnDouble y;

  late final _is.ColumnString shape;

  late final _is.ColumnDouble width;

  late final _is.ColumnDouble height;

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    eventId,
    label,
    capacity,
    x,
    y,
    shape,
    width,
    height,
  ];
}

class MesaEventoInclude extends _is.IncludeObject {
  MesaEventoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => MesaEvento.t;
}

class MesaEventoIncludeList extends _is.IncludeList {
  MesaEventoIncludeList._({
    _is.WhereExpressionBuilder<MesaEventoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MesaEvento.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => MesaEvento.t;
}

class MesaEventoRepository {
  const MesaEventoRepository._();

  /// Returns a list of [MesaEvento]s matching the given query parameters.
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
  Future<List<MesaEvento>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MesaEventoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MesaEvento>(
      where: where?.call(MesaEvento.t),
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [MesaEvento] matching the given query parameters.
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
  Future<MesaEvento?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MesaEventoTable>? where,
    int? offset,
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MesaEvento>(
      where: where?.call(MesaEvento.t),
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MesaEvento] by its [id] or null if no such row exists.
  Future<MesaEvento?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MesaEvento>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MesaEvento]s in the list and returns the inserted rows.
  ///
  /// The returned [MesaEvento]s will have their `id` fields set.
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
  Future<List<MesaEvento>> insert(
    _is.DatabaseSession session,
    List<MesaEvento> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MesaEvento>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MesaEvento] and returns the inserted row.
  ///
  /// The returned [MesaEvento] will have its `id` field set.
  Future<MesaEvento> insertRow(
    _is.DatabaseSession session,
    MesaEvento row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MesaEvento>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MesaEvento]s in the list and returns the resulting rows.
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
  /// The returned [MesaEvento]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MesaEvento>> upsert(
    _is.DatabaseSession session,
    List<MesaEvento> rows, {
    required _is.ColumnSelections<MesaEventoTable> conflictColumns,
    _is.ColumnSelections<MesaEventoTable>? updateColumns,
    _is.WhereExpressionBuilder<MesaEventoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MesaEvento>(
      rows,
      conflictColumns: conflictColumns(MesaEvento.t),
      updateColumns: updateColumns?.call(MesaEvento.t),
      updateWhere: updateWhere?.call(MesaEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MesaEvento] and returns the resulting row.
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
  /// The returned [MesaEvento] will have its `id` field set.
  Future<MesaEvento?> upsertRow(
    _is.DatabaseSession session,
    MesaEvento row, {
    required _is.ColumnSelections<MesaEventoTable> conflictColumns,
    _is.ColumnSelections<MesaEventoTable>? updateColumns,
    _is.WhereExpressionBuilder<MesaEventoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MesaEvento>(
      row,
      conflictColumns: conflictColumns(MesaEvento.t),
      updateColumns: updateColumns?.call(MesaEvento.t),
      updateWhere: updateWhere?.call(MesaEvento.t),
      transaction: transaction,
    );
  }

  /// Updates all [MesaEvento]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MesaEvento>> update(
    _is.DatabaseSession session,
    List<MesaEvento> rows, {
    _is.ColumnSelections<MesaEventoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MesaEvento>(
      rows,
      columns: columns?.call(MesaEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MesaEvento]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MesaEvento> updateRow(
    _is.DatabaseSession session,
    MesaEvento row, {
    _is.ColumnSelections<MesaEventoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MesaEvento>(
      row,
      columns: columns?.call(MesaEvento.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MesaEvento] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MesaEvento?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<MesaEventoUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MesaEvento>(
      id,
      columnValues: columnValues(MesaEvento.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MesaEvento]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MesaEvento>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MesaEventoUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MesaEventoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MesaEvento>(
      columnValues: columnValues(MesaEvento.t.updateTable),
      where: where(MesaEvento.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MesaEvento]s in the list and returns the deleted rows.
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
  Future<List<MesaEvento>> delete(
    _is.DatabaseSession session,
    List<MesaEvento> rows, {
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MesaEvento>(
      rows,
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MesaEvento].
  Future<MesaEvento> deleteRow(
    _is.DatabaseSession session,
    MesaEvento row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MesaEvento>(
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
  Future<List<MesaEvento>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MesaEventoTable> where,
    _is.OrderByBuilder<MesaEventoTable>? orderBy,
    _is.OrderByListBuilder<MesaEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MesaEvento>(
      where: where(MesaEvento.t),
      orderBy: orderBy?.call(MesaEvento.t),
      orderByList: orderByList?.call(MesaEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MesaEventoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MesaEvento>(
      where: where?.call(MesaEvento.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MesaEvento] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MesaEventoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MesaEvento>(
      where: where(MesaEvento.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
