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
import '../quoting/quote_category.dart' as _it7lrnj7;
import '../quoting/rol_campo.dart' as _icnxhv0w;
import '../quoting/tipo_campo.dart' as _i8ln91m7;
import '../tenants/tenant.dart' as _ieya62zs;

/// Campo de una categoría de cotización. Ver CLAUDE.md sección 6.
abstract class QuoteField
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteField._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.categoryId,
    this.category,
    required this.label,
    required this.type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _icnxhv0w.RolCampo.ninguno,
       orderIndex = orderIndex ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteField({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue categoryId,
    _it7lrnj7.QuoteCategory? category,
    required String label,
    required _i8ln91m7.TipoCampo type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteFieldImpl;

  factory QuoteField.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteField(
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
      categoryId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      category: jsonSerialization['category'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_it7lrnj7.QuoteCategory>(
              jsonSerialization['category'],
            ),
      label: jsonSerialization['label'] as String,
      type: _i8ln91m7.TipoCampo.fromJson((jsonSerialization['type'] as String)),
      role: jsonSerialization['role'] == null
          ? null
          : _icnxhv0w.RolCampo.fromJson((jsonSerialization['role'] as String)),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QuoteFieldTable();

  static const db = QuoteFieldRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue categoryId;

  _it7lrnj7.QuoteCategory? category;

  String label;

  _i8ln91m7.TipoCampo type;

  _icnxhv0w.RolCampo role;

  int orderIndex;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteField]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteField copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? categoryId,
    _it7lrnj7.QuoteCategory? category,
    String? label,
    _i8ln91m7.TipoCampo? type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteField',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'categoryId': categoryId.toJson(),
      if (category != null) 'category': category?.toJson(),
      'label': label,
      'type': type.toJson(),
      'role': role.toJson(),
      'orderIndex': orderIndex,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteField',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'categoryId': categoryId.toJson(),
      if (category != null) 'category': category?.toJsonForProtocol(),
      'label': label,
      'type': type.toJson(),
      'role': role.toJson(),
      'orderIndex': orderIndex,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteFieldInclude include({
    _ieya62zs.TenantInclude? tenant,
    _it7lrnj7.QuoteCategoryInclude? category,
  }) {
    return QuoteFieldInclude._(
      tenant: tenant,
      category: category,
    );
  }

  static QuoteFieldIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteFieldTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    QuoteFieldInclude? include,
  }) {
    return QuoteFieldIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteFieldImpl extends QuoteField {
  _QuoteFieldImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue categoryId,
    _it7lrnj7.QuoteCategory? category,
    required String label,
    required _i8ln91m7.TipoCampo type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         categoryId: categoryId,
         category: category,
         label: label,
         type: type,
         role: role,
         orderIndex: orderIndex,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteField]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteField copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? categoryId,
    Object? category = _Undefined,
    String? label,
    _i8ln91m7.TipoCampo? type,
    _icnxhv0w.RolCampo? role,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteField(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      categoryId: categoryId ?? this.categoryId,
      category: category is _it7lrnj7.QuoteCategory?
          ? category
          : this.category?.copyWith(),
      label: label ?? this.label,
      type: type ?? this.type,
      role: role ?? this.role,
      orderIndex: orderIndex ?? this.orderIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteFieldUpdateTable extends _is.UpdateTable<QuoteFieldTable> {
  QuoteFieldUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> categoryId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.categoryId,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<_i8ln91m7.TipoCampo, _i8ln91m7.TipoCampo> type(
    _i8ln91m7.TipoCampo value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<_icnxhv0w.RolCampo, _icnxhv0w.RolCampo> role(
    _icnxhv0w.RolCampo value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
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

class QuoteFieldTable extends _is.Table<_is.UuidValue?> {
  QuoteFieldTable({super.tableRelation}) : super(tableName: 'quote_field') {
    updateTable = QuoteFieldUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    categoryId = _is.ColumnUuid(
      'categoryId',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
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

  late final QuoteFieldUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid categoryId;

  _it7lrnj7.QuoteCategoryTable? _category;

  late final _is.ColumnString label;

  late final _is.ColumnEnum<_i8ln91m7.TipoCampo> type;

  late final _is.ColumnEnum<_icnxhv0w.RolCampo> role;

  late final _is.ColumnInt orderIndex;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteField.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _it7lrnj7.QuoteCategoryTable get category {
    if (_category != null) return _category!;
    _category = _is.createRelationTable(
      relationFieldName: 'category',
      field: QuoteField.t.categoryId,
      foreignField: _it7lrnj7.QuoteCategory.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _it7lrnj7.QuoteCategoryTable(tableRelation: foreignTableRelation),
    );
    return _category!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    categoryId,
    label,
    type,
    role,
    orderIndex,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'category') {
      return category;
    }
    return null;
  }
}

class QuoteFieldInclude extends _is.IncludeObject {
  QuoteFieldInclude._({
    _ieya62zs.TenantInclude? tenant,
    _it7lrnj7.QuoteCategoryInclude? category,
  }) {
    _tenant = tenant;
    _category = category;
  }

  _ieya62zs.TenantInclude? _tenant;

  _it7lrnj7.QuoteCategoryInclude? _category;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'category': _category,
  };

  @override
  _is.Table<_is.UuidValue?> get table => QuoteField.t;
}

class QuoteFieldIncludeList extends _is.IncludeList {
  QuoteFieldIncludeList._({
    _is.WhereExpressionBuilder<QuoteFieldTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteField.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteField.t;
}

class QuoteFieldRepository {
  const QuoteFieldRepository._();

  final attachRow = const QuoteFieldAttachRowRepository._();

  /// Returns a list of [QuoteField]s matching the given query parameters.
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
  Future<List<QuoteField>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFieldTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    _is.Transaction? transaction,
    QuoteFieldInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteField>(
      where: where?.call(QuoteField.t),
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteField] matching the given query parameters.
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
  Future<QuoteField?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFieldTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    _is.Transaction? transaction,
    QuoteFieldInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteField>(
      where: where?.call(QuoteField.t),
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteField] by its [id] or null if no such row exists.
  Future<QuoteField?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteFieldInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteField>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteField]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteField]s will have their `id` fields set.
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
  Future<List<QuoteField>> insert(
    _is.DatabaseSession session,
    List<QuoteField> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteField>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteField] and returns the inserted row.
  ///
  /// The returned [QuoteField] will have its `id` field set.
  Future<QuoteField> insertRow(
    _is.DatabaseSession session,
    QuoteField row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteField>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteField]s in the list and returns the resulting rows.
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
  /// The returned [QuoteField]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteField>> upsert(
    _is.DatabaseSession session,
    List<QuoteField> rows, {
    required _is.ColumnSelections<QuoteFieldTable> conflictColumns,
    _is.ColumnSelections<QuoteFieldTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteFieldTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteField>(
      rows,
      conflictColumns: conflictColumns(QuoteField.t),
      updateColumns: updateColumns?.call(QuoteField.t),
      updateWhere: updateWhere?.call(QuoteField.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteField] and returns the resulting row.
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
  /// The returned [QuoteField] will have its `id` field set.
  Future<QuoteField?> upsertRow(
    _is.DatabaseSession session,
    QuoteField row, {
    required _is.ColumnSelections<QuoteFieldTable> conflictColumns,
    _is.ColumnSelections<QuoteFieldTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteFieldTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteField>(
      row,
      conflictColumns: conflictColumns(QuoteField.t),
      updateColumns: updateColumns?.call(QuoteField.t),
      updateWhere: updateWhere?.call(QuoteField.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteField]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteField>> update(
    _is.DatabaseSession session,
    List<QuoteField> rows, {
    _is.ColumnSelections<QuoteFieldTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteField>(
      rows,
      columns: columns?.call(QuoteField.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteField]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteField> updateRow(
    _is.DatabaseSession session,
    QuoteField row, {
    _is.ColumnSelections<QuoteFieldTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteField>(
      row,
      columns: columns?.call(QuoteField.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteField] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteField?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteFieldUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteField>(
      id,
      columnValues: columnValues(QuoteField.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteField]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteField>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteFieldUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteFieldTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteField>(
      columnValues: columnValues(QuoteField.t.updateTable),
      where: where(QuoteField.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteField]s in the list and returns the deleted rows.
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
  Future<List<QuoteField>> delete(
    _is.DatabaseSession session,
    List<QuoteField> rows, {
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteField>(
      rows,
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteField].
  Future<QuoteField> deleteRow(
    _is.DatabaseSession session,
    QuoteField row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteField>(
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
  Future<List<QuoteField>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteFieldTable> where,
    _is.OrderByBuilder<QuoteFieldTable>? orderBy,
    _is.OrderByListBuilder<QuoteFieldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteField>(
      where: where(QuoteField.t),
      orderBy: orderBy?.call(QuoteField.t),
      orderByList: orderByList?.call(QuoteField.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteFieldTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteField>(
      where: where?.call(QuoteField.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteField] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteFieldTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteField>(
      where: where(QuoteField.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteFieldAttachRowRepository {
  const QuoteFieldAttachRowRepository._();

  /// Creates a relation between the given [QuoteField] and [Tenant]
  /// by setting the [QuoteField]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteField quoteField,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteField.id == null) {
      throw ArgumentError.notNull('quoteField.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteField = quoteField.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteField>(
      $quoteField,
      columns: [QuoteField.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [QuoteField] and [QuoteCategory]
  /// by setting the [QuoteField]'s foreign key `categoryId` to refer to the [QuoteCategory].
  Future<void> category(
    _is.DatabaseSession session,
    QuoteField quoteField,
    _it7lrnj7.QuoteCategory category, {
    _is.Transaction? transaction,
  }) async {
    if (quoteField.id == null) {
      throw ArgumentError.notNull('quoteField.id');
    }
    if (category.id == null) {
      throw ArgumentError.notNull('category.id');
    }

    var $quoteField = quoteField.copyWith(categoryId: category.id);
    await session.db.updateRow<QuoteField>(
      $quoteField,
      columns: [QuoteField.t.categoryId],
      transaction: transaction,
    );
  }
}
