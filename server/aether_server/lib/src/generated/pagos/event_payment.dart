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
import '../pagos/estado_pago.dart' as _icjehk7f;
import '../tenants/tenant.dart' as _ieya62zs;

/// Un pago del plan de pagos de un evento. Ver CLAUDE.md secciones 5 y 11.
/// Montos en centavos.
abstract class EventPayment
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventPayment._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.concept,
    required this.amount,
    required this.dueDate,
    _icjehk7f.EstadoPago? status,
    this.method,
    this.paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _icjehk7f.EstadoPago.pendiente,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventPayment({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String concept,
    required int amount,
    required DateTime dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventPaymentImpl;

  factory EventPayment.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventPayment(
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
      concept: jsonSerialization['concept'] as String,
      amount: jsonSerialization['amount'] as int,
      dueDate: _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      status: jsonSerialization['status'] == null
          ? null
          : _icjehk7f.EstadoPago.fromJson(
              (jsonSerialization['status'] as String),
            ),
      method: jsonSerialization['method'] as String?,
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventPaymentTable();

  static const db = EventPaymentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  String concept;

  int amount;

  /// Fecha límite, sin hora.
  DateTime dueDate;

  _icjehk7f.EstadoPago status;

  /// "efectivo", "transferencia", "tarjeta"...
  String? method;

  DateTime? paidAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventPayment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventPayment copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? concept,
    int? amount,
    DateTime? dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventPayment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'status': status.toJson(),
      if (method != null) 'method': method,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventPayment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'status': status.toJson(),
      if (method != null) 'method': method,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventPaymentInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return EventPaymentInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static EventPaymentIncludeList includeList({
    _is.WhereExpressionBuilder<EventPaymentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    EventPaymentInclude? include,
  }) {
    return EventPaymentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventPaymentImpl extends EventPayment {
  _EventPaymentImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String concept,
    required int amount,
    required DateTime dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         concept: concept,
         amount: amount,
         dueDate: dueDate,
         status: status,
         method: method,
         paidAt: paidAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventPayment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventPayment copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    String? concept,
    int? amount,
    DateTime? dueDate,
    _icjehk7f.EstadoPago? status,
    Object? method = _Undefined,
    Object? paidAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventPayment(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      method: method is String? ? method : this.method,
      paidAt: paidAt is DateTime? ? paidAt : this.paidAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventPaymentUpdateTable extends _is.UpdateTable<EventPaymentTable> {
  EventPaymentUpdateTable(super.table);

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

  _is.ColumnValue<String, String> concept(String value) => _is.ColumnValue(
    table.concept,
    value,
  );

  _is.ColumnValue<int, int> amount(int value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime value) =>
      _is.ColumnValue(
        table.dueDate,
        value,
      );

  _is.ColumnValue<_icjehk7f.EstadoPago, _icjehk7f.EstadoPago> status(
    _icjehk7f.EstadoPago value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> method(String? value) => _is.ColumnValue(
    table.method,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> paidAt(DateTime? value) =>
      _is.ColumnValue(
        table.paidAt,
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

class EventPaymentTable extends _is.Table<_is.UuidValue?> {
  EventPaymentTable({super.tableRelation}) : super(tableName: 'event_payment') {
    updateTable = EventPaymentUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    concept = _is.ColumnString(
      'concept',
      this,
    );
    amount = _is.ColumnInt(
      'amount',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    method = _is.ColumnString(
      'method',
      this,
    );
    paidAt = _is.ColumnDateTime(
      'paidAt',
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

  late final EventPaymentUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnString concept;

  late final _is.ColumnInt amount;

  /// Fecha límite, sin hora.
  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnEnum<_icjehk7f.EstadoPago> status;

  /// "efectivo", "transferencia", "tarjeta"...
  late final _is.ColumnString method;

  late final _is.ColumnDateTime paidAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventPayment.t.tenantId,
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
      field: EventPayment.t.eventId,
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
    concept,
    amount,
    dueDate,
    status,
    method,
    paidAt,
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

class EventPaymentInclude extends _is.IncludeObject {
  EventPaymentInclude._({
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
  _is.Table<_is.UuidValue?> get table => EventPayment.t;
}

class EventPaymentIncludeList extends _is.IncludeList {
  EventPaymentIncludeList._({
    _is.WhereExpressionBuilder<EventPaymentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventPayment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventPayment.t;
}

class EventPaymentRepository {
  const EventPaymentRepository._();

  final attachRow = const EventPaymentAttachRowRepository._();

  /// Returns a list of [EventPayment]s matching the given query parameters.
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
  Future<List<EventPayment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventPaymentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    _is.Transaction? transaction,
    EventPaymentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventPayment>(
      where: where?.call(EventPayment.t),
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventPayment] matching the given query parameters.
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
  Future<EventPayment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventPaymentTable>? where,
    int? offset,
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    _is.Transaction? transaction,
    EventPaymentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventPayment>(
      where: where?.call(EventPayment.t),
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventPayment] by its [id] or null if no such row exists.
  Future<EventPayment?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventPaymentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventPayment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventPayment]s in the list and returns the inserted rows.
  ///
  /// The returned [EventPayment]s will have their `id` fields set.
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
  Future<List<EventPayment>> insert(
    _is.DatabaseSession session,
    List<EventPayment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventPayment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventPayment] and returns the inserted row.
  ///
  /// The returned [EventPayment] will have its `id` field set.
  Future<EventPayment> insertRow(
    _is.DatabaseSession session,
    EventPayment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventPayment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventPayment]s in the list and returns the resulting rows.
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
  /// The returned [EventPayment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventPayment>> upsert(
    _is.DatabaseSession session,
    List<EventPayment> rows, {
    required _is.ColumnSelections<EventPaymentTable> conflictColumns,
    _is.ColumnSelections<EventPaymentTable>? updateColumns,
    _is.WhereExpressionBuilder<EventPaymentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventPayment>(
      rows,
      conflictColumns: conflictColumns(EventPayment.t),
      updateColumns: updateColumns?.call(EventPayment.t),
      updateWhere: updateWhere?.call(EventPayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventPayment] and returns the resulting row.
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
  /// The returned [EventPayment] will have its `id` field set.
  Future<EventPayment?> upsertRow(
    _is.DatabaseSession session,
    EventPayment row, {
    required _is.ColumnSelections<EventPaymentTable> conflictColumns,
    _is.ColumnSelections<EventPaymentTable>? updateColumns,
    _is.WhereExpressionBuilder<EventPaymentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventPayment>(
      row,
      conflictColumns: conflictColumns(EventPayment.t),
      updateColumns: updateColumns?.call(EventPayment.t),
      updateWhere: updateWhere?.call(EventPayment.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventPayment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventPayment>> update(
    _is.DatabaseSession session,
    List<EventPayment> rows, {
    _is.ColumnSelections<EventPaymentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventPayment>(
      rows,
      columns: columns?.call(EventPayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventPayment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventPayment> updateRow(
    _is.DatabaseSession session,
    EventPayment row, {
    _is.ColumnSelections<EventPaymentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventPayment>(
      row,
      columns: columns?.call(EventPayment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventPayment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventPayment?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventPaymentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventPayment>(
      id,
      columnValues: columnValues(EventPayment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventPayment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventPayment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventPaymentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventPaymentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventPayment>(
      columnValues: columnValues(EventPayment.t.updateTable),
      where: where(EventPayment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventPayment]s in the list and returns the deleted rows.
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
  Future<List<EventPayment>> delete(
    _is.DatabaseSession session,
    List<EventPayment> rows, {
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventPayment>(
      rows,
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventPayment].
  Future<EventPayment> deleteRow(
    _is.DatabaseSession session,
    EventPayment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventPayment>(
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
  Future<List<EventPayment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventPaymentTable> where,
    _is.OrderByBuilder<EventPaymentTable>? orderBy,
    _is.OrderByListBuilder<EventPaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventPayment>(
      where: where(EventPayment.t),
      orderBy: orderBy?.call(EventPayment.t),
      orderByList: orderByList?.call(EventPayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventPaymentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventPayment>(
      where: where?.call(EventPayment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventPayment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventPaymentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventPayment>(
      where: where(EventPayment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventPaymentAttachRowRepository {
  const EventPaymentAttachRowRepository._();

  /// Creates a relation between the given [EventPayment] and [Tenant]
  /// by setting the [EventPayment]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventPayment eventPayment,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventPayment.id == null) {
      throw ArgumentError.notNull('eventPayment.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventPayment = eventPayment.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventPayment>(
      $eventPayment,
      columns: [EventPayment.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [EventPayment] and [Event]
  /// by setting the [EventPayment]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    EventPayment eventPayment,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (eventPayment.id == null) {
      throw ArgumentError.notNull('eventPayment.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $eventPayment = eventPayment.copyWith(eventId: event.id);
    await session.db.updateRow<EventPayment>(
      $eventPayment,
      columns: [EventPayment.t.eventId],
      transaction: transaction,
    );
  }
}
