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
import 'package:aether_server/src/generated/protocol.dart' as _ioikxmwd;
import 'package:serverpod/serverpod.dart' as _is;
import '../cambios/estado_extra.dart' as _iswzhcbo;

abstract class ExtraEvento
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ExtraEvento._({
    this.id,
    required this.tenantId,
    required this.eventId,
    required this.service,
    required this.detail,
    this.inspirationPhotos,
    this.budget,
    this.amount,
    required this.status,
    int? revision,
    required this.history,
    DateTime? updatedAt,
  }) : revision = revision ?? 1,
       updatedAt = updatedAt ?? DateTime.now();

  factory ExtraEvento({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    required _is.UuidValue eventId,
    required String service,
    required String detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    required _iswzhcbo.EstadoExtra status,
    int? revision,
    required List<String> history,
    DateTime? updatedAt,
  }) = _ExtraEventoImpl;

  factory ExtraEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExtraEvento(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      service: jsonSerialization['service'] as String,
      detail: jsonSerialization['detail'] as String,
      inspirationPhotos: jsonSerialization['inspirationPhotos'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['inspirationPhotos'],
            ),
      budget: jsonSerialization['budget'] as int?,
      amount: jsonSerialization['amount'] as int?,
      status: _iswzhcbo.EstadoExtra.fromJson(
        (jsonSerialization['status'] as String),
      ),
      revision: jsonSerialization['revision'] as int?,
      history: _ioikxmwd.Protocol().deserialize<List<String>>(
        jsonSerialization['history'],
      ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ExtraEventoTable();

  static const db = ExtraEventoRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _is.UuidValue eventId;

  String service;

  String detail;

  List<String>? inspirationPhotos;

  int? budget;

  int? amount;

  _iswzhcbo.EstadoExtra status;

  int revision;

  List<String> history;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ExtraEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExtraEvento copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _is.UuidValue? eventId,
    String? service,
    String? detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    _iswzhcbo.EstadoExtra? status,
    int? revision,
    List<String>? history,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExtraEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'service': service,
      'detail': detail,
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(),
      if (budget != null) 'budget': budget,
      if (amount != null) 'amount': amount,
      'status': status.toJson(),
      'revision': revision,
      'history': history.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExtraEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'service': service,
      'detail': detail,
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(),
      if (budget != null) 'budget': budget,
      if (amount != null) 'amount': amount,
      'status': status.toJson(),
      'revision': revision,
      'history': history.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ExtraEventoInclude include() {
    return ExtraEventoInclude._();
  }

  static ExtraEventoIncludeList includeList({
    _is.WhereExpressionBuilder<ExtraEventoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    ExtraEventoInclude? include,
  }) {
    return ExtraEventoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExtraEventoImpl extends ExtraEvento {
  _ExtraEventoImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    required _is.UuidValue eventId,
    required String service,
    required String detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    required _iswzhcbo.EstadoExtra status,
    int? revision,
    required List<String> history,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         eventId: eventId,
         service: service,
         detail: detail,
         inspirationPhotos: inspirationPhotos,
         budget: budget,
         amount: amount,
         status: status,
         revision: revision,
         history: history,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExtraEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExtraEvento copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    _is.UuidValue? eventId,
    String? service,
    String? detail,
    Object? inspirationPhotos = _Undefined,
    Object? budget = _Undefined,
    Object? amount = _Undefined,
    _iswzhcbo.EstadoExtra? status,
    int? revision,
    List<String>? history,
    DateTime? updatedAt,
  }) {
    return ExtraEvento(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      eventId: eventId ?? this.eventId,
      service: service ?? this.service,
      detail: detail ?? this.detail,
      inspirationPhotos: inspirationPhotos is List<String>?
          ? inspirationPhotos
          : this.inspirationPhotos?.map((e0) => e0).toList(),
      budget: budget is int? ? budget : this.budget,
      amount: amount is int? ? amount : this.amount,
      status: status ?? this.status,
      revision: revision ?? this.revision,
      history: history ?? this.history.map((e0) => e0).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ExtraEventoUpdateTable extends _is.UpdateTable<ExtraEventoTable> {
  ExtraEventoUpdateTable(super.table);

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

  _is.ColumnValue<String, String> service(String value) => _is.ColumnValue(
    table.service,
    value,
  );

  _is.ColumnValue<String, String> detail(String value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> inspirationPhotos(
    List<String>? value,
  ) => _is.ColumnValue(
    table.inspirationPhotos,
    value,
  );

  _is.ColumnValue<int, int> budget(int? value) => _is.ColumnValue(
    table.budget,
    value,
  );

  _is.ColumnValue<int, int> amount(int? value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<_iswzhcbo.EstadoExtra, _iswzhcbo.EstadoExtra> status(
    _iswzhcbo.EstadoExtra value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> revision(int value) => _is.ColumnValue(
    table.revision,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> history(List<String> value) =>
      _is.ColumnValue(
        table.history,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ExtraEventoTable extends _is.Table<_is.UuidValue?> {
  ExtraEventoTable({super.tableRelation}) : super(tableName: 'extra_evento') {
    updateTable = ExtraEventoUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    service = _is.ColumnString(
      'service',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    inspirationPhotos = _is.ColumnSerializable<List<String>>(
      'inspirationPhotos',
      this,
    );
    budget = _is.ColumnInt(
      'budget',
      this,
    );
    amount = _is.ColumnInt(
      'amount',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    revision = _is.ColumnInt(
      'revision',
      this,
      hasDefault: true,
    );
    history = _is.ColumnSerializable<List<String>>(
      'history',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ExtraEventoUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  late final _is.ColumnUuid eventId;

  late final _is.ColumnString service;

  late final _is.ColumnString detail;

  late final _is.ColumnSerializable<List<String>> inspirationPhotos;

  late final _is.ColumnInt budget;

  late final _is.ColumnInt amount;

  late final _is.ColumnEnum<_iswzhcbo.EstadoExtra> status;

  late final _is.ColumnInt revision;

  late final _is.ColumnSerializable<List<String>> history;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    eventId,
    service,
    detail,
    inspirationPhotos,
    budget,
    amount,
    status,
    revision,
    history,
    updatedAt,
  ];
}

class ExtraEventoInclude extends _is.IncludeObject {
  ExtraEventoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => ExtraEvento.t;
}

class ExtraEventoIncludeList extends _is.IncludeList {
  ExtraEventoIncludeList._({
    _is.WhereExpressionBuilder<ExtraEventoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExtraEvento.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ExtraEvento.t;
}

class ExtraEventoRepository {
  const ExtraEventoRepository._();

  /// Returns a list of [ExtraEvento]s matching the given query parameters.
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
  Future<List<ExtraEvento>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExtraEventoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExtraEvento>(
      where: where?.call(ExtraEvento.t),
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ExtraEvento] matching the given query parameters.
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
  Future<ExtraEvento?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExtraEventoTable>? where,
    int? offset,
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExtraEvento>(
      where: where?.call(ExtraEvento.t),
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExtraEvento] by its [id] or null if no such row exists.
  Future<ExtraEvento?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExtraEvento>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExtraEvento]s in the list and returns the inserted rows.
  ///
  /// The returned [ExtraEvento]s will have their `id` fields set.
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
  Future<List<ExtraEvento>> insert(
    _is.DatabaseSession session,
    List<ExtraEvento> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExtraEvento>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExtraEvento] and returns the inserted row.
  ///
  /// The returned [ExtraEvento] will have its `id` field set.
  Future<ExtraEvento> insertRow(
    _is.DatabaseSession session,
    ExtraEvento row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExtraEvento>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExtraEvento]s in the list and returns the resulting rows.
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
  /// The returned [ExtraEvento]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExtraEvento>> upsert(
    _is.DatabaseSession session,
    List<ExtraEvento> rows, {
    required _is.ColumnSelections<ExtraEventoTable> conflictColumns,
    _is.ColumnSelections<ExtraEventoTable>? updateColumns,
    _is.WhereExpressionBuilder<ExtraEventoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExtraEvento>(
      rows,
      conflictColumns: conflictColumns(ExtraEvento.t),
      updateColumns: updateColumns?.call(ExtraEvento.t),
      updateWhere: updateWhere?.call(ExtraEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExtraEvento] and returns the resulting row.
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
  /// The returned [ExtraEvento] will have its `id` field set.
  Future<ExtraEvento?> upsertRow(
    _is.DatabaseSession session,
    ExtraEvento row, {
    required _is.ColumnSelections<ExtraEventoTable> conflictColumns,
    _is.ColumnSelections<ExtraEventoTable>? updateColumns,
    _is.WhereExpressionBuilder<ExtraEventoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExtraEvento>(
      row,
      conflictColumns: conflictColumns(ExtraEvento.t),
      updateColumns: updateColumns?.call(ExtraEvento.t),
      updateWhere: updateWhere?.call(ExtraEvento.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExtraEvento]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExtraEvento>> update(
    _is.DatabaseSession session,
    List<ExtraEvento> rows, {
    _is.ColumnSelections<ExtraEventoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExtraEvento>(
      rows,
      columns: columns?.call(ExtraEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExtraEvento]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExtraEvento> updateRow(
    _is.DatabaseSession session,
    ExtraEvento row, {
    _is.ColumnSelections<ExtraEventoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExtraEvento>(
      row,
      columns: columns?.call(ExtraEvento.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExtraEvento] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExtraEvento?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ExtraEventoUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExtraEvento>(
      id,
      columnValues: columnValues(ExtraEvento.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExtraEvento]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExtraEvento>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExtraEventoUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ExtraEventoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExtraEvento>(
      columnValues: columnValues(ExtraEvento.t.updateTable),
      where: where(ExtraEvento.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExtraEvento]s in the list and returns the deleted rows.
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
  Future<List<ExtraEvento>> delete(
    _is.DatabaseSession session,
    List<ExtraEvento> rows, {
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExtraEvento>(
      rows,
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExtraEvento].
  Future<ExtraEvento> deleteRow(
    _is.DatabaseSession session,
    ExtraEvento row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExtraEvento>(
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
  Future<List<ExtraEvento>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExtraEventoTable> where,
    _is.OrderByBuilder<ExtraEventoTable>? orderBy,
    _is.OrderByListBuilder<ExtraEventoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExtraEvento>(
      where: where(ExtraEvento.t),
      orderBy: orderBy?.call(ExtraEvento.t),
      orderByList: orderByList?.call(ExtraEvento.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExtraEventoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExtraEvento>(
      where: where?.call(ExtraEvento.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExtraEvento] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExtraEventoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExtraEvento>(
      where: where(ExtraEvento.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
