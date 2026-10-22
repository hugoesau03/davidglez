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
import '../quoting/tipo_pricing_rule.dart' as _i87eeyes;
import '../tenants/tenant.dart' as _ieya62zs;

/// Regla de precio de un tenant (recargos, descuentos, mínimos de compra).
/// Ver CLAUDE.md sección 6. El filtrado por zona, si aplica, ocurre antes
/// de pasar las reglas al motor de cotización.
abstract class PricingRule
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  PricingRule._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    required this.type,
    int? orderIndex,
    this.percentageValue,
    this.fixedValue,
    this.weekdays,
    this.eventTypes,
    this.validFrom,
    this.validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : orderIndex = orderIndex ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory PricingRule({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    required _i87eeyes.TipoPricingRule type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PricingRuleImpl;

  factory PricingRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return PricingRule(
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
      type: _i87eeyes.TipoPricingRule.fromJson(
        (jsonSerialization['type'] as String),
      ),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      percentageValue: (jsonSerialization['percentageValue'] as num?)
          ?.toDouble(),
      fixedValue: jsonSerialization['fixedValue'] as int?,
      weekdays: jsonSerialization['weekdays'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<int>>(
              jsonSerialization['weekdays'],
            ),
      eventTypes: jsonSerialization['eventTypes'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['eventTypes'],
            ),
      validFrom: jsonSerialization['validFrom'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['validFrom']),
      validUntil: jsonSerialization['validUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['validUntil']),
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

  static final t = PricingRuleTable();

  static const db = PricingRuleRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  String name;

  _i87eeyes.TipoPricingRule type;

  /// Orden de aplicación sobre el subtotal acumulado; menor primero.
  int orderIndex;

  /// Fracción (0.10 = 10%). Para recargoPorcentaje y descuentoPorcentaje.
  double? percentageValue;

  /// Centavos. Para descuentoFijo (monto a descontar) y minimoCompra
  /// (monto mínimo del evento).
  int? fixedValue;

  /// DateTime.monday(1)..DateTime.sunday(7). Nulo = aplica cualquier día.
  List<int>? weekdays;

  /// Nulo = aplica a cualquier tipo de evento.
  List<String>? eventTypes;

  DateTime? validFrom;

  DateTime? validUntil;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [PricingRule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PricingRule copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    _i87eeyes.TipoPricingRule? type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PricingRule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      'type': type.toJson(),
      'orderIndex': orderIndex,
      if (percentageValue != null) 'percentageValue': percentageValue,
      if (fixedValue != null) 'fixedValue': fixedValue,
      if (weekdays != null) 'weekdays': weekdays?.toJson(),
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      if (validFrom != null) 'validFrom': validFrom?.toJson(),
      if (validUntil != null) 'validUntil': validUntil?.toJson(),
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PricingRule',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      'type': type.toJson(),
      'orderIndex': orderIndex,
      if (percentageValue != null) 'percentageValue': percentageValue,
      if (fixedValue != null) 'fixedValue': fixedValue,
      if (weekdays != null) 'weekdays': weekdays?.toJson(),
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      if (validFrom != null) 'validFrom': validFrom?.toJson(),
      if (validUntil != null) 'validUntil': validUntil?.toJson(),
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PricingRuleInclude include({_ieya62zs.TenantInclude? tenant}) {
    return PricingRuleInclude._(tenant: tenant);
  }

  static PricingRuleIncludeList includeList({
    _is.WhereExpressionBuilder<PricingRuleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    PricingRuleInclude? include,
  }) {
    return PricingRuleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PricingRuleImpl extends PricingRule {
  _PricingRuleImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    required _i87eeyes.TipoPricingRule type,
    int? orderIndex,
    double? percentageValue,
    int? fixedValue,
    List<int>? weekdays,
    List<String>? eventTypes,
    DateTime? validFrom,
    DateTime? validUntil,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         type: type,
         orderIndex: orderIndex,
         percentageValue: percentageValue,
         fixedValue: fixedValue,
         weekdays: weekdays,
         eventTypes: eventTypes,
         validFrom: validFrom,
         validUntil: validUntil,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PricingRule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PricingRule copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    _i87eeyes.TipoPricingRule? type,
    int? orderIndex,
    Object? percentageValue = _Undefined,
    Object? fixedValue = _Undefined,
    Object? weekdays = _Undefined,
    Object? eventTypes = _Undefined,
    Object? validFrom = _Undefined,
    Object? validUntil = _Undefined,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PricingRule(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      type: type ?? this.type,
      orderIndex: orderIndex ?? this.orderIndex,
      percentageValue: percentageValue is double?
          ? percentageValue
          : this.percentageValue,
      fixedValue: fixedValue is int? ? fixedValue : this.fixedValue,
      weekdays: weekdays is List<int>?
          ? weekdays
          : this.weekdays?.map((e0) => e0).toList(),
      eventTypes: eventTypes is List<String>?
          ? eventTypes
          : this.eventTypes?.map((e0) => e0).toList(),
      validFrom: validFrom is DateTime? ? validFrom : this.validFrom,
      validUntil: validUntil is DateTime? ? validUntil : this.validUntil,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PricingRuleUpdateTable extends _is.UpdateTable<PricingRuleTable> {
  PricingRuleUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<_i87eeyes.TipoPricingRule, _i87eeyes.TipoPricingRule> type(
    _i87eeyes.TipoPricingRule value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
    value,
  );

  _is.ColumnValue<double, double> percentageValue(double? value) =>
      _is.ColumnValue(
        table.percentageValue,
        value,
      );

  _is.ColumnValue<int, int> fixedValue(int? value) => _is.ColumnValue(
    table.fixedValue,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> weekdays(List<int>? value) =>
      _is.ColumnValue(
        table.weekdays,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> eventTypes(List<String>? value) =>
      _is.ColumnValue(
        table.eventTypes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> validFrom(DateTime? value) =>
      _is.ColumnValue(
        table.validFrom,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> validUntil(DateTime? value) =>
      _is.ColumnValue(
        table.validUntil,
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

class PricingRuleTable extends _is.Table<_is.UuidValue?> {
  PricingRuleTable({super.tableRelation}) : super(tableName: 'pricing_rule') {
    updateTable = PricingRuleUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
      this,
      hasDefault: true,
    );
    percentageValue = _is.ColumnDouble(
      'percentageValue',
      this,
    );
    fixedValue = _is.ColumnInt(
      'fixedValue',
      this,
    );
    weekdays = _is.ColumnSerializable<List<int>>(
      'weekdays',
      this,
    );
    eventTypes = _is.ColumnSerializable<List<String>>(
      'eventTypes',
      this,
    );
    validFrom = _is.ColumnDateTime(
      'validFrom',
      this,
    );
    validUntil = _is.ColumnDateTime(
      'validUntil',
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

  late final PricingRuleUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnString name;

  late final _is.ColumnEnum<_i87eeyes.TipoPricingRule> type;

  /// Orden de aplicación sobre el subtotal acumulado; menor primero.
  late final _is.ColumnInt orderIndex;

  /// Fracción (0.10 = 10%). Para recargoPorcentaje y descuentoPorcentaje.
  late final _is.ColumnDouble percentageValue;

  /// Centavos. Para descuentoFijo (monto a descontar) y minimoCompra
  /// (monto mínimo del evento).
  late final _is.ColumnInt fixedValue;

  /// DateTime.monday(1)..DateTime.sunday(7). Nulo = aplica cualquier día.
  late final _is.ColumnSerializable<List<int>> weekdays;

  /// Nulo = aplica a cualquier tipo de evento.
  late final _is.ColumnSerializable<List<String>> eventTypes;

  late final _is.ColumnDateTime validFrom;

  late final _is.ColumnDateTime validUntil;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: PricingRule.t.tenantId,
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
    type,
    orderIndex,
    percentageValue,
    fixedValue,
    weekdays,
    eventTypes,
    validFrom,
    validUntil,
    active,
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

class PricingRuleInclude extends _is.IncludeObject {
  PricingRuleInclude._({_ieya62zs.TenantInclude? tenant}) {
    _tenant = tenant;
  }

  _ieya62zs.TenantInclude? _tenant;

  @override
  Map<String, _is.Include?> get includes => {'tenant': _tenant};

  @override
  _is.Table<_is.UuidValue?> get table => PricingRule.t;
}

class PricingRuleIncludeList extends _is.IncludeList {
  PricingRuleIncludeList._({
    _is.WhereExpressionBuilder<PricingRuleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PricingRule.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => PricingRule.t;
}

class PricingRuleRepository {
  const PricingRuleRepository._();

  final attachRow = const PricingRuleAttachRowRepository._();

  /// Returns a list of [PricingRule]s matching the given query parameters.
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
  Future<List<PricingRule>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PricingRuleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    _is.Transaction? transaction,
    PricingRuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PricingRule>(
      where: where?.call(PricingRule.t),
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PricingRule] matching the given query parameters.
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
  Future<PricingRule?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PricingRuleTable>? where,
    int? offset,
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    _is.Transaction? transaction,
    PricingRuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PricingRule>(
      where: where?.call(PricingRule.t),
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PricingRule] by its [id] or null if no such row exists.
  Future<PricingRule?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    PricingRuleInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PricingRule>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PricingRule]s in the list and returns the inserted rows.
  ///
  /// The returned [PricingRule]s will have their `id` fields set.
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
  Future<List<PricingRule>> insert(
    _is.DatabaseSession session,
    List<PricingRule> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PricingRule>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PricingRule] and returns the inserted row.
  ///
  /// The returned [PricingRule] will have its `id` field set.
  Future<PricingRule> insertRow(
    _is.DatabaseSession session,
    PricingRule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PricingRule>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PricingRule]s in the list and returns the resulting rows.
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
  /// The returned [PricingRule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PricingRule>> upsert(
    _is.DatabaseSession session,
    List<PricingRule> rows, {
    required _is.ColumnSelections<PricingRuleTable> conflictColumns,
    _is.ColumnSelections<PricingRuleTable>? updateColumns,
    _is.WhereExpressionBuilder<PricingRuleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PricingRule>(
      rows,
      conflictColumns: conflictColumns(PricingRule.t),
      updateColumns: updateColumns?.call(PricingRule.t),
      updateWhere: updateWhere?.call(PricingRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PricingRule] and returns the resulting row.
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
  /// The returned [PricingRule] will have its `id` field set.
  Future<PricingRule?> upsertRow(
    _is.DatabaseSession session,
    PricingRule row, {
    required _is.ColumnSelections<PricingRuleTable> conflictColumns,
    _is.ColumnSelections<PricingRuleTable>? updateColumns,
    _is.WhereExpressionBuilder<PricingRuleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PricingRule>(
      row,
      conflictColumns: conflictColumns(PricingRule.t),
      updateColumns: updateColumns?.call(PricingRule.t),
      updateWhere: updateWhere?.call(PricingRule.t),
      transaction: transaction,
    );
  }

  /// Updates all [PricingRule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PricingRule>> update(
    _is.DatabaseSession session,
    List<PricingRule> rows, {
    _is.ColumnSelections<PricingRuleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PricingRule>(
      rows,
      columns: columns?.call(PricingRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PricingRule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PricingRule> updateRow(
    _is.DatabaseSession session,
    PricingRule row, {
    _is.ColumnSelections<PricingRuleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PricingRule>(
      row,
      columns: columns?.call(PricingRule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PricingRule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PricingRule?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<PricingRuleUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PricingRule>(
      id,
      columnValues: columnValues(PricingRule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PricingRule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PricingRule>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PricingRuleUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PricingRuleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PricingRule>(
      columnValues: columnValues(PricingRule.t.updateTable),
      where: where(PricingRule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PricingRule]s in the list and returns the deleted rows.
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
  Future<List<PricingRule>> delete(
    _is.DatabaseSession session,
    List<PricingRule> rows, {
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PricingRule>(
      rows,
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PricingRule].
  Future<PricingRule> deleteRow(
    _is.DatabaseSession session,
    PricingRule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PricingRule>(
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
  Future<List<PricingRule>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PricingRuleTable> where,
    _is.OrderByBuilder<PricingRuleTable>? orderBy,
    _is.OrderByListBuilder<PricingRuleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PricingRule>(
      where: where(PricingRule.t),
      orderBy: orderBy?.call(PricingRule.t),
      orderByList: orderByList?.call(PricingRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PricingRuleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PricingRule>(
      where: where?.call(PricingRule.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PricingRule] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PricingRuleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PricingRule>(
      where: where(PricingRule.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class PricingRuleAttachRowRepository {
  const PricingRuleAttachRowRepository._();

  /// Creates a relation between the given [PricingRule] and [Tenant]
  /// by setting the [PricingRule]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    PricingRule pricingRule,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (pricingRule.id == null) {
      throw ArgumentError.notNull('pricingRule.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $pricingRule = pricingRule.copyWith(tenantId: tenant.id);
    await session.db.updateRow<PricingRule>(
      $pricingRule,
      columns: [PricingRule.t.tenantId],
      transaction: transaction,
    );
  }
}
