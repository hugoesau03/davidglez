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

/// Costo real de un evento (proveedor, concepto, monto). Ver CLAUDE.md sección 9.
abstract class EventCost
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventCost._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    this.vendorName,
    required this.concept,
    this.category,
    required this.amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : paid = paid ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventCost({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    required String concept,
    String? category,
    required int amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventCostImpl;

  factory EventCost.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventCost(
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
      vendorName: jsonSerialization['vendorName'] as String?,
      concept: jsonSerialization['concept'] as String,
      category: jsonSerialization['category'] as String?,
      amount: jsonSerialization['amount'] as int,
      paid: jsonSerialization['paid'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['paid']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventCostTable();

  static const db = EventCostRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  String? vendorName;

  String concept;

  String? category;

  /// Centavos, sin IVA.
  int amount;

  bool paid;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventCost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventCost copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    String? concept,
    String? category,
    int? amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventCost',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (vendorName != null) 'vendorName': vendorName,
      'concept': concept,
      if (category != null) 'category': category,
      'amount': amount,
      'paid': paid,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventCost',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (vendorName != null) 'vendorName': vendorName,
      'concept': concept,
      if (category != null) 'category': category,
      'amount': amount,
      'paid': paid,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventCostInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return EventCostInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static EventCostIncludeList includeList({
    _is.WhereExpressionBuilder<EventCostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    EventCostInclude? include,
  }) {
    return EventCostIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventCostImpl extends EventCost {
  _EventCostImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    required String concept,
    String? category,
    required int amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         vendorName: vendorName,
         concept: concept,
         category: category,
         amount: amount,
         paid: paid,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventCost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventCost copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    Object? vendorName = _Undefined,
    String? concept,
    Object? category = _Undefined,
    int? amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventCost(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      vendorName: vendorName is String? ? vendorName : this.vendorName,
      concept: concept ?? this.concept,
      category: category is String? ? category : this.category,
      amount: amount ?? this.amount,
      paid: paid ?? this.paid,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventCostUpdateTable extends _is.UpdateTable<EventCostTable> {
  EventCostUpdateTable(super.table);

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

  _is.ColumnValue<String, String> vendorName(String? value) => _is.ColumnValue(
    table.vendorName,
    value,
  );

  _is.ColumnValue<String, String> concept(String value) => _is.ColumnValue(
    table.concept,
    value,
  );

  _is.ColumnValue<String, String> category(String? value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<int, int> amount(int value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<bool, bool> paid(bool value) => _is.ColumnValue(
    table.paid,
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

class EventCostTable extends _is.Table<_is.UuidValue?> {
  EventCostTable({super.tableRelation}) : super(tableName: 'event_cost') {
    updateTable = EventCostUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    vendorName = _is.ColumnString(
      'vendorName',
      this,
    );
    concept = _is.ColumnString(
      'concept',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    amount = _is.ColumnInt(
      'amount',
      this,
    );
    paid = _is.ColumnBool(
      'paid',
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

  late final EventCostUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnString vendorName;

  late final _is.ColumnString concept;

  late final _is.ColumnString category;

  /// Centavos, sin IVA.
  late final _is.ColumnInt amount;

  late final _is.ColumnBool paid;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventCost.t.tenantId,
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
      field: EventCost.t.eventId,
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
    vendorName,
    concept,
    category,
    amount,
    paid,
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

class EventCostInclude extends _is.IncludeObject {
  EventCostInclude._({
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
  _is.Table<_is.UuidValue?> get table => EventCost.t;
}

class EventCostIncludeList extends _is.IncludeList {
  EventCostIncludeList._({
    _is.WhereExpressionBuilder<EventCostTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventCost.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventCost.t;
}

class EventCostRepository {
  const EventCostRepository._();

  final attachRow = const EventCostAttachRowRepository._();

  /// Returns a list of [EventCost]s matching the given query parameters.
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
  Future<List<EventCost>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    _is.Transaction? transaction,
    EventCostInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventCost>(
      where: where?.call(EventCost.t),
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventCost] matching the given query parameters.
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
  Future<EventCost?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCostTable>? where,
    int? offset,
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    _is.Transaction? transaction,
    EventCostInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventCost>(
      where: where?.call(EventCost.t),
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventCost] by its [id] or null if no such row exists.
  Future<EventCost?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventCostInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventCost>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventCost]s in the list and returns the inserted rows.
  ///
  /// The returned [EventCost]s will have their `id` fields set.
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
  Future<List<EventCost>> insert(
    _is.DatabaseSession session,
    List<EventCost> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventCost>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventCost] and returns the inserted row.
  ///
  /// The returned [EventCost] will have its `id` field set.
  Future<EventCost> insertRow(
    _is.DatabaseSession session,
    EventCost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventCost>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventCost]s in the list and returns the resulting rows.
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
  /// The returned [EventCost]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCost>> upsert(
    _is.DatabaseSession session,
    List<EventCost> rows, {
    required _is.ColumnSelections<EventCostTable> conflictColumns,
    _is.ColumnSelections<EventCostTable>? updateColumns,
    _is.WhereExpressionBuilder<EventCostTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventCost>(
      rows,
      conflictColumns: conflictColumns(EventCost.t),
      updateColumns: updateColumns?.call(EventCost.t),
      updateWhere: updateWhere?.call(EventCost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventCost] and returns the resulting row.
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
  /// The returned [EventCost] will have its `id` field set.
  Future<EventCost?> upsertRow(
    _is.DatabaseSession session,
    EventCost row, {
    required _is.ColumnSelections<EventCostTable> conflictColumns,
    _is.ColumnSelections<EventCostTable>? updateColumns,
    _is.WhereExpressionBuilder<EventCostTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventCost>(
      row,
      conflictColumns: conflictColumns(EventCost.t),
      updateColumns: updateColumns?.call(EventCost.t),
      updateWhere: updateWhere?.call(EventCost.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventCost]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCost>> update(
    _is.DatabaseSession session,
    List<EventCost> rows, {
    _is.ColumnSelections<EventCostTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventCost>(
      rows,
      columns: columns?.call(EventCost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventCost]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventCost> updateRow(
    _is.DatabaseSession session,
    EventCost row, {
    _is.ColumnSelections<EventCostTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventCost>(
      row,
      columns: columns?.call(EventCost.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventCost] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventCost?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventCostUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventCost>(
      id,
      columnValues: columnValues(EventCost.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventCost]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventCost>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventCostUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventCostTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventCost>(
      columnValues: columnValues(EventCost.t.updateTable),
      where: where(EventCost.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventCost]s in the list and returns the deleted rows.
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
  Future<List<EventCost>> delete(
    _is.DatabaseSession session,
    List<EventCost> rows, {
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventCost>(
      rows,
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventCost].
  Future<EventCost> deleteRow(
    _is.DatabaseSession session,
    EventCost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventCost>(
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
  Future<List<EventCost>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventCostTable> where,
    _is.OrderByBuilder<EventCostTable>? orderBy,
    _is.OrderByListBuilder<EventCostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventCost>(
      where: where(EventCost.t),
      orderBy: orderBy?.call(EventCost.t),
      orderByList: orderByList?.call(EventCost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventCostTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventCost>(
      where: where?.call(EventCost.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventCost] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventCostTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventCost>(
      where: where(EventCost.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventCostAttachRowRepository {
  const EventCostAttachRowRepository._();

  /// Creates a relation between the given [EventCost] and [Tenant]
  /// by setting the [EventCost]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventCost eventCost,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventCost.id == null) {
      throw ArgumentError.notNull('eventCost.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventCost = eventCost.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventCost>(
      $eventCost,
      columns: [EventCost.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventCost] and [Event]
  /// by setting the [EventCost]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventCost eventCost,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventCost.id == null) {
      throw ArgumentError.notNull('eventCost.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventCost = eventCost.copyWith(eventId: event.id);
    await session.db.updateRow<EventCost>(
      $eventCost,
      columns: [EventCost.t.eventId],
      transaction: transaction,
    );
  }
}
