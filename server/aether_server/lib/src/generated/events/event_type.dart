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

/// Tipo de evento del planeador (Boda, XV años…). Cada planeador agrega,
/// renombra, ordena y desactiva los suyos en Configuración → Tipos de evento.
/// Los eventos, formularios, reglas y permisos guardan la clave [key], que
/// nunca cambia; el nombre sí se puede editar.
abstract class EventType
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventType._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.key,
    required this.name,
    this.color,
    bool? active,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : active = active ?? true,
       sortOrder = sortOrder ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventType({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String key,
    required String name,
    String? color,
    bool? active,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventTypeImpl;

  factory EventType.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventType(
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
      key: jsonSerialization['key'] as String,
      name: jsonSerialization['name'] as String,
      color: jsonSerialization['color'] as String?,
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      sortOrder: jsonSerialization['sortOrder'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventTypeTable();

  static const db = EventTypeRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  /// Clave estable, p. ej. "boda" o "baby_shower".
  String key;

  String name;

  String? color;

  /// Inactivo: deja de ofrecerse para eventos nuevos, pero los que ya lo
  /// usan lo conservan. No se borra físicamente.
  bool active;

  int sortOrder;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventType]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventType copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? key,
    String? name,
    String? color,
    bool? active,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventType',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'key': key,
      'name': name,
      if (color != null) 'color': color,
      'active': active,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventType',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'key': key,
      'name': name,
      if (color != null) 'color': color,
      'active': active,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventTypeInclude include({_ieya62zs.TenantInclude? tenant}) {
    return EventTypeInclude._(tenant: tenant);
  }

  static EventTypeIncludeList includeList({
    _is.WhereExpressionBuilder<EventTypeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    EventTypeInclude? include,
  }) {
    return EventTypeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventTypeImpl extends EventType {
  _EventTypeImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String key,
    required String name,
    String? color,
    bool? active,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         key: key,
         name: name,
         color: color,
         active: active,
         sortOrder: sortOrder,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventType]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventType copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? key,
    String? name,
    Object? color = _Undefined,
    bool? active,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventType(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      key: key ?? this.key,
      name: name ?? this.name,
      color: color is String? ? color : this.color,
      active: active ?? this.active,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventTypeUpdateTable extends _is.UpdateTable<EventTypeTable> {
  EventTypeUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<String, String> key(String value) => _is.ColumnValue(
    table.key,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> color(String? value) => _is.ColumnValue(
    table.color,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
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

class EventTypeTable extends _is.Table<_is.UuidValue?> {
  EventTypeTable({super.tableRelation}) : super(tableName: 'event_type') {
    updateTable = EventTypeUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    key = _is.ColumnString(
      'key',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    color = _is.ColumnString(
      'color',
      this,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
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

  late final EventTypeUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  /// Clave estable, p. ej. "boda" o "baby_shower".
  late final _is.ColumnString key;

  late final _is.ColumnString name;

  late final _is.ColumnString color;

  /// Inactivo: deja de ofrecerse para eventos nuevos, pero los que ya lo
  /// usan lo conservan. No se borra físicamente.
  late final _is.ColumnBool active;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventType.t.tenantId,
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
    key,
    name,
    color,
    active,
    sortOrder,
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

class EventTypeInclude extends _is.IncludeObject {
  EventTypeInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => EventType.t;
}

class EventTypeIncludeList extends _is.IncludeList {
  EventTypeIncludeList._({
    _is.WhereExpressionBuilder<EventTypeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventType.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventType.t;
}

class EventTypeRepository {
  const EventTypeRepository._();

  final attachRow = const EventTypeAttachRowRepository._();

  /// Returns a list of [EventType]s matching the given query parameters.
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
  Future<List<EventType>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTypeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    _is.Transaction? transaction,
    EventTypeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventType>(
      where: where?.call(EventType.t),
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventType] matching the given query parameters.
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
  Future<EventType?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTypeTable>? where,
    int? offset,
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    _is.Transaction? transaction,
    EventTypeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventType>(
      where: where?.call(EventType.t),
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventType] by its [id] or null if no such row exists.
  Future<EventType?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventTypeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventType>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventType]s in the list and returns the inserted rows.
  ///
  /// The returned [EventType]s will have their `id` fields set.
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
  Future<List<EventType>> insert(
    _is.DatabaseSession session,
    List<EventType> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventType>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventType] and returns the inserted row.
  ///
  /// The returned [EventType] will have its `id` field set.
  Future<EventType> insertRow(
    _is.DatabaseSession session,
    EventType row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventType>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventType]s in the list and returns the resulting rows.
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
  /// The returned [EventType]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventType>> upsert(
    _is.DatabaseSession session,
    List<EventType> rows, {
    required _is.ColumnSelections<EventTypeTable> conflictColumns,
    _is.ColumnSelections<EventTypeTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTypeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventType>(
      rows,
      conflictColumns: conflictColumns(EventType.t),
      updateColumns: updateColumns?.call(EventType.t),
      updateWhere: updateWhere?.call(EventType.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventType] and returns the resulting row.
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
  /// The returned [EventType] will have its `id` field set.
  Future<EventType?> upsertRow(
    _is.DatabaseSession session,
    EventType row, {
    required _is.ColumnSelections<EventTypeTable> conflictColumns,
    _is.ColumnSelections<EventTypeTable>? updateColumns,
    _is.WhereExpressionBuilder<EventTypeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventType>(
      row,
      conflictColumns: conflictColumns(EventType.t),
      updateColumns: updateColumns?.call(EventType.t),
      updateWhere: updateWhere?.call(EventType.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventType]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventType>> update(
    _is.DatabaseSession session,
    List<EventType> rows, {
    _is.ColumnSelections<EventTypeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventType>(
      rows,
      columns: columns?.call(EventType.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventType]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventType> updateRow(
    _is.DatabaseSession session,
    EventType row, {
    _is.ColumnSelections<EventTypeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventType>(
      row,
      columns: columns?.call(EventType.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventType] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventType?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventTypeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventType>(
      id,
      columnValues: columnValues(EventType.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventType]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventType>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventTypeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventTypeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventType>(
      columnValues: columnValues(EventType.t.updateTable),
      where: where(EventType.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventType]s in the list and returns the deleted rows.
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
  Future<List<EventType>> delete(
    _is.DatabaseSession session,
    List<EventType> rows, {
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventType>(
      rows,
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventType].
  Future<EventType> deleteRow(
    _is.DatabaseSession session,
    EventType row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventType>(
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
  Future<List<EventType>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTypeTable> where,
    _is.OrderByBuilder<EventTypeTable>? orderBy,
    _is.OrderByListBuilder<EventTypeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventType>(
      where: where(EventType.t),
      orderBy: orderBy?.call(EventType.t),
      orderByList: orderByList?.call(EventType.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventTypeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventType>(
      where: where?.call(EventType.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventType] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventTypeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventType>(
      where: where(EventType.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventTypeAttachRowRepository {
  const EventTypeAttachRowRepository._();

  /// Creates a relation between the given [EventType] and [Tenant]
  /// by setting the [EventType]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventType eventType,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventType.id == null) {
      throw ArgumentError.notNull('eventType.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventType = eventType.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventType>(
      $eventType,
      columns: [EventType.t.tenantId],
      transaction: transaction,
    );
  }
}
