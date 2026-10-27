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

/// Aviso que el planeador publica en el portal de un evento. Ver CLAUDE.md
/// secciones 7 y 11.
abstract class Announcement
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Announcement._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.title,
    required this.body,
    this.createdByUserId,
    this.readByClientAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Announcement({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    required String body,
    _is.UuidValue? createdByUserId,
    DateTime? readByClientAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AnnouncementImpl;

  factory Announcement.fromJson(Map<String, dynamic> jsonSerialization) {
    return Announcement(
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
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      createdByUserId: jsonSerialization['createdByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['createdByUserId'],
            ),
      readByClientAt: jsonSerialization['readByClientAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['readByClientAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AnnouncementTable();

  static const db = AnnouncementRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  String title;

  String body;

  _is.UuidValue? createdByUserId;

  /// Cuando el cliente lo abrió en su portal; nulo = sin leer.
  DateTime? readByClientAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Announcement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Announcement copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? title,
    String? body,
    _is.UuidValue? createdByUserId,
    DateTime? readByClientAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Announcement',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'title': title,
      'body': body,
      if (createdByUserId != null) 'createdByUserId': createdByUserId?.toJson(),
      if (readByClientAt != null) 'readByClientAt': readByClientAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Announcement',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'title': title,
      'body': body,
      if (createdByUserId != null) 'createdByUserId': createdByUserId?.toJson(),
      if (readByClientAt != null) 'readByClientAt': readByClientAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AnnouncementInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return AnnouncementInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static AnnouncementIncludeList includeList({
    _is.WhereExpressionBuilder<AnnouncementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    AnnouncementInclude? include,
  }) {
    return AnnouncementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AnnouncementImpl extends Announcement {
  _AnnouncementImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    required String body,
    _is.UuidValue? createdByUserId,
    DateTime? readByClientAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         title: title,
         body: body,
         createdByUserId: createdByUserId,
         readByClientAt: readByClientAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Announcement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Announcement copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    String? title,
    String? body,
    Object? createdByUserId = _Undefined,
    Object? readByClientAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Announcement(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      title: title ?? this.title,
      body: body ?? this.body,
      createdByUserId: createdByUserId is _is.UuidValue?
          ? createdByUserId
          : this.createdByUserId,
      readByClientAt: readByClientAt is DateTime?
          ? readByClientAt
          : this.readByClientAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AnnouncementUpdateTable extends _is.UpdateTable<AnnouncementTable> {
  AnnouncementUpdateTable(super.table);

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

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> createdByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.createdByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> readByClientAt(DateTime? value) =>
      _is.ColumnValue(
        table.readByClientAt,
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

class AnnouncementTable extends _is.Table<_is.UuidValue?> {
  AnnouncementTable({super.tableRelation}) : super(tableName: 'announcement') {
    updateTable = AnnouncementUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    createdByUserId = _is.ColumnUuid(
      'createdByUserId',
      this,
    );
    readByClientAt = _is.ColumnDateTime(
      'readByClientAt',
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

  late final AnnouncementUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnUuid createdByUserId;

  /// Cuando el cliente lo abrió en su portal; nulo = sin leer.
  late final _is.ColumnDateTime readByClientAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Announcement.t.tenantId,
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
      field: Announcement.t.eventId,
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
    title,
    body,
    createdByUserId,
    readByClientAt,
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

class AnnouncementInclude extends _is.IncludeObject {
  AnnouncementInclude._({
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
  _is.Table<_is.UuidValue?> get table => Announcement.t;
}

class AnnouncementIncludeList extends _is.IncludeList {
  AnnouncementIncludeList._({
    _is.WhereExpressionBuilder<AnnouncementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Announcement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Announcement.t;
}

class AnnouncementRepository {
  const AnnouncementRepository._();

  final attachRow = const AnnouncementAttachRowRepository._();

  /// Returns a list of [Announcement]s matching the given query parameters.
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
  Future<List<Announcement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnnouncementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    _is.Transaction? transaction,
    AnnouncementInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Announcement>(
      where: where?.call(Announcement.t),
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Announcement] matching the given query parameters.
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
  Future<Announcement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnnouncementTable>? where,
    int? offset,
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    _is.Transaction? transaction,
    AnnouncementInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Announcement>(
      where: where?.call(Announcement.t),
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Announcement] by its [id] or null if no such row exists.
  Future<Announcement?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AnnouncementInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Announcement>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Announcement]s in the list and returns the inserted rows.
  ///
  /// The returned [Announcement]s will have their `id` fields set.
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
  Future<List<Announcement>> insert(
    _is.DatabaseSession session,
    List<Announcement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Announcement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Announcement] and returns the inserted row.
  ///
  /// The returned [Announcement] will have its `id` field set.
  Future<Announcement> insertRow(
    _is.DatabaseSession session,
    Announcement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Announcement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Announcement]s in the list and returns the resulting rows.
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
  /// The returned [Announcement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Announcement>> upsert(
    _is.DatabaseSession session,
    List<Announcement> rows, {
    required _is.ColumnSelections<AnnouncementTable> conflictColumns,
    _is.ColumnSelections<AnnouncementTable>? updateColumns,
    _is.WhereExpressionBuilder<AnnouncementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Announcement>(
      rows,
      conflictColumns: conflictColumns(Announcement.t),
      updateColumns: updateColumns?.call(Announcement.t),
      updateWhere: updateWhere?.call(Announcement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Announcement] and returns the resulting row.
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
  /// The returned [Announcement] will have its `id` field set.
  Future<Announcement?> upsertRow(
    _is.DatabaseSession session,
    Announcement row, {
    required _is.ColumnSelections<AnnouncementTable> conflictColumns,
    _is.ColumnSelections<AnnouncementTable>? updateColumns,
    _is.WhereExpressionBuilder<AnnouncementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Announcement>(
      row,
      conflictColumns: conflictColumns(Announcement.t),
      updateColumns: updateColumns?.call(Announcement.t),
      updateWhere: updateWhere?.call(Announcement.t),
      transaction: transaction,
    );
  }

  /// Updates all [Announcement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Announcement>> update(
    _is.DatabaseSession session,
    List<Announcement> rows, {
    _is.ColumnSelections<AnnouncementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Announcement>(
      rows,
      columns: columns?.call(Announcement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Announcement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Announcement> updateRow(
    _is.DatabaseSession session,
    Announcement row, {
    _is.ColumnSelections<AnnouncementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Announcement>(
      row,
      columns: columns?.call(Announcement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Announcement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Announcement?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AnnouncementUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Announcement>(
      id,
      columnValues: columnValues(Announcement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Announcement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Announcement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AnnouncementUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AnnouncementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Announcement>(
      columnValues: columnValues(Announcement.t.updateTable),
      where: where(Announcement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Announcement]s in the list and returns the deleted rows.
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
  Future<List<Announcement>> delete(
    _is.DatabaseSession session,
    List<Announcement> rows, {
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Announcement>(
      rows,
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Announcement].
  Future<Announcement> deleteRow(
    _is.DatabaseSession session,
    Announcement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Announcement>(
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
  Future<List<Announcement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnnouncementTable> where,
    _is.OrderByBuilder<AnnouncementTable>? orderBy,
    _is.OrderByListBuilder<AnnouncementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Announcement>(
      where: where(Announcement.t),
      orderBy: orderBy?.call(Announcement.t),
      orderByList: orderByList?.call(Announcement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnnouncementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Announcement>(
      where: where?.call(Announcement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Announcement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnnouncementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Announcement>(
      where: where(Announcement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AnnouncementAttachRowRepository {
  const AnnouncementAttachRowRepository._();

  /// Creates a relation between the given [Announcement] and [Tenant]
  /// by setting the [Announcement]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Announcement announcement,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (announcement.id == null) {
      throw ArgumentError.notNull('announcement.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $announcement = announcement.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Announcement>(
      $announcement,
      columns: [Announcement.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Announcement] and [Event]
  /// by setting the [Announcement]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    Announcement announcement,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (announcement.id == null) {
      throw ArgumentError.notNull('announcement.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $announcement = announcement.copyWith(eventId: event.id);
    await session.db.updateRow<Announcement>(
      $announcement,
      columns: [Announcement.t.eventId],
      transaction: transaction,
    );
  }
}
