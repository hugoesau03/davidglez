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
import '../cambios/estado_cambio.dart' as _i2cg6ts7;
import '../events/event.dart' as _inam5zsn;
import '../tenants/tenant.dart' as _ieya62zs;

/// Cotización que el cliente propone desde el portal; el planeador la aprueba
/// o rechaza (ver CLAUDE.md sección 6, "Flujo de cambios del cliente").
abstract class QuoteChangeRequest
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteChangeRequest._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.proposal,
    required this.description,
    required this.total,
    this.budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    this.resolvedByUserId,
    this.resolvedAt,
    this.quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i2cg6ts7.EstadoCambio.pendiente,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteChangeRequest({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String proposal,
    required String description,
    required int total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _is.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _is.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteChangeRequestImpl;

  factory QuoteChangeRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteChangeRequest(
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
      proposal: jsonSerialization['proposal'] as String,
      description: jsonSerialization['description'] as String,
      total: jsonSerialization['total'] as int,
      budgetLabels: jsonSerialization['budgetLabels'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['budgetLabels'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _i2cg6ts7.EstadoCambio.fromJson(
              (jsonSerialization['status'] as String),
            ),
      resolvedByUserId: jsonSerialization['resolvedByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['resolvedByUserId'],
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      quoteId: jsonSerialization['quoteId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['quoteId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QuoteChangeRequestTable();

  static const db = QuoteChangeRequestRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  /// Las respuestas propuestas (QuoteCalculationRequest en JSON).
  String proposal;

  /// Resumen legible de lo que eligió el cliente.
  String description;

  /// Total oficial calculado por el servidor al recibirla, en centavos.
  int total;

  Map<String, String>? budgetLabels;

  _i2cg6ts7.EstadoCambio status;

  _is.UuidValue? resolvedByUserId;

  DateTime? resolvedAt;

  /// La cotización creada al aprobar.
  _is.UuidValue? quoteId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteChangeRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteChangeRequest copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? proposal,
    String? description,
    int? total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _is.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _is.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteChangeRequest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'proposal': proposal,
      'description': description,
      'total': total,
      if (budgetLabels != null) 'budgetLabels': budgetLabels?.toJson(),
      'status': status.toJson(),
      if (resolvedByUserId != null)
        'resolvedByUserId': resolvedByUserId?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteChangeRequest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'proposal': proposal,
      'description': description,
      'total': total,
      if (budgetLabels != null) 'budgetLabels': budgetLabels?.toJson(),
      'status': status.toJson(),
      if (resolvedByUserId != null)
        'resolvedByUserId': resolvedByUserId?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteChangeRequestInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
  }) {
    return QuoteChangeRequestInclude._(
      tenant: tenant,
      event: event,
    );
  }

  static QuoteChangeRequestIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    QuoteChangeRequestInclude? include,
  }) {
    return QuoteChangeRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteChangeRequestImpl extends QuoteChangeRequest {
  _QuoteChangeRequestImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    required String proposal,
    required String description,
    required int total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _is.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _is.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         proposal: proposal,
         description: description,
         total: total,
         budgetLabels: budgetLabels,
         status: status,
         resolvedByUserId: resolvedByUserId,
         resolvedAt: resolvedAt,
         quoteId: quoteId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteChangeRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteChangeRequest copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    String? proposal,
    String? description,
    int? total,
    Object? budgetLabels = _Undefined,
    _i2cg6ts7.EstadoCambio? status,
    Object? resolvedByUserId = _Undefined,
    Object? resolvedAt = _Undefined,
    Object? quoteId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteChangeRequest(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      proposal: proposal ?? this.proposal,
      description: description ?? this.description,
      total: total ?? this.total,
      budgetLabels: budgetLabels is Map<String, String>?
          ? budgetLabels
          : this.budgetLabels?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      status: status ?? this.status,
      resolvedByUserId: resolvedByUserId is _is.UuidValue?
          ? resolvedByUserId
          : this.resolvedByUserId,
      resolvedAt: resolvedAt is DateTime? ? resolvedAt : this.resolvedAt,
      quoteId: quoteId is _is.UuidValue? ? quoteId : this.quoteId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteChangeRequestUpdateTable
    extends _is.UpdateTable<QuoteChangeRequestTable> {
  QuoteChangeRequestUpdateTable(super.table);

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

  _is.ColumnValue<String, String> proposal(String value) => _is.ColumnValue(
    table.proposal,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> total(int value) => _is.ColumnValue(
    table.total,
    value,
  );

  _is.ColumnValue<Map<String, String>, Map<String, String>> budgetLabels(
    Map<String, String>? value,
  ) => _is.ColumnValue(
    table.budgetLabels,
    value,
  );

  _is.ColumnValue<_i2cg6ts7.EstadoCambio, _i2cg6ts7.EstadoCambio> status(
    _i2cg6ts7.EstadoCambio value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> resolvedByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.resolvedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> quoteId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.quoteId,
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

class QuoteChangeRequestTable extends _is.Table<_is.UuidValue?> {
  QuoteChangeRequestTable({super.tableRelation})
    : super(tableName: 'quote_change_request') {
    updateTable = QuoteChangeRequestUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    proposal = _is.ColumnString(
      'proposal',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    total = _is.ColumnInt(
      'total',
      this,
    );
    budgetLabels = _is.ColumnSerializable<Map<String, String>>(
      'budgetLabels',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    resolvedByUserId = _is.ColumnUuid(
      'resolvedByUserId',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    quoteId = _is.ColumnUuid(
      'quoteId',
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

  late final QuoteChangeRequestUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  /// Las respuestas propuestas (QuoteCalculationRequest en JSON).
  late final _is.ColumnString proposal;

  /// Resumen legible de lo que eligió el cliente.
  late final _is.ColumnString description;

  /// Total oficial calculado por el servidor al recibirla, en centavos.
  late final _is.ColumnInt total;

  late final _is.ColumnSerializable<Map<String, String>> budgetLabels;

  late final _is.ColumnEnum<_i2cg6ts7.EstadoCambio> status;

  late final _is.ColumnUuid resolvedByUserId;

  late final _is.ColumnDateTime resolvedAt;

  /// La cotización creada al aprobar.
  late final _is.ColumnUuid quoteId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteChangeRequest.t.tenantId,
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
      field: QuoteChangeRequest.t.eventId,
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
    proposal,
    description,
    total,
    budgetLabels,
    status,
    resolvedByUserId,
    resolvedAt,
    quoteId,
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

class QuoteChangeRequestInclude extends _is.IncludeObject {
  QuoteChangeRequestInclude._({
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
  _is.Table<_is.UuidValue?> get table => QuoteChangeRequest.t;
}

class QuoteChangeRequestIncludeList extends _is.IncludeList {
  QuoteChangeRequestIncludeList._({
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteChangeRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteChangeRequest.t;
}

class QuoteChangeRequestRepository {
  const QuoteChangeRequestRepository._();

  final attachRow = const QuoteChangeRequestAttachRowRepository._();

  /// Returns a list of [QuoteChangeRequest]s matching the given query parameters.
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
  Future<List<QuoteChangeRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    _is.Transaction? transaction,
    QuoteChangeRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteChangeRequest>(
      where: where?.call(QuoteChangeRequest.t),
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteChangeRequest] matching the given query parameters.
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
  Future<QuoteChangeRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    _is.Transaction? transaction,
    QuoteChangeRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteChangeRequest>(
      where: where?.call(QuoteChangeRequest.t),
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteChangeRequest] by its [id] or null if no such row exists.
  Future<QuoteChangeRequest?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteChangeRequestInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteChangeRequest>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteChangeRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteChangeRequest]s will have their `id` fields set.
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
  Future<List<QuoteChangeRequest>> insert(
    _is.DatabaseSession session,
    List<QuoteChangeRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteChangeRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteChangeRequest] and returns the inserted row.
  ///
  /// The returned [QuoteChangeRequest] will have its `id` field set.
  Future<QuoteChangeRequest> insertRow(
    _is.DatabaseSession session,
    QuoteChangeRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteChangeRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteChangeRequest]s in the list and returns the resulting rows.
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
  /// The returned [QuoteChangeRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteChangeRequest>> upsert(
    _is.DatabaseSession session,
    List<QuoteChangeRequest> rows, {
    required _is.ColumnSelections<QuoteChangeRequestTable> conflictColumns,
    _is.ColumnSelections<QuoteChangeRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteChangeRequest>(
      rows,
      conflictColumns: conflictColumns(QuoteChangeRequest.t),
      updateColumns: updateColumns?.call(QuoteChangeRequest.t),
      updateWhere: updateWhere?.call(QuoteChangeRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteChangeRequest] and returns the resulting row.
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
  /// The returned [QuoteChangeRequest] will have its `id` field set.
  Future<QuoteChangeRequest?> upsertRow(
    _is.DatabaseSession session,
    QuoteChangeRequest row, {
    required _is.ColumnSelections<QuoteChangeRequestTable> conflictColumns,
    _is.ColumnSelections<QuoteChangeRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteChangeRequest>(
      row,
      conflictColumns: conflictColumns(QuoteChangeRequest.t),
      updateColumns: updateColumns?.call(QuoteChangeRequest.t),
      updateWhere: updateWhere?.call(QuoteChangeRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteChangeRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteChangeRequest>> update(
    _is.DatabaseSession session,
    List<QuoteChangeRequest> rows, {
    _is.ColumnSelections<QuoteChangeRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteChangeRequest>(
      rows,
      columns: columns?.call(QuoteChangeRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteChangeRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteChangeRequest> updateRow(
    _is.DatabaseSession session,
    QuoteChangeRequest row, {
    _is.ColumnSelections<QuoteChangeRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteChangeRequest>(
      row,
      columns: columns?.call(QuoteChangeRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteChangeRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteChangeRequest?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteChangeRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteChangeRequest>(
      id,
      columnValues: columnValues(QuoteChangeRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteChangeRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteChangeRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteChangeRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<QuoteChangeRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteChangeRequest>(
      columnValues: columnValues(QuoteChangeRequest.t.updateTable),
      where: where(QuoteChangeRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteChangeRequest]s in the list and returns the deleted rows.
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
  Future<List<QuoteChangeRequest>> delete(
    _is.DatabaseSession session,
    List<QuoteChangeRequest> rows, {
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteChangeRequest>(
      rows,
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteChangeRequest].
  Future<QuoteChangeRequest> deleteRow(
    _is.DatabaseSession session,
    QuoteChangeRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteChangeRequest>(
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
  Future<List<QuoteChangeRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteChangeRequestTable> where,
    _is.OrderByBuilder<QuoteChangeRequestTable>? orderBy,
    _is.OrderByListBuilder<QuoteChangeRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteChangeRequest>(
      where: where(QuoteChangeRequest.t),
      orderBy: orderBy?.call(QuoteChangeRequest.t),
      orderByList: orderByList?.call(QuoteChangeRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteChangeRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteChangeRequest>(
      where: where?.call(QuoteChangeRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteChangeRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteChangeRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteChangeRequest>(
      where: where(QuoteChangeRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteChangeRequestAttachRowRepository {
  const QuoteChangeRequestAttachRowRepository._();

  /// Creates a relation between the given [QuoteChangeRequest] and [Tenant]
  /// by setting the [QuoteChangeRequest]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteChangeRequest quoteChangeRequest,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteChangeRequest.id == null) {
      throw ArgumentError.notNull('quoteChangeRequest.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteChangeRequest = quoteChangeRequest.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteChangeRequest>(
      $quoteChangeRequest,
      columns: [QuoteChangeRequest.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [QuoteChangeRequest] and [Event]
  /// by setting the [QuoteChangeRequest]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    QuoteChangeRequest quoteChangeRequest,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (quoteChangeRequest.id == null) {
      throw ArgumentError.notNull('quoteChangeRequest.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $quoteChangeRequest = quoteChangeRequest.copyWith(eventId: event.id);
    await session.db.updateRow<QuoteChangeRequest>(
      $quoteChangeRequest,
      columns: [QuoteChangeRequest.t.eventId],
      transaction: transaction,
    );
  }
}
