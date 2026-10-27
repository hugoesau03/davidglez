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
import '../whatsapp/estado_mensaje.dart' as _iqrg198a;

/// Mensaje de WhatsApp en la cola de salida. Nunca se envia dentro de la
/// peticion del usuario: la cola lo procesa y reintenta (CLAUDE.md principio 7).
abstract class WhatsappMessage
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  WhatsappMessage._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.guestId,
    this.eventId,
    required this.toPhone,
    required this.template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    this.providerMessageId,
    int? attempts,
    this.lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : params = params ?? '[]',
       status = status ?? _iqrg198a.EstadoMensaje.encolado,
       attempts = attempts ?? 0,
       nextAttemptAt = nextAttemptAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory WhatsappMessage({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? guestId,
    _is.UuidValue? eventId,
    required String toPhone,
    required String template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _WhatsappMessageImpl;

  factory WhatsappMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return WhatsappMessage(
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
      guestId: jsonSerialization['guestId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['guestId']),
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
      toPhone: jsonSerialization['toPhone'] as String,
      template: jsonSerialization['template'] as String,
      params: jsonSerialization['params'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _iqrg198a.EstadoMensaje.fromJson(
              (jsonSerialization['status'] as String),
            ),
      providerMessageId: jsonSerialization['providerMessageId'] as String?,
      attempts: jsonSerialization['attempts'] as int?,
      lastError: jsonSerialization['lastError'] as String?,
      nextAttemptAt: jsonSerialization['nextAttemptAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextAttemptAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = WhatsappMessageTable();

  static const db = WhatsappMessageRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue? guestId;

  _is.UuidValue? eventId;

  /// E.164.
  String toPhone;

  /// Plantilla aprobada por Meta.
  String template;

  /// JSON con los parametros de la plantilla.
  String params;

  _iqrg198a.EstadoMensaje status;

  /// Id del mensaje en Meta (idempotencia de los webhooks).
  String? providerMessageId;

  int attempts;

  String? lastError;

  DateTime nextAttemptAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [WhatsappMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WhatsappMessage copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? guestId,
    _is.UuidValue? eventId,
    String? toPhone,
    String? template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WhatsappMessage',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (guestId != null) 'guestId': guestId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'toPhone': toPhone,
      'template': template,
      'params': params,
      'status': status.toJson(),
      if (providerMessageId != null) 'providerMessageId': providerMessageId,
      'attempts': attempts,
      if (lastError != null) 'lastError': lastError,
      'nextAttemptAt': nextAttemptAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WhatsappMessage',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (guestId != null) 'guestId': guestId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
      'toPhone': toPhone,
      'template': template,
      'params': params,
      'status': status.toJson(),
      if (providerMessageId != null) 'providerMessageId': providerMessageId,
      'attempts': attempts,
      if (lastError != null) 'lastError': lastError,
      'nextAttemptAt': nextAttemptAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static WhatsappMessageInclude include({_ieya62zs.TenantInclude? tenant}) {
    return WhatsappMessageInclude._(tenant: tenant);
  }

  static WhatsappMessageIncludeList includeList({
    _is.WhereExpressionBuilder<WhatsappMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    WhatsappMessageInclude? include,
  }) {
    return WhatsappMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WhatsappMessageImpl extends WhatsappMessage {
  _WhatsappMessageImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? guestId,
    _is.UuidValue? eventId,
    required String toPhone,
    required String template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    String? providerMessageId,
    int? attempts,
    String? lastError,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         guestId: guestId,
         eventId: eventId,
         toPhone: toPhone,
         template: template,
         params: params,
         status: status,
         providerMessageId: providerMessageId,
         attempts: attempts,
         lastError: lastError,
         nextAttemptAt: nextAttemptAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [WhatsappMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WhatsappMessage copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? guestId = _Undefined,
    Object? eventId = _Undefined,
    String? toPhone,
    String? template,
    String? params,
    _iqrg198a.EstadoMensaje? status,
    Object? providerMessageId = _Undefined,
    int? attempts,
    Object? lastError = _Undefined,
    DateTime? nextAttemptAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WhatsappMessage(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      guestId: guestId is _is.UuidValue? ? guestId : this.guestId,
      eventId: eventId is _is.UuidValue? ? eventId : this.eventId,
      toPhone: toPhone ?? this.toPhone,
      template: template ?? this.template,
      params: params ?? this.params,
      status: status ?? this.status,
      providerMessageId: providerMessageId is String?
          ? providerMessageId
          : this.providerMessageId,
      attempts: attempts ?? this.attempts,
      lastError: lastError is String? ? lastError : this.lastError,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class WhatsappMessageUpdateTable extends _is.UpdateTable<WhatsappMessageTable> {
  WhatsappMessageUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> guestId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.guestId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> eventId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.eventId,
        value,
      );

  _is.ColumnValue<String, String> toPhone(String value) => _is.ColumnValue(
    table.toPhone,
    value,
  );

  _is.ColumnValue<String, String> template(String value) => _is.ColumnValue(
    table.template,
    value,
  );

  _is.ColumnValue<String, String> params(String value) => _is.ColumnValue(
    table.params,
    value,
  );

  _is.ColumnValue<_iqrg198a.EstadoMensaje, _iqrg198a.EstadoMensaje> status(
    _iqrg198a.EstadoMensaje value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> providerMessageId(String? value) =>
      _is.ColumnValue(
        table.providerMessageId,
        value,
      );

  _is.ColumnValue<int, int> attempts(int value) => _is.ColumnValue(
    table.attempts,
    value,
  );

  _is.ColumnValue<String, String> lastError(String? value) => _is.ColumnValue(
    table.lastError,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> nextAttemptAt(DateTime value) =>
      _is.ColumnValue(
        table.nextAttemptAt,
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

class WhatsappMessageTable extends _is.Table<_is.UuidValue?> {
  WhatsappMessageTable({super.tableRelation})
    : super(tableName: 'whatsapp_message') {
    updateTable = WhatsappMessageUpdateTable(this);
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
    toPhone = _is.ColumnString(
      'toPhone',
      this,
    );
    template = _is.ColumnString(
      'template',
      this,
    );
    params = _is.ColumnString(
      'params',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    providerMessageId = _is.ColumnString(
      'providerMessageId',
      this,
    );
    attempts = _is.ColumnInt(
      'attempts',
      this,
      hasDefault: true,
    );
    lastError = _is.ColumnString(
      'lastError',
      this,
    );
    nextAttemptAt = _is.ColumnDateTime(
      'nextAttemptAt',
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

  late final WhatsappMessageUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid guestId;

  late final _is.ColumnUuid eventId;

  /// E.164.
  late final _is.ColumnString toPhone;

  /// Plantilla aprobada por Meta.
  late final _is.ColumnString template;

  /// JSON con los parametros de la plantilla.
  late final _is.ColumnString params;

  late final _is.ColumnEnum<_iqrg198a.EstadoMensaje> status;

  /// Id del mensaje en Meta (idempotencia de los webhooks).
  late final _is.ColumnString providerMessageId;

  late final _is.ColumnInt attempts;

  late final _is.ColumnString lastError;

  late final _is.ColumnDateTime nextAttemptAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: WhatsappMessage.t.tenantId,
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
    guestId,
    eventId,
    toPhone,
    template,
    params,
    status,
    providerMessageId,
    attempts,
    lastError,
    nextAttemptAt,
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

class WhatsappMessageInclude extends _is.IncludeObject {
  WhatsappMessageInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => WhatsappMessage.t;
}

class WhatsappMessageIncludeList extends _is.IncludeList {
  WhatsappMessageIncludeList._({
    _is.WhereExpressionBuilder<WhatsappMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WhatsappMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => WhatsappMessage.t;
}

class WhatsappMessageRepository {
  const WhatsappMessageRepository._();

  final attachRow = const WhatsappMessageAttachRowRepository._();

  /// Returns a list of [WhatsappMessage]s matching the given query parameters.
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
  Future<List<WhatsappMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WhatsappMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    _is.Transaction? transaction,
    WhatsappMessageInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WhatsappMessage>(
      where: where?.call(WhatsappMessage.t),
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WhatsappMessage] matching the given query parameters.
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
  Future<WhatsappMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WhatsappMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    _is.Transaction? transaction,
    WhatsappMessageInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WhatsappMessage>(
      where: where?.call(WhatsappMessage.t),
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WhatsappMessage] by its [id] or null if no such row exists.
  Future<WhatsappMessage?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    WhatsappMessageInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WhatsappMessage>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WhatsappMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [WhatsappMessage]s will have their `id` fields set.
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
  Future<List<WhatsappMessage>> insert(
    _is.DatabaseSession session,
    List<WhatsappMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WhatsappMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WhatsappMessage] and returns the inserted row.
  ///
  /// The returned [WhatsappMessage] will have its `id` field set.
  Future<WhatsappMessage> insertRow(
    _is.DatabaseSession session,
    WhatsappMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WhatsappMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [WhatsappMessage]s in the list and returns the resulting rows.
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
  /// The returned [WhatsappMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WhatsappMessage>> upsert(
    _is.DatabaseSession session,
    List<WhatsappMessage> rows, {
    required _is.ColumnSelections<WhatsappMessageTable> conflictColumns,
    _is.ColumnSelections<WhatsappMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<WhatsappMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WhatsappMessage>(
      rows,
      conflictColumns: conflictColumns(WhatsappMessage.t),
      updateColumns: updateColumns?.call(WhatsappMessage.t),
      updateWhere: updateWhere?.call(WhatsappMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WhatsappMessage] and returns the resulting row.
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
  /// The returned [WhatsappMessage] will have its `id` field set.
  Future<WhatsappMessage?> upsertRow(
    _is.DatabaseSession session,
    WhatsappMessage row, {
    required _is.ColumnSelections<WhatsappMessageTable> conflictColumns,
    _is.ColumnSelections<WhatsappMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<WhatsappMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WhatsappMessage>(
      row,
      conflictColumns: conflictColumns(WhatsappMessage.t),
      updateColumns: updateColumns?.call(WhatsappMessage.t),
      updateWhere: updateWhere?.call(WhatsappMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [WhatsappMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WhatsappMessage>> update(
    _is.DatabaseSession session,
    List<WhatsappMessage> rows, {
    _is.ColumnSelections<WhatsappMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WhatsappMessage>(
      rows,
      columns: columns?.call(WhatsappMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WhatsappMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WhatsappMessage> updateRow(
    _is.DatabaseSession session,
    WhatsappMessage row, {
    _is.ColumnSelections<WhatsappMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WhatsappMessage>(
      row,
      columns: columns?.call(WhatsappMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WhatsappMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WhatsappMessage?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<WhatsappMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WhatsappMessage>(
      id,
      columnValues: columnValues(WhatsappMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WhatsappMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WhatsappMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WhatsappMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<WhatsappMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WhatsappMessage>(
      columnValues: columnValues(WhatsappMessage.t.updateTable),
      where: where(WhatsappMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WhatsappMessage]s in the list and returns the deleted rows.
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
  Future<List<WhatsappMessage>> delete(
    _is.DatabaseSession session,
    List<WhatsappMessage> rows, {
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WhatsappMessage>(
      rows,
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WhatsappMessage].
  Future<WhatsappMessage> deleteRow(
    _is.DatabaseSession session,
    WhatsappMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WhatsappMessage>(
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
  Future<List<WhatsappMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WhatsappMessageTable> where,
    _is.OrderByBuilder<WhatsappMessageTable>? orderBy,
    _is.OrderByListBuilder<WhatsappMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WhatsappMessage>(
      where: where(WhatsappMessage.t),
      orderBy: orderBy?.call(WhatsappMessage.t),
      orderByList: orderByList?.call(WhatsappMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WhatsappMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WhatsappMessage>(
      where: where?.call(WhatsappMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WhatsappMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WhatsappMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WhatsappMessage>(
      where: where(WhatsappMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class WhatsappMessageAttachRowRepository {
  const WhatsappMessageAttachRowRepository._();

  /// Creates a relation between the given [WhatsappMessage] and [Tenant]
  /// by setting the [WhatsappMessage]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    WhatsappMessage whatsappMessage,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (whatsappMessage.id == null) {
      throw ArgumentError.notNull('whatsappMessage.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $whatsappMessage = whatsappMessage.copyWith(tenantId: tenant.id);
    await session.db.updateRow<WhatsappMessage>(
      $whatsappMessage,
      columns: [WhatsappMessage.t.tenantId],
      transaction: transaction,
    );
  }
}
