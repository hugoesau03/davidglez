/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;

/// Un planeador de eventos (tenant). Ver CLAUDE.md secciones 1 y 11.
abstract class Tenant
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Tenant._({
    this.id,
    required this.name,
    required this.subdomain,
    this.customDomain,
    this.logoUrl,
    this.primaryColor,
    this.secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : plan = plan ?? 'fundador',
       ivaIncluido = ivaIncluido ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Tenant({
    _is.UuidValue? id,
    required String name,
    required String subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TenantImpl;

  factory Tenant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Tenant(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      subdomain: jsonSerialization['subdomain'] as String,
      customDomain: jsonSerialization['customDomain'] as String?,
      logoUrl: jsonSerialization['logoUrl'] as String?,
      primaryColor: jsonSerialization['primaryColor'] as String?,
      secondaryColor: jsonSerialization['secondaryColor'] as String?,
      plan: jsonSerialization['plan'] as String?,
      ivaIncluido: jsonSerialization['ivaIncluido'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TenantTable();

  static const db = TenantRepository._();

  @override
  _is.UuidValue? id;

  /// Nombre comercial.
  String name;

  /// Subdominio propio, p. ej. "boda-feliz" -> boda-feliz.aethereventos.mx
  String subdomain;

  /// Dominio propio del planeador, si lo tiene.
  String? customDomain;

  /// Marca (tenant_branding), ver CLAUDE.md sección 10.
  String? logoUrl;

  String? primaryColor;

  String? secondaryColor;

  /// Plan de suscripción.
  String plan;

  /// Si el IVA se muestra desglosado o incluido en los precios por defecto.
  bool ivaIncluido;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Tenant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Tenant copyWith({
    _is.UuidValue? id,
    String? name,
    String? subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Tenant',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'subdomain': subdomain,
      if (customDomain != null) 'customDomain': customDomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Tenant',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'subdomain': subdomain,
      if (customDomain != null) 'customDomain': customDomain,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (primaryColor != null) 'primaryColor': primaryColor,
      if (secondaryColor != null) 'secondaryColor': secondaryColor,
      'plan': plan,
      'ivaIncluido': ivaIncluido,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TenantInclude include() {
    return TenantInclude._();
  }

  static TenantIncludeList includeList({
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    TenantInclude? include,
  }) {
    return TenantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TenantImpl extends Tenant {
  _TenantImpl({
    _is.UuidValue? id,
    required String name,
    required String subdomain,
    String? customDomain,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         subdomain: subdomain,
         customDomain: customDomain,
         logoUrl: logoUrl,
         primaryColor: primaryColor,
         secondaryColor: secondaryColor,
         plan: plan,
         ivaIncluido: ivaIncluido,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Tenant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Tenant copyWith({
    Object? id = _Undefined,
    String? name,
    String? subdomain,
    Object? customDomain = _Undefined,
    Object? logoUrl = _Undefined,
    Object? primaryColor = _Undefined,
    Object? secondaryColor = _Undefined,
    String? plan,
    bool? ivaIncluido,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Tenant(
      id: id is _is.UuidValue? ? id : this.id,
      name: name ?? this.name,
      subdomain: subdomain ?? this.subdomain,
      customDomain: customDomain is String? ? customDomain : this.customDomain,
      logoUrl: logoUrl is String? ? logoUrl : this.logoUrl,
      primaryColor: primaryColor is String? ? primaryColor : this.primaryColor,
      secondaryColor: secondaryColor is String?
          ? secondaryColor
          : this.secondaryColor,
      plan: plan ?? this.plan,
      ivaIncluido: ivaIncluido ?? this.ivaIncluido,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TenantUpdateTable extends _is.UpdateTable<TenantTable> {
  TenantUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> subdomain(String value) => _is.ColumnValue(
    table.subdomain,
    value,
  );

  _is.ColumnValue<String, String> customDomain(String? value) =>
      _is.ColumnValue(
        table.customDomain,
        value,
      );

  _is.ColumnValue<String, String> logoUrl(String? value) => _is.ColumnValue(
    table.logoUrl,
    value,
  );

  _is.ColumnValue<String, String> primaryColor(String? value) =>
      _is.ColumnValue(
        table.primaryColor,
        value,
      );

  _is.ColumnValue<String, String> secondaryColor(String? value) =>
      _is.ColumnValue(
        table.secondaryColor,
        value,
      );

  _is.ColumnValue<String, String> plan(String value) => _is.ColumnValue(
    table.plan,
    value,
  );

  _is.ColumnValue<bool, bool> ivaIncluido(bool value) => _is.ColumnValue(
    table.ivaIncluido,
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

class TenantTable extends _is.Table<_is.UuidValue?> {
  TenantTable({super.tableRelation}) : super(tableName: 'tenant') {
    updateTable = TenantUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    subdomain = _is.ColumnString(
      'subdomain',
      this,
    );
    customDomain = _is.ColumnString(
      'customDomain',
      this,
    );
    logoUrl = _is.ColumnString(
      'logoUrl',
      this,
    );
    primaryColor = _is.ColumnString(
      'primaryColor',
      this,
    );
    secondaryColor = _is.ColumnString(
      'secondaryColor',
      this,
    );
    plan = _is.ColumnString(
      'plan',
      this,
      hasDefault: true,
    );
    ivaIncluido = _is.ColumnBool(
      'ivaIncluido',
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

  late final TenantUpdateTable updateTable;

  /// Nombre comercial.
  late final _is.ColumnString name;

  /// Subdominio propio, p. ej. "boda-feliz" -> boda-feliz.aethereventos.mx
  late final _is.ColumnString subdomain;

  /// Dominio propio del planeador, si lo tiene.
  late final _is.ColumnString customDomain;

  /// Marca (tenant_branding), ver CLAUDE.md sección 10.
  late final _is.ColumnString logoUrl;

  late final _is.ColumnString primaryColor;

  late final _is.ColumnString secondaryColor;

  /// Plan de suscripción.
  late final _is.ColumnString plan;

  /// Si el IVA se muestra desglosado o incluido en los precios por defecto.
  late final _is.ColumnBool ivaIncluido;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    subdomain,
    customDomain,
    logoUrl,
    primaryColor,
    secondaryColor,
    plan,
    ivaIncluido,
    createdAt,
    updatedAt,
  ];
}

class TenantInclude extends _is.IncludeObject {
  TenantInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Tenant.t;
}

class TenantIncludeList extends _is.IncludeList {
  TenantIncludeList._({
    _is.WhereExpressionBuilder<TenantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Tenant.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Tenant.t;
}

class TenantRepository {
  const TenantRepository._();

  /// Returns a list of [Tenant]s matching the given query parameters.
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
  Future<List<Tenant>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Tenant>(
      where: where?.call(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Tenant] matching the given query parameters.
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
  Future<Tenant?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Tenant>(
      where: where?.call(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Tenant] by its [id] or null if no such row exists.
  Future<Tenant?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Tenant>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Tenant]s in the list and returns the inserted rows.
  ///
  /// The returned [Tenant]s will have their `id` fields set.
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
  Future<List<Tenant>> insert(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Tenant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Tenant] and returns the inserted row.
  ///
  /// The returned [Tenant] will have its `id` field set.
  Future<Tenant> insertRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Tenant>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Tenant]s in the list and returns the resulting rows.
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
  /// The returned [Tenant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> upsert(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    required _is.ColumnSelections<TenantTable> conflictColumns,
    _is.ColumnSelections<TenantTable>? updateColumns,
    _is.WhereExpressionBuilder<TenantTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Tenant>(
      rows,
      conflictColumns: conflictColumns(Tenant.t),
      updateColumns: updateColumns?.call(Tenant.t),
      updateWhere: updateWhere?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Tenant] and returns the resulting row.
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
  /// The returned [Tenant] will have its `id` field set.
  Future<Tenant?> upsertRow(
    _is.DatabaseSession session,
    Tenant row, {
    required _is.ColumnSelections<TenantTable> conflictColumns,
    _is.ColumnSelections<TenantTable>? updateColumns,
    _is.WhereExpressionBuilder<TenantTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Tenant>(
      row,
      conflictColumns: conflictColumns(Tenant.t),
      updateColumns: updateColumns?.call(Tenant.t),
      updateWhere: updateWhere?.call(Tenant.t),
      transaction: transaction,
    );
  }

  /// Updates all [Tenant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> update(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.ColumnSelections<TenantTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Tenant>(
      rows,
      columns: columns?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Tenant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Tenant> updateRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.ColumnSelections<TenantTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Tenant>(
      row,
      columns: columns?.call(Tenant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Tenant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Tenant?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<TenantUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Tenant>(
      id,
      columnValues: columnValues(Tenant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Tenant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Tenant>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TenantUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TenantTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Tenant>(
      columnValues: columnValues(Tenant.t.updateTable),
      where: where(Tenant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Tenant]s in the list and returns the deleted rows.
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
  Future<List<Tenant>> delete(
    _is.DatabaseSession session,
    List<Tenant> rows, {
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Tenant>(
      rows,
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Tenant].
  Future<Tenant> deleteRow(
    _is.DatabaseSession session,
    Tenant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Tenant>(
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
  Future<List<Tenant>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TenantTable> where,
    _is.OrderByBuilder<TenantTable>? orderBy,
    _is.OrderByListBuilder<TenantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Tenant>(
      where: where(Tenant.t),
      orderBy: orderBy?.call(Tenant.t),
      orderByList: orderByList?.call(Tenant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TenantTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Tenant>(
      where: where?.call(Tenant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Tenant] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TenantTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Tenant>(
      where: where(Tenant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
