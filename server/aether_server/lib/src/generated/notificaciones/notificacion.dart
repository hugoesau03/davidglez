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

/// Aviso para una persona del equipo (campana del panel). Se crea una fila
/// por destinatario: cada quien la lee a su tiempo.
abstract class Notificacion
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Notificacion._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.userId,
    this.eventId,
    required this.kind,
    required this.title,
    required this.body,
    this.dedupeKey,
    this.readAt,
    this.pushedAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Notificacion({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue userId,
    _is.UuidValue? eventId,
    required String kind,
    required String title,
    required String body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  }) = _NotificacionImpl;

  factory Notificacion.fromJson(Map<String, dynamic> jsonSerialization) {
    return Notificacion(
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
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      kind: jsonSerialization['kind'] as String,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      dedupeKey: jsonSerialization['dedupeKey'] as String?,
      readAt: jsonSerialization['readAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['readAt']),
      pushedAt: jsonSerialization['pushedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['pushedAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = NotificacionTable();

  static const db = NotificacionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue userId;

  /// Evento al que lleva al tocarla (opcional).
  _is.UuidValue? eventId;

  /// nuevo_prospecto, cambio_cliente, cotizacion_aceptada,
  /// cotizacion_rechazada, cita_confirmada, cita_reagendar, invitado_rsvp,
  /// pago_vencido.
  String kind;

  String title;

  String body;

  /// Evita repetir el mismo aviso a la misma persona (p. ej. un pago vencido).
  String? dedupeKey;

  DateTime? readAt;

  /// Cuándo se mandó al celular; nulo = pendiente o sin push configurado.
  DateTime? pushedAt;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Notificacion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Notificacion copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? userId,
    _is.UuidValue? eventId,
    String? kind,
    String? title,
    String? body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Notificacion',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'userId': userId.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'kind': kind,
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      if (readAt != null) 'readAt': readAt?.toJson(),
      if (pushedAt != null) 'pushedAt': pushedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Notificacion',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'userId': userId.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'kind': kind,
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      if (readAt != null) 'readAt': readAt?.toJson(),
      if (pushedAt != null) 'pushedAt': pushedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static NotificacionInclude include({_ieya62zs.TenantInclude? tenant}) {
    return NotificacionInclude._(tenant: tenant);
  }

  static NotificacionIncludeList includeList({
    _is.WhereExpressionBuilder<NotificacionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    NotificacionInclude? include,
  }) {
    return NotificacionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificacionImpl extends Notificacion {
  _NotificacionImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue userId,
    _is.UuidValue? eventId,
    required String kind,
    required String title,
    required String body,
    String? dedupeKey,
    DateTime? readAt,
    DateTime? pushedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         userId: userId,
         eventId: eventId,
         kind: kind,
         title: title,
         body: body,
         dedupeKey: dedupeKey,
         readAt: readAt,
         pushedAt: pushedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Notificacion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Notificacion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? userId,
    Object? eventId = _Undefined,
    String? kind,
    String? title,
    String? body,
    Object? dedupeKey = _Undefined,
    Object? readAt = _Undefined,
    Object? pushedAt = _Undefined,
    DateTime? createdAt,
  }) {
    return Notificacion(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      userId: userId ?? this.userId,
      eventId: eventId is _is.UuidValue? ? eventId : this.eventId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      dedupeKey: dedupeKey is String? ? dedupeKey : this.dedupeKey,
      readAt: readAt is DateTime? ? readAt : this.readAt,
      pushedAt: pushedAt is DateTime? ? pushedAt : this.pushedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class NotificacionUpdateTable extends _is.UpdateTable<NotificacionTable> {
  NotificacionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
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

  _is.ColumnValue<String, String> dedupeKey(String? value) => _is.ColumnValue(
    table.dedupeKey,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> readAt(DateTime? value) =>
      _is.ColumnValue(
        table.readAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> pushedAt(DateTime? value) =>
      _is.ColumnValue(
        table.pushedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class NotificacionTable extends _is.Table<_is.UuidValue?> {
  NotificacionTable({super.tableRelation}) : super(tableName: 'notificacion') {
    updateTable = NotificacionUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    kind = _is.ColumnString(
      'kind',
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
    dedupeKey = _is.ColumnString(
      'dedupeKey',
      this,
    );
    readAt = _is.ColumnDateTime(
      'readAt',
      this,
    );
    pushedAt = _is.ColumnDateTime(
      'pushedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final NotificacionUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid userId;

  /// Evento al que lleva al tocarla (opcional).
  late final _is.ColumnUuid eventId;

  /// nuevo_prospecto, cambio_cliente, cotizacion_aceptada,
  /// cotizacion_rechazada, cita_confirmada, cita_reagendar, invitado_rsvp,
  /// pago_vencido.
  late final _is.ColumnString kind;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  /// Evita repetir el mismo aviso a la misma persona (p. ej. un pago vencido).
  late final _is.ColumnString dedupeKey;

  late final _is.ColumnDateTime readAt;

  /// Cuándo se mandó al celular; nulo = pendiente o sin push configurado.
  late final _is.ColumnDateTime pushedAt;

  late final _is.ColumnDateTime createdAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Notificacion.t.tenantId,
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
    userId,
    eventId,
    kind,
    title,
    body,
    dedupeKey,
    readAt,
    pushedAt,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    return null;
  }
}

class NotificacionInclude extends _is.IncludeObject {
  NotificacionInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => Notificacion.t;
}

class NotificacionIncludeList extends _is.IncludeList {
  NotificacionIncludeList._({
    _is.WhereExpressionBuilder<NotificacionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Notificacion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Notificacion.t;
}

class NotificacionRepository {
  const NotificacionRepository._();

  final attachRow = const NotificacionAttachRowRepository._();

  /// Returns a list of [Notificacion]s matching the given query parameters.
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
  Future<List<Notificacion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificacionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    _is.Transaction? transaction,
    NotificacionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Notificacion>(
      where: where?.call(Notificacion.t),
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Notificacion] matching the given query parameters.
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
  Future<Notificacion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificacionTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    _is.Transaction? transaction,
    NotificacionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Notificacion>(
      where: where?.call(Notificacion.t),
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Notificacion] by its [id] or null if no such row exists.
  Future<Notificacion?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    NotificacionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Notificacion>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Notificacion]s in the list and returns the inserted rows.
  ///
  /// The returned [Notificacion]s will have their `id` fields set.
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
  Future<List<Notificacion>> insert(
    _is.DatabaseSession session,
    List<Notificacion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Notificacion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Notificacion] and returns the inserted row.
  ///
  /// The returned [Notificacion] will have its `id` field set.
  Future<Notificacion> insertRow(
    _is.DatabaseSession session,
    Notificacion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Notificacion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Notificacion]s in the list and returns the resulting rows.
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
  /// The returned [Notificacion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Notificacion>> upsert(
    _is.DatabaseSession session,
    List<Notificacion> rows, {
    required _is.ColumnSelections<NotificacionTable> conflictColumns,
    _is.ColumnSelections<NotificacionTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificacionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Notificacion>(
      rows,
      conflictColumns: conflictColumns(Notificacion.t),
      updateColumns: updateColumns?.call(Notificacion.t),
      updateWhere: updateWhere?.call(Notificacion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Notificacion] and returns the resulting row.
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
  /// The returned [Notificacion] will have its `id` field set.
  Future<Notificacion?> upsertRow(
    _is.DatabaseSession session,
    Notificacion row, {
    required _is.ColumnSelections<NotificacionTable> conflictColumns,
    _is.ColumnSelections<NotificacionTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificacionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Notificacion>(
      row,
      conflictColumns: conflictColumns(Notificacion.t),
      updateColumns: updateColumns?.call(Notificacion.t),
      updateWhere: updateWhere?.call(Notificacion.t),
      transaction: transaction,
    );
  }

  /// Updates all [Notificacion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Notificacion>> update(
    _is.DatabaseSession session,
    List<Notificacion> rows, {
    _is.ColumnSelections<NotificacionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Notificacion>(
      rows,
      columns: columns?.call(Notificacion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Notificacion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Notificacion> updateRow(
    _is.DatabaseSession session,
    Notificacion row, {
    _is.ColumnSelections<NotificacionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Notificacion>(
      row,
      columns: columns?.call(Notificacion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Notificacion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Notificacion?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<NotificacionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Notificacion>(
      id,
      columnValues: columnValues(Notificacion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Notificacion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Notificacion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificacionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NotificacionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Notificacion>(
      columnValues: columnValues(Notificacion.t.updateTable),
      where: where(Notificacion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Notificacion]s in the list and returns the deleted rows.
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
  Future<List<Notificacion>> delete(
    _is.DatabaseSession session,
    List<Notificacion> rows, {
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Notificacion>(
      rows,
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Notificacion].
  Future<Notificacion> deleteRow(
    _is.DatabaseSession session,
    Notificacion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Notificacion>(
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
  Future<List<Notificacion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificacionTable> where,
    _is.OrderByBuilder<NotificacionTable>? orderBy,
    _is.OrderByListBuilder<NotificacionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Notificacion>(
      where: where(Notificacion.t),
      orderBy: orderBy?.call(Notificacion.t),
      orderByList: orderByList?.call(Notificacion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificacionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Notificacion>(
      where: where?.call(Notificacion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Notificacion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificacionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Notificacion>(
      where: where(Notificacion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class NotificacionAttachRowRepository {
  const NotificacionAttachRowRepository._();

  /// Creates a relation between the given [Notificacion] and [Tenant]
  /// by setting the [Notificacion]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Notificacion notificacion,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (notificacion.id == null) {
      throw ArgumentError.notNull('notificacion.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $notificacion = notificacion.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Notificacion>(
      $notificacion,
      columns: [Notificacion.t.tenantId],
      transaction: transaction,
    );
  }
}
