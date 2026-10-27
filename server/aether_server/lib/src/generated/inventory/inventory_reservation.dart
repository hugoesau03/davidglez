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
import '../inventory/inventory_item.dart' as _igafkanm;
import '../tenants/tenant.dart' as _ieya62zs;

/// Reserva de piezas del inventario para un evento. Se genera al confirmar
/// el evento, a partir de las líneas de la cotización con artículo de inventario.
abstract class InventoryReservation
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  InventoryReservation._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.itemId,
    this.item,
    required this.eventId,
    this.event,
    required this.quantity,
    required this.outDate,
    required this.returnDate,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory InventoryReservation({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue itemId,
    _igafkanm.InventoryItem? item,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
    DateTime? createdAt,
  }) = _InventoryReservationImpl;

  factory InventoryReservation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return InventoryReservation(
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
      itemId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      item: jsonSerialization['item'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_igafkanm.InventoryItem>(
              jsonSerialization['item'],
            ),
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      quantity: jsonSerialization['quantity'] as int,
      outDate: _is.DateTimeJsonExtension.fromJson(jsonSerialization['outDate']),
      returnDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['returnDate'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = InventoryReservationTable();

  static const db = InventoryReservationRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue itemId;

  _igafkanm.InventoryItem? item;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  int quantity;

  /// Salida y regreso, sin hora (incluyen montaje y recolección).
  DateTime outDate;

  DateTime returnDate;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [InventoryReservation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InventoryReservation copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? itemId,
    _igafkanm.InventoryItem? item,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryReservation',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'itemId': itemId.toJson(),
      if (item != null) 'item': item?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryReservation',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'itemId': itemId.toJson(),
      if (item != null) 'item': item?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static InventoryReservationInclude include({
    _ieya62zs.TenantInclude? tenant,
    _igafkanm.InventoryItemInclude? item,
    _inam5zsn.EventInclude? event,
  }) {
    return InventoryReservationInclude._(
      tenant: tenant,
      item: item,
      event: event,
    );
  }

  static InventoryReservationIncludeList includeList({
    _is.WhereExpressionBuilder<InventoryReservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    InventoryReservationInclude? include,
  }) {
    return InventoryReservationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryReservationImpl extends InventoryReservation {
  _InventoryReservationImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue itemId,
    _igafkanm.InventoryItem? item,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         itemId: itemId,
         item: item,
         eventId: eventId,
         event: event,
         quantity: quantity,
         outDate: outDate,
         returnDate: returnDate,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InventoryReservation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InventoryReservation copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? itemId,
    Object? item = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
    DateTime? createdAt,
  }) {
    return InventoryReservation(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      itemId: itemId ?? this.itemId,
      item: item is _igafkanm.InventoryItem? ? item : this.item?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      quantity: quantity ?? this.quantity,
      outDate: outDate ?? this.outDate,
      returnDate: returnDate ?? this.returnDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class InventoryReservationUpdateTable
    extends _is.UpdateTable<InventoryReservationTable> {
  InventoryReservationUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> itemId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.itemId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<int, int> quantity(int value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> outDate(DateTime value) =>
      _is.ColumnValue(
        table.outDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> returnDate(DateTime value) =>
      _is.ColumnValue(
        table.returnDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InventoryReservationTable extends _is.Table<_is.UuidValue?> {
  InventoryReservationTable({super.tableRelation})
    : super(tableName: 'inventory_reservation') {
    updateTable = InventoryReservationUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    itemId = _is.ColumnUuid(
      'itemId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    quantity = _is.ColumnInt(
      'quantity',
      this,
    );
    outDate = _is.ColumnDateTime(
      'outDate',
      this,
    );
    returnDate = _is.ColumnDateTime(
      'returnDate',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final InventoryReservationUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid itemId;

  _igafkanm.InventoryItemTable? _item;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnInt quantity;

  /// Salida y regreso, sin hora (incluyen montaje y recolección).
  late final _is.ColumnDateTime outDate;

  late final _is.ColumnDateTime returnDate;

  late final _is.ColumnDateTime createdAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: InventoryReservation.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _igafkanm.InventoryItemTable get item {
    if (_item != null) return _item!;
    _item = _is.createRelationTable(
      relationFieldName: 'item',
      field: InventoryReservation.t.itemId,
      foreignField: _igafkanm.InventoryItem.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _igafkanm.InventoryItemTable(tableRelation: foreignTableRelation),
    );
    return _item!;
  }

  _inam5zsn.EventTable get event {
    if (_event != null) return _event!;
    _event = _is.createRelationTable(
      relationFieldName: 'event',
      field: InventoryReservation.t.eventId,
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
    itemId,
    eventId,
    quantity,
    outDate,
    returnDate,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'item') {
      return item;
    }
    if (relationField == 'event') {
      return event;
    }
    return null;
  }
}

class InventoryReservationInclude extends _is.IncludeObject {
  InventoryReservationInclude._({
    _ieya62zs.TenantInclude? tenant,
    _igafkanm.InventoryItemInclude? item,
    _inam5zsn.EventInclude? event,
  }) {
    _tenant = tenant;
    _item = item;
    _event = event;
  }

  _ieya62zs.TenantInclude? _tenant;

  _igafkanm.InventoryItemInclude? _item;

  _inam5zsn.EventInclude? _event;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'item': _item,
    'event': _event,
  };

  @override
  _is.Table<_is.UuidValue?> get table => InventoryReservation.t;
}

class InventoryReservationIncludeList extends _is.IncludeList {
  InventoryReservationIncludeList._({
    _is.WhereExpressionBuilder<InventoryReservationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryReservation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => InventoryReservation.t;
}

class InventoryReservationRepository {
  const InventoryReservationRepository._();

  final attachRow = const InventoryReservationAttachRowRepository._();

  /// Returns a list of [InventoryReservation]s matching the given query parameters.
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
  Future<List<InventoryReservation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryReservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    _is.Transaction? transaction,
    InventoryReservationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryReservation>(
      where: where?.call(InventoryReservation.t),
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [InventoryReservation] matching the given query parameters.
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
  Future<InventoryReservation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryReservationTable>? where,
    int? offset,
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    _is.Transaction? transaction,
    InventoryReservationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryReservation>(
      where: where?.call(InventoryReservation.t),
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryReservation] by its [id] or null if no such row exists.
  Future<InventoryReservation?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    InventoryReservationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryReservation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryReservation]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryReservation]s will have their `id` fields set.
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
  Future<List<InventoryReservation>> insert(
    _is.DatabaseSession session,
    List<InventoryReservation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InventoryReservation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InventoryReservation] and returns the inserted row.
  ///
  /// The returned [InventoryReservation] will have its `id` field set.
  Future<InventoryReservation> insertRow(
    _is.DatabaseSession session,
    InventoryReservation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryReservation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InventoryReservation]s in the list and returns the resulting rows.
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
  /// The returned [InventoryReservation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryReservation>> upsert(
    _is.DatabaseSession session,
    List<InventoryReservation> rows, {
    required _is.ColumnSelections<InventoryReservationTable> conflictColumns,
    _is.ColumnSelections<InventoryReservationTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryReservationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InventoryReservation>(
      rows,
      conflictColumns: conflictColumns(InventoryReservation.t),
      updateColumns: updateColumns?.call(InventoryReservation.t),
      updateWhere: updateWhere?.call(InventoryReservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InventoryReservation] and returns the resulting row.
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
  /// The returned [InventoryReservation] will have its `id` field set.
  Future<InventoryReservation?> upsertRow(
    _is.DatabaseSession session,
    InventoryReservation row, {
    required _is.ColumnSelections<InventoryReservationTable> conflictColumns,
    _is.ColumnSelections<InventoryReservationTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryReservationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InventoryReservation>(
      row,
      conflictColumns: conflictColumns(InventoryReservation.t),
      updateColumns: updateColumns?.call(InventoryReservation.t),
      updateWhere: updateWhere?.call(InventoryReservation.t),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryReservation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryReservation>> update(
    _is.DatabaseSession session,
    List<InventoryReservation> rows, {
    _is.ColumnSelections<InventoryReservationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InventoryReservation>(
      rows,
      columns: columns?.call(InventoryReservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InventoryReservation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryReservation> updateRow(
    _is.DatabaseSession session,
    InventoryReservation row, {
    _is.ColumnSelections<InventoryReservationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryReservation>(
      row,
      columns: columns?.call(InventoryReservation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryReservation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryReservation?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<InventoryReservationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryReservation>(
      id,
      columnValues: columnValues(InventoryReservation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryReservation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryReservation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InventoryReservationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InventoryReservationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InventoryReservation>(
      columnValues: columnValues(InventoryReservation.t.updateTable),
      where: where(InventoryReservation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InventoryReservation]s in the list and returns the deleted rows.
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
  Future<List<InventoryReservation>> delete(
    _is.DatabaseSession session,
    List<InventoryReservation> rows, {
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InventoryReservation>(
      rows,
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InventoryReservation].
  Future<InventoryReservation> deleteRow(
    _is.DatabaseSession session,
    InventoryReservation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryReservation>(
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
  Future<List<InventoryReservation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryReservationTable> where,
    _is.OrderByBuilder<InventoryReservationTable>? orderBy,
    _is.OrderByListBuilder<InventoryReservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InventoryReservation>(
      where: where(InventoryReservation.t),
      orderBy: orderBy?.call(InventoryReservation.t),
      orderByList: orderByList?.call(InventoryReservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryReservationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InventoryReservation>(
      where: where?.call(InventoryReservation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryReservation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryReservationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryReservation>(
      where: where(InventoryReservation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InventoryReservationAttachRowRepository {
  const InventoryReservationAttachRowRepository._();

  /// Creates a relation between the given [InventoryReservation] and [Tenant]
  /// by setting the [InventoryReservation]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    InventoryReservation inventoryReservation,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (inventoryReservation.id == null) {
      throw ArgumentError.notNull('inventoryReservation.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $inventoryReservation = inventoryReservation.copyWith(
      tenantId: tenant.id,
    );
    await session.db.updateRow<InventoryReservation>(
      $inventoryReservation,
      columns: [InventoryReservation.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InventoryReservation] and [InventoryItem]
  /// by setting the [InventoryReservation]'s foreign key `itemId` to refer to the [InventoryItem].
  Future<void> item(
    _is.DatabaseSession session,
    InventoryReservation inventoryReservation,
    _igafkanm.InventoryItem item, {
    _is.Transaction? transaction,
  }) async {
    if (inventoryReservation.id == null) {
      throw ArgumentError.notNull('inventoryReservation.id');
    }
    if (item.id == null) {
      throw ArgumentError.notNull('item.id');
    }

    var $inventoryReservation = inventoryReservation.copyWith(itemId: item.id);
    await session.db.updateRow<InventoryReservation>(
      $inventoryReservation,
      columns: [InventoryReservation.t.itemId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InventoryReservation] and [Event]
  /// by setting the [InventoryReservation]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    InventoryReservation inventoryReservation,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (inventoryReservation.id == null) {
      throw ArgumentError.notNull('inventoryReservation.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $inventoryReservation = inventoryReservation.copyWith(
      eventId: event.id,
    );
    await session.db.updateRow<InventoryReservation>(
      $inventoryReservation,
      columns: [InventoryReservation.t.eventId],
      transaction: transaction,
    );
  }
}
