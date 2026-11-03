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

/// Cliente final de un planeador (quien organiza su evento). Se llama
/// `EventClient` porque `Client` es un nombre reservado de Serverpod.
/// Ver CLAUDE.md sección 11.
abstract class EventClient
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  EventClient._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.phone,
    this.email,
    this.origin,
    this.utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventClient({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventClientImpl;

  factory EventClient.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventClient(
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
      phone: jsonSerialization['phone'] as String?,
      email: jsonSerialization['email'] as String?,
      origin: jsonSerialization['origin'] as String?,
      utmSource: jsonSerialization['utmSource'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = EventClientTable();

  static const db = EventClientRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  String name;

  String? phone;

  String? email;

  /// De dónde llegó: "pagina_web", "link_registro", "manual"...
  String? origin;

  /// Canal de la campaña que lo trajo (utm_source).
  String? utmSource;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [EventClient]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EventClient copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventClient',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventClient',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EventClientInclude include({_ieya62zs.TenantInclude? tenant}) {
    return EventClientInclude._(tenant: tenant);
  }

  static EventClientIncludeList includeList({
    _is.WhereExpressionBuilder<EventClientTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    EventClientInclude? include,
  }) {
    return EventClientIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventClientImpl extends EventClient {
  _EventClientImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         phone: phone,
         email: email,
         origin: origin,
         utmSource: utmSource,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventClient]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EventClient copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? phone = _Undefined,
    Object? email = _Undefined,
    Object? origin = _Undefined,
    Object? utmSource = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventClient(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      email: email is String? ? email : this.email,
      origin: origin is String? ? origin : this.origin,
      utmSource: utmSource is String? ? utmSource : this.utmSource,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EventClientUpdateTable extends _is.UpdateTable<EventClientTable> {
  EventClientUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> origin(String? value) => _is.ColumnValue(
    table.origin,
    value,
  );

  _is.ColumnValue<String, String> utmSource(String? value) => _is.ColumnValue(
    table.utmSource,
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

class EventClientTable extends _is.Table<_is.UuidValue?> {
  EventClientTable({super.tableRelation}) : super(tableName: 'event_client') {
    updateTable = EventClientUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    origin = _is.ColumnString(
      'origin',
      this,
    );
    utmSource = _is.ColumnString(
      'utmSource',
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

  late final EventClientUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnString name;

  late final _is.ColumnString phone;

  late final _is.ColumnString email;

  /// De dónde llegó: "pagina_web", "link_registro", "manual"...
  late final _is.ColumnString origin;

  /// Canal de la campaña que lo trajo (utm_source).
  late final _is.ColumnString utmSource;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: EventClient.t.tenantId,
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
    phone,
    email,
    origin,
    utmSource,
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

class EventClientInclude extends _is.IncludeObject {
  EventClientInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => EventClient.t;
}

class EventClientIncludeList extends _is.IncludeList {
  EventClientIncludeList._({
    _is.WhereExpressionBuilder<EventClientTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EventClient.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => EventClient.t;
}

class EventClientRepository {
  const EventClientRepository._();

  final attachRow = const EventClientAttachRowRepository._();

  /// Returns a list of [EventClient]s matching the given query parameters.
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
  Future<List<EventClient>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventClientTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    _is.Transaction? transaction,
    EventClientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EventClient>(
      where: where?.call(EventClient.t),
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EventClient] matching the given query parameters.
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
  Future<EventClient?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventClientTable>? where,
    int? offset,
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    _is.Transaction? transaction,
    EventClientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EventClient>(
      where: where?.call(EventClient.t),
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EventClient] by its [id] or null if no such row exists.
  Future<EventClient?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    EventClientInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EventClient>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EventClient]s in the list and returns the inserted rows.
  ///
  /// The returned [EventClient]s will have their `id` fields set.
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
  Future<List<EventClient>> insert(
    _is.DatabaseSession session,
    List<EventClient> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EventClient>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EventClient] and returns the inserted row.
  ///
  /// The returned [EventClient] will have its `id` field set.
  Future<EventClient> insertRow(
    _is.DatabaseSession session,
    EventClient row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EventClient>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EventClient]s in the list and returns the resulting rows.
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
  /// The returned [EventClient]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventClient>> upsert(
    _is.DatabaseSession session,
    List<EventClient> rows, {
    required _is.ColumnSelections<EventClientTable> conflictColumns,
    _is.ColumnSelections<EventClientTable>? updateColumns,
    _is.WhereExpressionBuilder<EventClientTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EventClient>(
      rows,
      conflictColumns: conflictColumns(EventClient.t),
      updateColumns: updateColumns?.call(EventClient.t),
      updateWhere: updateWhere?.call(EventClient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EventClient] and returns the resulting row.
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
  /// The returned [EventClient] will have its `id` field set.
  Future<EventClient?> upsertRow(
    _is.DatabaseSession session,
    EventClient row, {
    required _is.ColumnSelections<EventClientTable> conflictColumns,
    _is.ColumnSelections<EventClientTable>? updateColumns,
    _is.WhereExpressionBuilder<EventClientTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EventClient>(
      row,
      conflictColumns: conflictColumns(EventClient.t),
      updateColumns: updateColumns?.call(EventClient.t),
      updateWhere: updateWhere?.call(EventClient.t),
      transaction: transaction,
    );
  }

  /// Updates all [EventClient]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventClient>> update(
    _is.DatabaseSession session,
    List<EventClient> rows, {
    _is.ColumnSelections<EventClientTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EventClient>(
      rows,
      columns: columns?.call(EventClient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EventClient]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EventClient> updateRow(
    _is.DatabaseSession session,
    EventClient row, {
    _is.ColumnSelections<EventClientTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EventClient>(
      row,
      columns: columns?.call(EventClient.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EventClient] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EventClient?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EventClientUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EventClient>(
      id,
      columnValues: columnValues(EventClient.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EventClient]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EventClient>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EventClientUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EventClientTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EventClient>(
      columnValues: columnValues(EventClient.t.updateTable),
      where: where(EventClient.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EventClient]s in the list and returns the deleted rows.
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
  Future<List<EventClient>> delete(
    _is.DatabaseSession session,
    List<EventClient> rows, {
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EventClient>(
      rows,
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EventClient].
  Future<EventClient> deleteRow(
    _is.DatabaseSession session,
    EventClient row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EventClient>(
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
  Future<List<EventClient>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventClientTable> where,
    _is.OrderByBuilder<EventClientTable>? orderBy,
    _is.OrderByListBuilder<EventClientTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EventClient>(
      where: where(EventClient.t),
      orderBy: orderBy?.call(EventClient.t),
      orderByList: orderByList?.call(EventClient.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EventClientTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EventClient>(
      where: where?.call(EventClient.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EventClient] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EventClientTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EventClient>(
      where: where(EventClient.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class EventClientAttachRowRepository {
  const EventClientAttachRowRepository._();

  /// Creates a relation between the given [EventClient] and [Tenant]
  /// by setting the [EventClient]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    EventClient eventClient,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (eventClient.id == null) {
      throw ArgumentError.notNull('eventClient.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $eventClient = eventClient.copyWith(tenantId: tenant.id);
    await session.db.updateRow<EventClient>(
      $eventClient,
      columns: [EventClient.t.tenantId],
      transaction: transaction,
    );
  }
}
