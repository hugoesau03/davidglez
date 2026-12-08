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

/// Artículo del inventario de mobiliario. Ver CLAUDE.md secciones 9 y 11.
/// Los artículos no se borran: se marcan como inactivos.
abstract class InventoryItem
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  InventoryItem._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.category,
    this.photoUrl,
    required this.total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : cost = cost ?? 0,
       inMaintenance = inMaintenance ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory InventoryItem({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? category,
    String? photoUrl,
    required int total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _InventoryItemImpl;

  factory InventoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryItem(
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
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      total: jsonSerialization['total'] as int,
      cost: jsonSerialization['cost'] as int?,
      inMaintenance: jsonSerialization['inMaintenance'] as int?,
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = InventoryItemTable();

  static const db = InventoryItemRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  String name;

  String? category;

  /// Foto del artículo (link público).
  String? photoUrl;

  /// Piezas que posee el planeador.
  int total;

  /// Costo por pieza, en centavos.
  int cost;

  /// Piezas fuera de servicio.
  int inMaintenance;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InventoryItem copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    String? category,
    String? photoUrl,
    int? total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (category != null) 'category': category,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'total': total,
      'cost': cost,
      'inMaintenance': inMaintenance,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (category != null) 'category': category,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'total': total,
      'cost': cost,
      'inMaintenance': inMaintenance,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static InventoryItemInclude include({_ieya62zs.TenantInclude? tenant}) {
    return InventoryItemInclude._(tenant: tenant);
  }

  static InventoryItemIncludeList includeList({
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    InventoryItemInclude? include,
  }) {
    return InventoryItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryItemImpl extends InventoryItem {
  _InventoryItemImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? category,
    String? photoUrl,
    required int total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         category: category,
         photoUrl: photoUrl,
         total: total,
         cost: cost,
         inMaintenance: inMaintenance,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InventoryItem copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? category = _Undefined,
    Object? photoUrl = _Undefined,
    int? total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      category: category is String? ? category : this.category,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      total: total ?? this.total,
      cost: cost ?? this.cost,
      inMaintenance: inMaintenance ?? this.inMaintenance,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class InventoryItemUpdateTable extends _is.UpdateTable<InventoryItemTable> {
  InventoryItemUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> category(String? value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<int, int> total(int value) => _is.ColumnValue(
    table.total,
    value,
  );

  _is.ColumnValue<int, int> cost(int value) => _is.ColumnValue(
    table.cost,
    value,
  );

  _is.ColumnValue<int, int> inMaintenance(int value) => _is.ColumnValue(
    table.inMaintenance,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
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

class InventoryItemTable extends _is.Table<_is.UuidValue?> {
  InventoryItemTable({super.tableRelation})
    : super(tableName: 'inventory_item') {
    updateTable = InventoryItemUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    total = _is.ColumnInt(
      'total',
      this,
    );
    cost = _is.ColumnInt(
      'cost',
      this,
      hasDefault: true,
    );
    inMaintenance = _is.ColumnInt(
      'inMaintenance',
      this,
      hasDefault: true,
    );
    active = _is.ColumnBool(
      'active',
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

  late final InventoryItemUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnString name;

  late final _is.ColumnString category;

  /// Foto del artículo (link público).
  late final _is.ColumnString photoUrl;

  /// Piezas que posee el planeador.
  late final _is.ColumnInt total;

  /// Costo por pieza, en centavos.
  late final _is.ColumnInt cost;

  /// Piezas fuera de servicio.
  late final _is.ColumnInt inMaintenance;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: InventoryItem.t.tenantId,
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
    name,
    category,
    photoUrl,
    total,
    cost,
    inMaintenance,
    active,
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

class InventoryItemInclude extends _is.IncludeObject {
  InventoryItemInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => InventoryItem.t;
}

class InventoryItemIncludeList extends _is.IncludeList {
  InventoryItemIncludeList._({
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => InventoryItem.t;
}

class InventoryItemRepository {
  const InventoryItemRepository._();

  final attachRow = const InventoryItemAttachRowRepository._();

  /// Returns a list of [InventoryItem]s matching the given query parameters.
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
  Future<List<InventoryItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    InventoryItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryItem>(
      where: where?.call(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [InventoryItem] matching the given query parameters.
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
  Future<InventoryItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    InventoryItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryItem>(
      where: where?.call(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryItem] by its [id] or null if no such row exists.
  Future<InventoryItem?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    InventoryItemInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryItem>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryItem]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryItem]s will have their `id` fields set.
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
  Future<List<InventoryItem>> insert(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InventoryItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InventoryItem] and returns the inserted row.
  ///
  /// The returned [InventoryItem] will have its `id` field set.
  Future<InventoryItem> insertRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InventoryItem]s in the list and returns the resulting rows.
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
  /// The returned [InventoryItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> upsert(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    required _is.ColumnSelections<InventoryItemTable> conflictColumns,
    _is.ColumnSelections<InventoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InventoryItem>(
      rows,
      conflictColumns: conflictColumns(InventoryItem.t),
      updateColumns: updateColumns?.call(InventoryItem.t),
      updateWhere: updateWhere?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InventoryItem] and returns the resulting row.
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
  /// The returned [InventoryItem] will have its `id` field set.
  Future<InventoryItem?> upsertRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    required _is.ColumnSelections<InventoryItemTable> conflictColumns,
    _is.ColumnSelections<InventoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InventoryItem>(
      row,
      conflictColumns: conflictColumns(InventoryItem.t),
      updateColumns: updateColumns?.call(InventoryItem.t),
      updateWhere: updateWhere?.call(InventoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> update(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.ColumnSelections<InventoryItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InventoryItem>(
      rows,
      columns: columns?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InventoryItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryItem> updateRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.ColumnSelections<InventoryItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryItem>(
      row,
      columns: columns?.call(InventoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryItem?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<InventoryItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryItem>(
      id,
      columnValues: columnValues(InventoryItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InventoryItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InventoryItem>(
      columnValues: columnValues(InventoryItem.t.updateTable),
      where: where(InventoryItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InventoryItem]s in the list and returns the deleted rows.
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
  Future<List<InventoryItem>> delete(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InventoryItem>(
      rows,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InventoryItem].
  Future<InventoryItem> deleteRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryItem>(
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
  Future<List<InventoryItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InventoryItem>(
      where: where(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InventoryItem>(
      where: where?.call(InventoryItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryItem>(
      where: where(InventoryItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InventoryItemAttachRowRepository {
  const InventoryItemAttachRowRepository._();

  /// Creates a relation between the given [InventoryItem] and [Tenant]
  /// by setting the [InventoryItem]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    InventoryItem inventoryItem,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (inventoryItem.id == null) {
      throw ArgumentError.notNull('inventoryItem.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $inventoryItem = inventoryItem.copyWith(tenantId: tenant.id);
    await session.db.updateRow<InventoryItem>(
      $inventoryItem,
      columns: [InventoryItem.t.tenantId],
      transaction: transaction,
    );
  }
}
