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
import '../guests/guest.dart' as _inwk3jth;
import '../tenants/tenant.dart' as _ieya62zs;

/// Entrada de un invitado al evento (puede ser parcial: varias entradas).
abstract class GuestCheckin
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  GuestCheckin._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.guestId,
    this.guest,
    required this.eventId,
    required this.people,
    this.scannedByUserId,
    DateTime? scannedAt,
  }) : scannedAt = scannedAt ?? DateTime.now();

  factory GuestCheckin({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue guestId,
    _inwk3jth.Guest? guest,
    required _is.UuidValue eventId,
    required int people,
    _is.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  }) = _GuestCheckinImpl;

  factory GuestCheckin.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestCheckin(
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
      guestId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['guestId'],
      ),
      guest: jsonSerialization['guest'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_inwk3jth.Guest>(
              jsonSerialization['guest'],
            ),
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      people: jsonSerialization['people'] as int,
      scannedByUserId: jsonSerialization['scannedByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['scannedByUserId'],
            ),
      scannedAt: jsonSerialization['scannedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['scannedAt']),
    );
  }

  static final t = GuestCheckinTable();

  static const db = GuestCheckinRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue guestId;

  _inwk3jth.Guest? guest;

  _is.UuidValue eventId;

  int people;

  _is.UuidValue? scannedByUserId;

  DateTime scannedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [GuestCheckin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuestCheckin copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? guestId,
    _inwk3jth.Guest? guest,
    _is.UuidValue? eventId,
    int? people,
    _is.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestCheckin',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'guestId': guestId.toJson(),
      if (guest != null) 'guest': guest?.toJson(),
      'eventId': eventId.toJson(),
      'people': people,
      if (scannedByUserId != null) 'scannedByUserId': scannedByUserId?.toJson(),
      'scannedAt': scannedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestCheckin',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'guestId': guestId.toJson(),
      if (guest != null) 'guest': guest?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      'people': people,
      if (scannedByUserId != null) 'scannedByUserId': scannedByUserId?.toJson(),
      'scannedAt': scannedAt.toJson(),
    };
  }

  static GuestCheckinInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inwk3jth.GuestInclude? guest,
  }) {
    return GuestCheckinInclude._(
      tenant: tenant,
      guest: guest,
    );
  }

  static GuestCheckinIncludeList includeList({
    _is.WhereExpressionBuilder<GuestCheckinTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    GuestCheckinInclude? include,
  }) {
    return GuestCheckinIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestCheckinImpl extends GuestCheckin {
  _GuestCheckinImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue guestId,
    _inwk3jth.Guest? guest,
    required _is.UuidValue eventId,
    required int people,
    _is.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         guestId: guestId,
         guest: guest,
         eventId: eventId,
         people: people,
         scannedByUserId: scannedByUserId,
         scannedAt: scannedAt,
       );

  /// Returns a shallow copy of this [GuestCheckin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuestCheckin copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? guestId,
    Object? guest = _Undefined,
    _is.UuidValue? eventId,
    int? people,
    Object? scannedByUserId = _Undefined,
    DateTime? scannedAt,
  }) {
    return GuestCheckin(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      guestId: guestId ?? this.guestId,
      guest: guest is _inwk3jth.Guest? ? guest : this.guest?.copyWith(),
      eventId: eventId ?? this.eventId,
      people: people ?? this.people,
      scannedByUserId: scannedByUserId is _is.UuidValue?
          ? scannedByUserId
          : this.scannedByUserId,
      scannedAt: scannedAt ?? this.scannedAt,
    );
  }
}

