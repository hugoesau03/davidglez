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
import '../quoting/quote.dart' as _izdj3vb4;
import '../quoting/unidad_cobro.dart' as _intpdhxa;
import '../tenants/tenant.dart' as _ieya62zs;

/// Línea de una cotización con nombre y precio copiados del catálogo, para
/// que un cambio posterior al catálogo no altere cotizaciones aceptadas
/// (ver CLAUDE.md sección 1, principio 8).
abstract class QuoteLine
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteLine._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.quoteId,
    this.quote,
    required this.categoryId,
    required this.categoryName,
    required this.fieldId,
    required this.fieldLabel,
    required this.optionId,
    required this.optionName,
    required this.unit,
    required this.quantity,
    required this.unitPrice,
    required this.amount,
    required this.unitCost,
    required this.totalCost,
    this.inventoryItemId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory QuoteLine({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue quoteId,
    _izdj3vb4.Quote? quote,
    required _is.UuidValue categoryId,
    required String categoryName,
    required _is.UuidValue fieldId,
    required String fieldLabel,
    required _is.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _is.UuidValue? inventoryItemId,
    DateTime? createdAt,
  }) = _QuoteLineImpl;

  factory QuoteLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteLine(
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
      quoteId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['quoteId'],
      ),
      quote: jsonSerialization['quote'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_izdj3vb4.Quote>(
              jsonSerialization['quote'],
            ),
      categoryId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      categoryName: jsonSerialization['categoryName'] as String,
      fieldId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      fieldLabel: jsonSerialization['fieldLabel'] as String,
      optionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['optionId'],
      ),
      optionName: jsonSerialization['optionName'] as String,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
      quantity: jsonSerialization['quantity'] as int,
      unitPrice: jsonSerialization['unitPrice'] as int,
      amount: jsonSerialization['amount'] as int,
      unitCost: jsonSerialization['unitCost'] as int,
      totalCost: jsonSerialization['totalCost'] as int,
      inventoryItemId: jsonSerialization['inventoryItemId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['inventoryItemId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = QuoteLineTable();

  static const db = QuoteLineRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue quoteId;

  _izdj3vb4.Quote? quote;

  /// Ids de referencia al catálogo; los nombres van copiados porque la
  /// opción o categoría puede desactivarse después.
  _is.UuidValue categoryId;

  String categoryName;

  _is.UuidValue fieldId;

  String fieldLabel;

  _is.UuidValue optionId;

  String optionName;

  _intpdhxa.UnidadCobro unit;

  int quantity;

  /// Centavos.
  int unitPrice;

  /// Centavos.
  int amount;

  /// Centavos.
  int unitCost;

  /// Centavos.
  int totalCost;

  _is.UuidValue? inventoryItemId;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteLine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteLine copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? quoteId,
    _izdj3vb4.Quote? quote,
    _is.UuidValue? categoryId,
    String? categoryName,
    _is.UuidValue? fieldId,
    String? fieldLabel,
    _is.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    _is.UuidValue? inventoryItemId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteLine',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'quoteId': quoteId.toJson(),
      if (quote != null) 'quote': quote?.toJson(),
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteLine',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'quoteId': quoteId.toJson(),
      if (quote != null) 'quote': quote?.toJsonForProtocol(),
      'categoryId': categoryId.toJson(),
      'categoryName': categoryName,
      'fieldId': fieldId.toJson(),
      'fieldLabel': fieldLabel,
      'optionId': optionId.toJson(),
      'optionName': optionName,
      'unit': unit.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'amount': amount,
      'unitCost': unitCost,
      'totalCost': totalCost,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static QuoteLineInclude include({
    _ieya62zs.TenantInclude? tenant,
    _izdj3vb4.QuoteInclude? quote,
  }) {
    return QuoteLineInclude._(
      tenant: tenant,
      quote: quote,
    );
  }

  static QuoteLineIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteLineTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    QuoteLineInclude? include,
  }) {
    return QuoteLineIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteLineImpl extends QuoteLine {
  _QuoteLineImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue quoteId,
    _izdj3vb4.Quote? quote,
    required _is.UuidValue categoryId,
    required String categoryName,
    required _is.UuidValue fieldId,
    required String fieldLabel,
    required _is.UuidValue optionId,
    required String optionName,
    required _intpdhxa.UnidadCobro unit,
    required int quantity,
    required int unitPrice,
    required int amount,
    required int unitCost,
    required int totalCost,
    _is.UuidValue? inventoryItemId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         quoteId: quoteId,
         quote: quote,
         categoryId: categoryId,
         categoryName: categoryName,
         fieldId: fieldId,
         fieldLabel: fieldLabel,
         optionId: optionId,
         optionName: optionName,
         unit: unit,
         quantity: quantity,
         unitPrice: unitPrice,
         amount: amount,
         unitCost: unitCost,
         totalCost: totalCost,
         inventoryItemId: inventoryItemId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QuoteLine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteLine copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? quoteId,
    Object? quote = _Undefined,
    _is.UuidValue? categoryId,
    String? categoryName,
    _is.UuidValue? fieldId,
    String? fieldLabel,
    _is.UuidValue? optionId,
    String? optionName,
    _intpdhxa.UnidadCobro? unit,
    int? quantity,
    int? unitPrice,
    int? amount,
    int? unitCost,
    int? totalCost,
    Object? inventoryItemId = _Undefined,
    DateTime? createdAt,
  }) {
    return QuoteLine(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      quoteId: quoteId ?? this.quoteId,
      quote: quote is _izdj3vb4.Quote? ? quote : this.quote?.copyWith(),
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      fieldId: fieldId ?? this.fieldId,
      fieldLabel: fieldLabel ?? this.fieldLabel,
      optionId: optionId ?? this.optionId,
      optionName: optionName ?? this.optionName,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      amount: amount ?? this.amount,
      unitCost: unitCost ?? this.unitCost,
      totalCost: totalCost ?? this.totalCost,
      inventoryItemId: inventoryItemId is _is.UuidValue?
          ? inventoryItemId
          : this.inventoryItemId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class QuoteLineUpdateTable extends _is.UpdateTable<QuoteLineTable> {
  QuoteLineUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> quoteId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.quoteId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> categoryId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.categoryId,
    value,
  );

  _is.ColumnValue<String, String> categoryName(String value) => _is.ColumnValue(
    table.categoryName,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> fieldId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.fieldId,
        value,
      );

  _is.ColumnValue<String, String> fieldLabel(String value) => _is.ColumnValue(
    table.fieldLabel,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> optionId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.optionId,
        value,
      );

  _is.ColumnValue<String, String> optionName(String value) => _is.ColumnValue(
    table.optionName,
    value,
  );

  _is.ColumnValue<_intpdhxa.UnidadCobro, _intpdhxa.UnidadCobro> unit(
    _intpdhxa.UnidadCobro value,
  ) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<int, int> quantity(int value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<int, int> unitPrice(int value) => _is.ColumnValue(
    table.unitPrice,
    value,
  );

  _is.ColumnValue<int, int> amount(int value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<int, int> unitCost(int value) => _is.ColumnValue(
    table.unitCost,
    value,
  );

  _is.ColumnValue<int, int> totalCost(int value) => _is.ColumnValue(
    table.totalCost,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> inventoryItemId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.inventoryItemId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class QuoteLineTable extends _is.Table<_is.UuidValue?> {
  QuoteLineTable({super.tableRelation}) : super(tableName: 'quote_line') {
    updateTable = QuoteLineUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    quoteId = _is.ColumnUuid(
      'quoteId',
      this,
    );
    categoryId = _is.ColumnUuid(
      'categoryId',
      this,
    );
    categoryName = _is.ColumnString(
      'categoryName',
      this,
    );
    fieldId = _is.ColumnUuid(
      'fieldId',
      this,
    );
    fieldLabel = _is.ColumnString(
      'fieldLabel',
      this,
    );
    optionId = _is.ColumnUuid(
      'optionId',
      this,
    );
    optionName = _is.ColumnString(
      'optionName',
      this,
    );
    unit = _is.ColumnEnum(
      'unit',
      this,
      _is.EnumSerialization.byName,
    );
    quantity = _is.ColumnInt(
      'quantity',
      this,
    );
    unitPrice = _is.ColumnInt(
      'unitPrice',
      this,
    );
    amount = _is.ColumnInt(
      'amount',
      this,
    );
    unitCost = _is.ColumnInt(
      'unitCost',
      this,
    );
    totalCost = _is.ColumnInt(
      'totalCost',
      this,
    );
    inventoryItemId = _is.ColumnUuid(
      'inventoryItemId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final QuoteLineUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid quoteId;

  _izdj3vb4.QuoteTable? _quote;

  /// Ids de referencia al catálogo; los nombres van copiados porque la
  /// opción o categoría puede desactivarse después.
  late final _is.ColumnUuid categoryId;

  late final _is.ColumnString categoryName;

  late final _is.ColumnUuid fieldId;

  late final _is.ColumnString fieldLabel;

  late final _is.ColumnUuid optionId;

  late final _is.ColumnString optionName;

  late final _is.ColumnEnum<_intpdhxa.UnidadCobro> unit;

  late final _is.ColumnInt quantity;

  /// Centavos.
  late final _is.ColumnInt unitPrice;

  /// Centavos.
  late final _is.ColumnInt amount;

  /// Centavos.
  late final _is.ColumnInt unitCost;

  /// Centavos.
  late final _is.ColumnInt totalCost;

  late final _is.ColumnUuid inventoryItemId;

  late final _is.ColumnDateTime createdAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteLine.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _izdj3vb4.QuoteTable get quote {
    if (_quote != null) return _quote!;
    _quote = _is.createRelationTable(
      relationFieldName: 'quote',
      field: QuoteLine.t.quoteId,
      foreignField: _izdj3vb4.Quote.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _izdj3vb4.QuoteTable(tableRelation: foreignTableRelation),
    );
    return _quote!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    quoteId,
    categoryId,
    categoryName,
    fieldId,
    fieldLabel,
    optionId,
    optionName,
    unit,
    quantity,
    unitPrice,
    amount,
    unitCost,
    totalCost,
    inventoryItemId,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'quote') {
      return quote;
    }
    return null;
  }
}

class QuoteLineInclude extends _is.IncludeObject {
  QuoteLineInclude._({
    _ieya62zs.TenantInclude? tenant,
    _izdj3vb4.QuoteInclude? quote,
  }) {
    _tenant = tenant;
    _quote = quote;
  }

  _ieya62zs.TenantInclude? _tenant;

  _izdj3vb4.QuoteInclude? _quote;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'quote': _quote,
  };

  @override
  _is.Table<_is.UuidValue?> get table => QuoteLine.t;
}

class QuoteLineIncludeList extends _is.IncludeList {
  QuoteLineIncludeList._({
    _is.WhereExpressionBuilder<QuoteLineTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteLine.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteLine.t;
}

class QuoteLineRepository {
  const QuoteLineRepository._();

  final attachRow = const QuoteLineAttachRowRepository._();

  /// Returns a list of [QuoteLine]s matching the given query parameters.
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
  Future<List<QuoteLine>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteLineTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    _is.Transaction? transaction,
    QuoteLineInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteLine>(
      where: where?.call(QuoteLine.t),
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteLine] matching the given query parameters.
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
  Future<QuoteLine?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteLineTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    _is.Transaction? transaction,
    QuoteLineInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteLine>(
      where: where?.call(QuoteLine.t),
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteLine] by its [id] or null if no such row exists.
  Future<QuoteLine?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteLineInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteLine>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteLine]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteLine]s will have their `id` fields set.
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
  Future<List<QuoteLine>> insert(
    _is.DatabaseSession session,
    List<QuoteLine> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteLine>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteLine] and returns the inserted row.
  ///
  /// The returned [QuoteLine] will have its `id` field set.
  Future<QuoteLine> insertRow(
    _is.DatabaseSession session,
    QuoteLine row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteLine>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteLine]s in the list and returns the resulting rows.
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
  /// The returned [QuoteLine]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteLine>> upsert(
    _is.DatabaseSession session,
    List<QuoteLine> rows, {
    required _is.ColumnSelections<QuoteLineTable> conflictColumns,
    _is.ColumnSelections<QuoteLineTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteLineTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteLine>(
      rows,
      conflictColumns: conflictColumns(QuoteLine.t),
      updateColumns: updateColumns?.call(QuoteLine.t),
      updateWhere: updateWhere?.call(QuoteLine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteLine] and returns the resulting row.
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
  /// The returned [QuoteLine] will have its `id` field set.
  Future<QuoteLine?> upsertRow(
    _is.DatabaseSession session,
    QuoteLine row, {
    required _is.ColumnSelections<QuoteLineTable> conflictColumns,
    _is.ColumnSelections<QuoteLineTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteLineTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteLine>(
      row,
      conflictColumns: conflictColumns(QuoteLine.t),
      updateColumns: updateColumns?.call(QuoteLine.t),
      updateWhere: updateWhere?.call(QuoteLine.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteLine]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteLine>> update(
    _is.DatabaseSession session,
    List<QuoteLine> rows, {
    _is.ColumnSelections<QuoteLineTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteLine>(
      rows,
      columns: columns?.call(QuoteLine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteLine]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteLine> updateRow(
    _is.DatabaseSession session,
    QuoteLine row, {
    _is.ColumnSelections<QuoteLineTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteLine>(
      row,
      columns: columns?.call(QuoteLine.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteLine] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteLine?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteLineUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteLine>(
      id,
      columnValues: columnValues(QuoteLine.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteLine]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteLine>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteLineUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteLineTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteLine>(
      columnValues: columnValues(QuoteLine.t.updateTable),
      where: where(QuoteLine.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteLine]s in the list and returns the deleted rows.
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
  Future<List<QuoteLine>> delete(
    _is.DatabaseSession session,
    List<QuoteLine> rows, {
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteLine>(
      rows,
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteLine].
  Future<QuoteLine> deleteRow(
    _is.DatabaseSession session,
    QuoteLine row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteLine>(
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
  Future<List<QuoteLine>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteLineTable> where,
    _is.OrderByBuilder<QuoteLineTable>? orderBy,
    _is.OrderByListBuilder<QuoteLineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteLine>(
      where: where(QuoteLine.t),
      orderBy: orderBy?.call(QuoteLine.t),
      orderByList: orderByList?.call(QuoteLine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteLineTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteLine>(
      where: where?.call(QuoteLine.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteLine] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteLineTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteLine>(
      where: where(QuoteLine.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteLineAttachRowRepository {
  const QuoteLineAttachRowRepository._();

  /// Creates a relation between the given [QuoteLine] and [Tenant]
  /// by setting the [QuoteLine]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteLine quoteLine,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteLine.id == null) {
      throw ArgumentError.notNull('quoteLine.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteLine = quoteLine.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteLine>(
      $quoteLine,
      columns: [QuoteLine.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [QuoteLine] and [Quote]
  /// by setting the [QuoteLine]'s foreign key `quoteId` to refer to the [Quote].
  Future<void> quote(
    _is.DatabaseSession session,
    QuoteLine quoteLine,
    _izdj3vb4.Quote quote, {
    _is.Transaction? transaction,
  }) async {
    if (quoteLine.id == null) {
      throw ArgumentError.notNull('quoteLine.id');
    }
    if (quote.id == null) {
      throw ArgumentError.notNull('quote.id');
    }

    var $quoteLine = quoteLine.copyWith(quoteId: quote.id);
    await session.db.updateRow<QuoteLine>(
      $quoteLine,
      columns: [QuoteLine.t.quoteId],
      transaction: transaction,
    );
  }
}
