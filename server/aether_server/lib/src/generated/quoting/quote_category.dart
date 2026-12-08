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
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../tenants/tenant.dart' as _ieya62zs;

/// Categoría de un formulario de cotización (Banquete, Mobiliario...).
/// No se borra físicamente si ya se usó en una cotización: se marca
/// como inactiva (ver CLAUDE.md sección 11).
abstract class QuoteCategory
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteCategory._({
    this.id,
    required this.tenantId,
    this.tenant,
    this.formId,
    this.form,
    required this.name,
    int? orderIndex,
    this.imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : orderIndex = orderIndex ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteCategory({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required String name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteCategoryImpl;

  factory QuoteCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteCategory(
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
      formId: jsonSerialization['formId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      form: jsonSerialization['form'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['form'],
            ),
      name: jsonSerialization['name'] as String,
      orderIndex: jsonSerialization['orderIndex'] as int?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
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

  static final t = QuoteCategoryTable();

  static const db = QuoteCategoryRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  /// Formulario de donde vino (antes del catálogo). Las categorías nuevas son
  /// del catálogo del planeador y no llevan formulario.
  _is.UuidValue? formId;

  _i7nhazzf.QuoteForm? form;

  String name;

  int orderIndex;

  String? imageUrl;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteCategory copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    String? name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteCategory',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJson(),
      'name': name,
      'orderIndex': orderIndex,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteCategory',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJsonForProtocol(),
      'name': name,
      'orderIndex': orderIndex,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteCategoryInclude include({
    _ieya62zs.TenantInclude? tenant,
    _i7nhazzf.QuoteFormInclude? form,
  }) {
    return QuoteCategoryInclude._(
      tenant: tenant,
      form: form,
    );
  }

  static QuoteCategoryIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    QuoteCategoryInclude? include,
  }) {
    return QuoteCategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteCategoryImpl extends QuoteCategory {
  _QuoteCategoryImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required String name,
    int? orderIndex,
    String? imageUrl,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         formId: formId,
         form: form,
         name: name,
         orderIndex: orderIndex,
         imageUrl: imageUrl,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteCategory copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    Object? formId = _Undefined,
    Object? form = _Undefined,
    String? name,
    int? orderIndex,
    Object? imageUrl = _Undefined,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteCategory(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      formId: formId is _is.UuidValue? ? formId : this.formId,
      form: form is _i7nhazzf.QuoteForm? ? form : this.form?.copyWith(),
      name: name ?? this.name,
      orderIndex: orderIndex ?? this.orderIndex,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteCategoryUpdateTable extends _is.UpdateTable<QuoteCategoryTable> {
  QuoteCategoryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> formId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.formId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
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

class QuoteCategoryTable extends _is.Table<_is.UuidValue?> {
  QuoteCategoryTable({super.tableRelation})
    : super(tableName: 'quote_category') {
    updateTable = QuoteCategoryUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    formId = _is.ColumnUuid(
      'formId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
      this,
      hasDefault: true,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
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

  late final QuoteCategoryUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  /// Formulario de donde vino (antes del catálogo). Las categorías nuevas son
  /// del catálogo del planeador y no llevan formulario.
  late final _is.ColumnUuid formId;

  _i7nhazzf.QuoteFormTable? _form;

  late final _is.ColumnString name;

  late final _is.ColumnInt orderIndex;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteCategory.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _i7nhazzf.QuoteFormTable get form {
    if (_form != null) return _form!;
    _form = _is.createRelationTable(
      relationFieldName: 'form',
      field: QuoteCategory.t.formId,
      foreignField: _i7nhazzf.QuoteForm.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7nhazzf.QuoteFormTable(tableRelation: foreignTableRelation),
    );
    return _form!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    formId,
    name,
    orderIndex,
    imageUrl,
    active,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'form') {
      return form;
    }
    return null;
  }
}

class QuoteCategoryInclude extends _is.IncludeObject {
  QuoteCategoryInclude._({
    _ieya62zs.TenantInclude? tenant,
    _i7nhazzf.QuoteFormInclude? form,
  }) {
    _tenant = tenant;
    _form = form;
  }

  _ieya62zs.TenantInclude? _tenant;

  _i7nhazzf.QuoteFormInclude? _form;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'form': _form,
  };

  @override
  _is.Table<_is.UuidValue?> get table => QuoteCategory.t;
}

class QuoteCategoryIncludeList extends _is.IncludeList {
  QuoteCategoryIncludeList._({
    _is.WhereExpressionBuilder<QuoteCategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteCategory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteCategory.t;
}

class QuoteCategoryRepository {
  const QuoteCategoryRepository._();

  final attachRow = const QuoteCategoryAttachRowRepository._();

  final detachRow = const QuoteCategoryDetachRowRepository._();

  /// Returns a list of [QuoteCategory]s matching the given query parameters.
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
  Future<List<QuoteCategory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    _is.Transaction? transaction,
    QuoteCategoryInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteCategory>(
      where: where?.call(QuoteCategory.t),
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteCategory] matching the given query parameters.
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
  Future<QuoteCategory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteCategoryTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    _is.Transaction? transaction,
    QuoteCategoryInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteCategory>(
      where: where?.call(QuoteCategory.t),
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteCategory] by its [id] or null if no such row exists.
  Future<QuoteCategory?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteCategoryInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteCategory>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteCategory]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteCategory]s will have their `id` fields set.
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
  Future<List<QuoteCategory>> insert(
    _is.DatabaseSession session,
    List<QuoteCategory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteCategory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteCategory] and returns the inserted row.
  ///
  /// The returned [QuoteCategory] will have its `id` field set.
  Future<QuoteCategory> insertRow(
    _is.DatabaseSession session,
    QuoteCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteCategory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteCategory]s in the list and returns the resulting rows.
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
  /// The returned [QuoteCategory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteCategory>> upsert(
    _is.DatabaseSession session,
    List<QuoteCategory> rows, {
    required _is.ColumnSelections<QuoteCategoryTable> conflictColumns,
    _is.ColumnSelections<QuoteCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteCategoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteCategory>(
      rows,
      conflictColumns: conflictColumns(QuoteCategory.t),
      updateColumns: updateColumns?.call(QuoteCategory.t),
      updateWhere: updateWhere?.call(QuoteCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteCategory] and returns the resulting row.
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
  /// The returned [QuoteCategory] will have its `id` field set.
  Future<QuoteCategory?> upsertRow(
    _is.DatabaseSession session,
    QuoteCategory row, {
    required _is.ColumnSelections<QuoteCategoryTable> conflictColumns,
    _is.ColumnSelections<QuoteCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteCategoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteCategory>(
      row,
      conflictColumns: conflictColumns(QuoteCategory.t),
      updateColumns: updateColumns?.call(QuoteCategory.t),
      updateWhere: updateWhere?.call(QuoteCategory.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteCategory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteCategory>> update(
    _is.DatabaseSession session,
    List<QuoteCategory> rows, {
    _is.ColumnSelections<QuoteCategoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteCategory>(
      rows,
      columns: columns?.call(QuoteCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteCategory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteCategory> updateRow(
    _is.DatabaseSession session,
    QuoteCategory row, {
    _is.ColumnSelections<QuoteCategoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteCategory>(
      row,
      columns: columns?.call(QuoteCategory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteCategory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteCategory?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteCategoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteCategory>(
      id,
      columnValues: columnValues(QuoteCategory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteCategory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteCategory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteCategoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteCategoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteCategory>(
      columnValues: columnValues(QuoteCategory.t.updateTable),
      where: where(QuoteCategory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteCategory]s in the list and returns the deleted rows.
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
  Future<List<QuoteCategory>> delete(
    _is.DatabaseSession session,
    List<QuoteCategory> rows, {
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteCategory>(
      rows,
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteCategory].
  Future<QuoteCategory> deleteRow(
    _is.DatabaseSession session,
    QuoteCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteCategory>(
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
  Future<List<QuoteCategory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteCategoryTable> where,
    _is.OrderByBuilder<QuoteCategoryTable>? orderBy,
    _is.OrderByListBuilder<QuoteCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteCategory>(
      where: where(QuoteCategory.t),
      orderBy: orderBy?.call(QuoteCategory.t),
      orderByList: orderByList?.call(QuoteCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteCategoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteCategory>(
      where: where?.call(QuoteCategory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteCategory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteCategoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteCategory>(
      where: where(QuoteCategory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteCategoryAttachRowRepository {
  const QuoteCategoryAttachRowRepository._();

  /// Creates a relation between the given [QuoteCategory] and [Tenant]
  /// by setting the [QuoteCategory]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteCategory quoteCategory,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteCategory.id == null) {
      throw ArgumentError.notNull('quoteCategory.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteCategory = quoteCategory.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteCategory>(
      $quoteCategory,
      columns: [QuoteCategory.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [QuoteCategory] and [QuoteForm]
  /// by setting the [QuoteCategory]'s foreign key `formId` to refer to the [QuoteForm].
  Future<void> form(
    _is.DatabaseSession session,
    QuoteCategory quoteCategory,
    _i7nhazzf.QuoteForm form, {
    _is.Transaction? transaction,
  }) async {
    if (quoteCategory.id == null) {
      throw ArgumentError.notNull('quoteCategory.id');
    }
    if (form.id == null) {
      throw ArgumentError.notNull('form.id');
    }

    var $quoteCategory = quoteCategory.copyWith(formId: form.id);
    await session.db.updateRow<QuoteCategory>(
      $quoteCategory,
      columns: [QuoteCategory.t.formId],
      transaction: transaction,
    );
  }
}

class QuoteCategoryDetachRowRepository {
  const QuoteCategoryDetachRowRepository._();

  /// Detaches the relation between this [QuoteCategory] and the [QuoteForm] set in `form`
  /// by setting the [QuoteCategory]'s foreign key `formId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> form(
    _is.DatabaseSession session,
    QuoteCategory quoteCategory, {
    _is.Transaction? transaction,
  }) async {
    if (quoteCategory.id == null) {
      throw ArgumentError.notNull('quoteCategory.id');
    }

    var $quoteCategory = quoteCategory.copyWith(formId: null);
    await session.db.updateRow<QuoteCategory>(
      $quoteCategory,
      columns: [QuoteCategory.t.formId],
      transaction: transaction,
    );
  }
}