class GuestCheckinUpdateTable extends _is.UpdateTable<GuestCheckinTable> {
  GuestCheckinUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> guestId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.guestId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<int, int> people(int value) => _is.ColumnValue(
    table.people,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> scannedByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.scannedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scannedAt(DateTime value) =>
      _is.ColumnValue(
        table.scannedAt,
        value,
      );
}

class GuestCheckinTable extends _is.Table<_is.UuidValue?> {
  GuestCheckinTable({super.tableRelation}) : super(tableName: 'guest_checkin') {
    updateTable = GuestCheckinUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    guestId = _is.ColumnUuid(
      'guestId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    people = _is.ColumnInt(
      'people',
      this,
    );
    scannedByUserId = _is.ColumnUuid(
      'scannedByUserId',
      this,
    );
    scannedAt = _is.ColumnDateTime(
      'scannedAt',
      this,
      hasDefault: true,
    );
  }

  late final GuestCheckinUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid guestId;

  _inwk3jth.GuestTable? _guest;

  late final _is.ColumnUuid eventId;

  late final _is.ColumnInt people;

  late final _is.ColumnUuid scannedByUserId;

  late final _is.ColumnDateTime scannedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: GuestCheckin.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _inwk3jth.GuestTable get guest {
    if (_guest != null) return _guest!;
    _guest = _is.createRelationTable(
      relationFieldName: 'guest',
      field: GuestCheckin.t.guestId,
      foreignField: _inwk3jth.Guest.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _inwk3jth.GuestTable(tableRelation: foreignTableRelation),
    );
    return _guest!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    guestId,
    eventId,
    people,
    scannedByUserId,
    scannedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'guest') {
      return guest;
    }
    return null;
  }
}

class GuestCheckinInclude extends _is.IncludeObject {
  GuestCheckinInclude._({
    _ieya62zs.TenantInclude? tenant,
    _inwk3jth.GuestInclude? guest,
  }) {
    _tenant = tenant;
    _guest = guest;
  }

  _ieya62zs.TenantInclude? _tenant;

  _inwk3jth.GuestInclude? _guest;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'guest': _guest,
  };

  @override
  _is.Table<_is.UuidValue?> get table => GuestCheckin.t;
}

