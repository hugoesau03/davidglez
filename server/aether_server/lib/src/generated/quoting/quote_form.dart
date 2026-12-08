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
import '../quoting/seleccion_campo.dart' as _i5u3f52g;
import '../tenants/tenant.dart' as _ieya62zs;

/// Formulario de cotización, asignado a uno o varios tipos de evento.
/// Ver CLAUDE.md sección 6.
abstract class QuoteForm
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteForm._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    this.items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : guestsLabel = guestsLabel ?? 'Invitados',
       guestsMin = guestsMin ?? 10,
       guestsMax = guestsMax ?? 500,
       guestsStep = guestsStep ?? 1,
       version = version ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteForm({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteFormImpl;

  factory QuoteForm.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteForm(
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
      eventTypes: jsonSerialization['eventTypes'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['eventTypes'],
            ),
      guestsLabel: jsonSerialization['guestsLabel'] as String?,
      guestsMin: jsonSerialization['guestsMin'] as int?,
      guestsMax: jsonSerialization['guestsMax'] as int?,
      guestsStep: jsonSerialization['guestsStep'] as int?,
      items: jsonSerialization['items'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_i5u3f52g.SeleccionCampo>>(
              jsonSerialization['items'],
            ),
      version: jsonSerialization['version'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QuoteFormTable();

  static const db = QuoteFormRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  String name;

  /// Nulo = aplica a cualquier tipo de evento.
  List<String>? eventTypes;

  /// Campo de número de invitados (uno por formulario).
  String guestsLabel;

  int guestsMin;

  int guestsMax;

  int guestsStep;

  /// Plantilla: qué toma del catálogo y qué va fijo. Nulo en los formularios
  /// anteriores al catálogo: usan todas sus categorías y el cliente elige.
  List<_i5u3f52g.SeleccionCampo>? items;

  int version;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteForm]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteForm copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteForm',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      'guestsLabel': guestsLabel,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'guestsStep': guestsStep,
      if (items != null) 'items': items?.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteForm',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      'guestsLabel': guestsLabel,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'guestsStep': guestsStep,
      if (items != null)
        'items': items?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'version': version,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteFormInclude include({_ieya62zs.TenantInclude? tenant}) {
    return QuoteFormInclude._(tenant: tenant);
  }

  static QuoteFormIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteFormTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    QuoteFormInclude? include,
  }) {
    return QuoteFormIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteFormImpl extends QuoteForm {
  _QuoteFormImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         eventTypes: eventTypes,
         guestsLabel: guestsLabel,
         guestsMin: guestsMin,
         guestsMax: guestsMax,
         guestsStep: guestsStep,
         items: items,
         version: version,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteForm]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteForm copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? eventTypes = _Undefined,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    Object? items = _Undefined,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteForm(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      eventTypes: eventTypes is List<String>?
          ? eventTypes
          : this.eventTypes?.map((e0) => e0).toList(),
      guestsLabel: guestsLabel ?? this.guestsLabel,
      guestsMin: guestsMin ?? this.guestsMin,
      guestsMax: guestsMax ?? this.guestsMax,
      guestsStep: guestsStep ?? this.guestsStep,
      items: items is List<_i5u3f52g.SeleccionCampo>?
          ? items
          : this.items?.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteFormUpdateTable extends _is.UpdateTable<QuoteFormTable> {
  QuoteFormUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> eventTypes(List<String>? value) =>
      _is.ColumnValue(
        table.eventTypes,
        value,
      );

  _is.ColumnValue<String, String> guestsLabel(String value) => _is.ColumnValue(
    table.guestsLabel,
    value,
  );

  _is.ColumnValue<int, int> guestsMin(int value) => _is.ColumnValue(
    table.guestsMin,
    value,
  );

  _is.ColumnValue<int, int> guestsMax(int value) => _is.ColumnValue(
    table.guestsMax,
    value,
  );

  _is.ColumnValue<int, int> guestsStep(int value) => _is.ColumnValue(
    table.guestsStep,
    value,
  );

  _is.ColumnValue<
    List<_i5u3f52g.SeleccionCampo>,
    List<_i5u3f52g.SeleccionCampo>
  >
  items(List<_i5u3f52g.SeleccionCampo>? value) => _is.ColumnValue(
    table.items,
    value,
  );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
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

class QuoteFormTable extends _is.Table<_is.UuidValue?> {
  QuoteFormTable({super.tableRelation}) : super(tableName: 'quote_form') {
    updateTable = QuoteFormUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    eventTypes = _is.ColumnSerializable<List<String>>(
      'eventTypes',
      this,
    );
    guestsLabel = _is.ColumnString(
      'guestsLabel',
      this,
      hasDefault: true,
    );
    guestsMin = _is.ColumnInt(
      'guestsMin',
      this,
      hasDefault: true,
    );
    guestsMax = _is.ColumnInt(
      'guestsMax',
      this,
      hasDefault: true,
    );
    guestsStep = _is.ColumnInt(
      'guestsStep',
      this,
      hasDefault: true,
    );
    items = _is.ColumnSerializable<List<_i5u3f52g.SeleccionCampo>>(
      'items',
      this,
    );
    version = _is.ColumnInt(
      'version',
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

  late final QuoteFormUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnString name;

  /// Nulo = aplica a cualquier tipo de evento.
  late final _is.ColumnSerializable<List<String>> eventTypes;

  /// Campo de número de invitados (uno por formulario).
  late final _is.ColumnString guestsLabel;

  late final _is.ColumnInt guestsMin;

  late final _is.ColumnInt guestsMax;

  late final _is.ColumnInt guestsStep;

  /// Plantilla: qué toma del catálogo y qué va fijo. Nulo en los formularios
  /// anteriores al catálogo: usan todas sus categorías y el cliente elige.
  late final _is.ColumnSerializable<List<_i5u3f52g.SeleccionCampo>> items;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteForm.t.tenantId,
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
    eventTypes,
    guestsLabel,
    guestsMin,
    guestsMax,
    guestsStep,
    items,
    version,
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

class QuoteFormInclude extends _is.IncludeObject {
  QuoteFormInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteForm.t;
}

class QuoteFormIncludeList extends _is.IncludeList {
  QuoteFormIncludeList._({
    _is.WhereExpressionBuilder<QuoteFormTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteForm.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteForm.t;
}

class QuoteFormRepository {
  const QuoteFormRepository._();

  final attachRow = const QuoteFormAttachRowRepository._();

  /// Returns a list of [QuoteForm]s matching the given query parameters.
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
  Future<List<QuoteForm>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFormTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    _is.Transaction? transaction,
    QuoteFormInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteForm>(
      where: where?.call(QuoteForm.t),
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteForm] matching the given query parameters.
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
  Future<QuoteForm?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFormTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    _is.Transaction? transaction,
    QuoteFormInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteForm>(
      where: where?.call(QuoteForm.t),
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteForm] by its [id] or null if no such row exists.
  Future<QuoteForm?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteFormInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteForm>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteForm]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteForm]s will have their `id` fields set.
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
  Future<List<QuoteForm>> insert(
    _is.DatabaseSession session,
    List<QuoteForm> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteForm>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteForm] and returns the inserted row.
  ///
  /// The returned [QuoteForm] will have its `id` field set.
  Future<QuoteForm> insertRow(
    _is.DatabaseSession session,
    QuoteForm row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteForm>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteForm]s in the list and returns the resulting rows.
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
  /// The returned [QuoteForm]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteForm>> upsert(
    _is.DatabaseSession session,
    List<QuoteForm> rows, {
    required _is.ColumnSelections<QuoteFormTable> conflictColumns,
    _is.ColumnSelections<QuoteFormTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteFormTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteForm>(
      rows,
      conflictColumns: conflictColumns(QuoteForm.t),
      updateColumns: updateColumns?.call(QuoteForm.t),
      updateWhere: updateWhere?.call(QuoteForm.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteForm] and returns the resulting row.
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
  /// The returned [QuoteForm] will have its `id` field set.
  Future<QuoteForm?> upsertRow(
    _is.DatabaseSession session,
    QuoteForm row, {
    required _is.ColumnSelections<QuoteFormTable> conflictColumns,
    _is.ColumnSelections<QuoteFormTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteFormTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteForm>(
      row,
      conflictColumns: conflictColumns(QuoteForm.t),
      updateColumns: updateColumns?.call(QuoteForm.t),
      updateWhere: updateWhere?.call(QuoteForm.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteForm]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteForm>> update(
    _is.DatabaseSession session,
    List<QuoteForm> rows, {
    _is.ColumnSelections<QuoteFormTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteForm>(
      rows,
      columns: columns?.call(QuoteForm.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteForm]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteForm> updateRow(
    _is.DatabaseSession session,
    QuoteForm row, {
    _is.ColumnSelections<QuoteFormTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteForm>(
      row,
      columns: columns?.call(QuoteForm.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteForm] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteForm?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteFormUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteForm>(
      id,
      columnValues: columnValues(QuoteForm.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteForm]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteForm>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteFormUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteFormTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteForm>(
      columnValues: columnValues(QuoteForm.t.updateTable),
      where: where(QuoteForm.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteForm]s in the list and returns the deleted rows.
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
  Future<List<QuoteForm>> delete(
    _is.DatabaseSession session,
    List<QuoteForm> rows, {
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteForm>(
      rows,
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteForm].
  Future<QuoteForm> deleteRow(
    _is.DatabaseSession session,
    QuoteForm row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteForm>(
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
  Future<List<QuoteForm>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteFormTable> where,
    _is.OrderByBuilder<QuoteFormTable>? orderBy,
    _is.OrderByListBuilder<QuoteFormTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteForm>(
      where: where(QuoteForm.t),
      orderBy: orderBy?.call(QuoteForm.t),
      orderByList: orderByList?.call(QuoteForm.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFormTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteForm>(
      where: where?.call(QuoteForm.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteForm] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteFormTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteForm>(
      where: where(QuoteForm.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteFormAttachRowRepository {
  const QuoteFormAttachRowRepository._();

  /// Creates a relation between the given [QuoteForm] and [Tenant]
  /// by setting the [QuoteForm]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteForm quoteForm,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteForm.id == null) {
      throw ArgumentError.notNull('quoteForm.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteForm = quoteForm.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteForm>(
      $quoteForm,
      columns: [QuoteForm.t.tenantId],
      transaction: transaction,
    );
  }
}