class GuestCheckinIncludeList extends _is.IncludeList {
  GuestCheckinIncludeList._({
    _is.WhereExpressionBuilder<GuestCheckinTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuestCheckin.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => GuestCheckin.t;
}

class GuestCheckinRepository {
  const GuestCheckinRepository._();

  final attachRow = const GuestCheckinAttachRowRepository._();

  /// Returns a list of [GuestCheckin]s matching the given query parameters.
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
  Future<List<GuestCheckin>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestCheckinTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    _is.Transaction? transaction,
    GuestCheckinInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuestCheckin>(
      where: where?.call(GuestCheckin.t),
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [GuestCheckin] matching the given query parameters.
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
  Future<GuestCheckin?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestCheckinTable>? where,
    int? offset,
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    _is.Transaction? transaction,
    GuestCheckinInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuestCheckin>(
      where: where?.call(GuestCheckin.t),
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuestCheckin] by its [id] or null if no such row exists.
  Future<GuestCheckin?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    GuestCheckinInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuestCheckin>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuestCheckin]s in the list and returns the inserted rows.
  ///
  /// The returned [GuestCheckin]s will have their `id` fields set.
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
  Future<List<GuestCheckin>> insert(
    _is.DatabaseSession session,
    List<GuestCheckin> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuestCheckin>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuestCheckin] and returns the inserted row.
  ///
  /// The returned [GuestCheckin] will have its `id` field set.
  Future<GuestCheckin> insertRow(
    _is.DatabaseSession session,
    GuestCheckin row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuestCheckin>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuestCheckin]s in the list and returns the resulting rows.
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
  /// The returned [GuestCheckin]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestCheckin>> upsert(
    _is.DatabaseSession session,
    List<GuestCheckin> rows, {
    required _is.ColumnSelections<GuestCheckinTable> conflictColumns,
    _is.ColumnSelections<GuestCheckinTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestCheckinTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuestCheckin>(
      rows,
      conflictColumns: conflictColumns(GuestCheckin.t),
      updateColumns: updateColumns?.call(GuestCheckin.t),
      updateWhere: updateWhere?.call(GuestCheckin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuestCheckin] and returns the resulting row.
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
  /// The returned [GuestCheckin] will have its `id` field set.
  Future<GuestCheckin?> upsertRow(
    _is.DatabaseSession session,
    GuestCheckin row, {
    required _is.ColumnSelections<GuestCheckinTable> conflictColumns,
    _is.ColumnSelections<GuestCheckinTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestCheckinTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuestCheckin>(
      row,
      conflictColumns: conflictColumns(GuestCheckin.t),
      updateColumns: updateColumns?.call(GuestCheckin.t),
      updateWhere: updateWhere?.call(GuestCheckin.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuestCheckin]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestCheckin>> update(
    _is.DatabaseSession session,
    List<GuestCheckin> rows, {
    _is.ColumnSelections<GuestCheckinTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuestCheckin>(
      rows,
      columns: columns?.call(GuestCheckin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuestCheckin]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuestCheckin> updateRow(
    _is.DatabaseSession session,
    GuestCheckin row, {
    _is.ColumnSelections<GuestCheckinTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuestCheckin>(
      row,
      columns: columns?.call(GuestCheckin.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuestCheckin] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuestCheckin?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<GuestCheckinUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuestCheckin>(
      id,
      columnValues: columnValues(GuestCheckin.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuestCheckin]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestCheckin>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuestCheckinUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GuestCheckinTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuestCheckin>(
      columnValues: columnValues(GuestCheckin.t.updateTable),
      where: where(GuestCheckin.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuestCheckin]s in the list and returns the deleted rows.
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
  Future<List<GuestCheckin>> delete(
    _is.DatabaseSession session,
    List<GuestCheckin> rows, {
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuestCheckin>(
      rows,
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuestCheckin].
  Future<GuestCheckin> deleteRow(
    _is.DatabaseSession session,
    GuestCheckin row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuestCheckin>(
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
  Future<List<GuestCheckin>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestCheckinTable> where,
    _is.OrderByBuilder<GuestCheckinTable>? orderBy,
    _is.OrderByListBuilder<GuestCheckinTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuestCheckin>(
      where: where(GuestCheckin.t),
      orderBy: orderBy?.call(GuestCheckin.t),
      orderByList: orderByList?.call(GuestCheckin.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestCheckinTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuestCheckin>(
      where: where?.call(GuestCheckin.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuestCheckin] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestCheckinTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuestCheckin>(
      where: where(GuestCheckin.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class GuestCheckinAttachRowRepository {
  const GuestCheckinAttachRowRepository._();

  /// Creates a relation between the given [GuestCheckin] and [Tenant]
  /// by setting the [GuestCheckin]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    GuestCheckin guestCheckin,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (guestCheckin.id == null) {
      throw ArgumentError.notNull('guestCheckin.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $guestCheckin = guestCheckin.copyWith(tenantId: tenant.id);
    await session.db.updateRow<GuestCheckin>(
      $guestCheckin,
      columns: [GuestCheckin.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [GuestCheckin] and [Guest]
  /// by setting the [GuestCheckin]'s foreign key `guestId` to refer to the [Guest].
  Future<void> guest(
    _is.DatabaseSession session,
    GuestCheckin guestCheckin,
    _inwk3jth.Guest guest, {
    _is.Transaction? transaction,
  }) async {
    if (guestCheckin.id == null) {
      throw ArgumentError.notNull('guestCheckin.id');
    }
    if (guest.id == null) {
      throw ArgumentError.notNull('guest.id');
    }

    var $guestCheckin = guestCheckin.copyWith(guestId: guest.id);
    await session.db.updateRow<GuestCheckin>(
      $guestCheckin,
      columns: [GuestCheckin.t.guestId],
      transaction: transaction,
    );
  }
}
