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
import '../quoting/quote_field.dart' as _if3xhdwb;
import '../quoting/unidad_cobro.dart' as _intpdhxa;
import '../tenants/tenant.dart' as _ieya62zs;

/// Opción de un campo de cotización, con foto y precio.
/// No se borra físicamente si ya se usó en una cotización: se marca
/// como inactiva (ver CLAUDE.md sección 11).
abstract class QuoteOption
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuoteOption._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.fieldId,
    this.field,
    required this.name,
    this.photoUrl,
    this.photoUrls,
    required this.price,
    int? cost,
    required this.unit,
    this.capacity,
    this.inventoryItemId,
    this.maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : cost = cost ?? 0,
       acceptsBudget = acceptsBudget ?? false,
       requiredInQuote = requiredInQuote ?? false,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteOption({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue fieldId,
    _if3xhdwb.QuoteField? field,
    required String name,
    String? photoUrl,
    List<String>? photoUrls,
    required int price,
    int? cost,
    required _intpdhxa.UnidadCobro unit,
    int? capacity,
    _is.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteOptionImpl;

  factory QuoteOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteOption(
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
      fieldId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      field: jsonSerialization['field'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_if3xhdwb.QuoteField>(
              jsonSerialization['field'],
            ),
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      photoUrls: jsonSerialization['photoUrls'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<String>>(
              jsonSerialization['photoUrls'],
            ),
      price: jsonSerialization['price'] as int,
      cost: jsonSerialization['cost'] as int?,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
      capacity: jsonSerialization['capacity'] as int?,
      inventoryItemId: jsonSerialization['inventoryItemId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['inventoryItemId'],
            ),
      maxQuantity: jsonSerialization['maxQuantity'] as int?,
      acceptsBudget: jsonSerialization['acceptsBudget'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['acceptsBudget']),
      requiredInQuote: jsonSerialization['requiredInQuote'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['requiredInQuote'],
            ),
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

  static final t = QuoteOptionTable();

  static const db = QuoteOptionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue fieldId;

  _if3xhdwb.QuoteField? field;

  String name;

  /// Portada: siempre es la primera de [photoUrls].
  String? photoUrl;

  /// Todas las fotos de la opción, en orden; la primera es la portada.
  /// Nulo en opciones guardadas antes de admitir varias fotos.
  List<String>? photoUrls;

  /// Centavos.
  int price;

  /// Centavos, para rentabilidad.
  int cost;

  _intpdhxa.UnidadCobro unit;

  /// Personas por mesa. Solo tiene sentido en campos con rol `mesa`.
  int? capacity;

  /// Artículo del inventario que consume (opcional; el catálogo de
  /// inventario se modela en una fase posterior).
  _is.UuidValue? inventoryItemId;

  /// Tope para campos de tipo `cantidad`.
  int? maxQuantity;

  /// Se incluye obligatoriamente cuando se ofrece en la cotización.
  bool acceptsBudget;

  bool requiredInQuote;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuoteOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteOption copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? fieldId,
    _if3xhdwb.QuoteField? field,
    String? name,
    String? photoUrl,
    List<String>? photoUrls,
    int? price,
    int? cost,
    _intpdhxa.UnidadCobro? unit,
    int? capacity,
    _is.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteOption',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'fieldId': fieldId.toJson(),
      if (field != null) 'field': field?.toJson(),
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
      'price': price,
      'cost': cost,
      'unit': unit.toJson(),
      if (capacity != null) 'capacity': capacity,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      if (maxQuantity != null) 'maxQuantity': maxQuantity,
      'acceptsBudget': acceptsBudget,
      'requiredInQuote': requiredInQuote,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteOption',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'fieldId': fieldId.toJson(),
      if (field != null) 'field': field?.toJsonForProtocol(),
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
      'price': price,
      'cost': cost,
      'unit': unit.toJson(),
      if (capacity != null) 'capacity': capacity,
      if (inventoryItemId != null) 'inventoryItemId': inventoryItemId?.toJson(),
      if (maxQuantity != null) 'maxQuantity': maxQuantity,
      'acceptsBudget': acceptsBudget,
      'requiredInQuote': requiredInQuote,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteOptionInclude include({
    _ieya62zs.TenantInclude? tenant,
    _if3xhdwb.QuoteFieldInclude? field,
  }) {
    return QuoteOptionInclude._(
      tenant: tenant,
      field: field,
    );
  }

  static QuoteOptionIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    QuoteOptionInclude? include,
  }) {
    return QuoteOptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteOptionImpl extends QuoteOption {
  _QuoteOptionImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue fieldId,
    _if3xhdwb.QuoteField? field,
    required String name,
    String? photoUrl,
    List<String>? photoUrls,
    required int price,
    int? cost,
    required _intpdhxa.UnidadCobro unit,
    int? capacity,
    _is.UuidValue? inventoryItemId,
    int? maxQuantity,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         fieldId: fieldId,
         field: field,
         name: name,
         photoUrl: photoUrl,
         photoUrls: photoUrls,
         price: price,
         cost: cost,
         unit: unit,
         capacity: capacity,
         inventoryItemId: inventoryItemId,
         maxQuantity: maxQuantity,
         acceptsBudget: acceptsBudget,
         requiredInQuote: requiredInQuote,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteOption copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? fieldId,
    Object? field = _Undefined,
    String? name,
    Object? photoUrl = _Undefined,
    Object? photoUrls = _Undefined,
    int? price,
    int? cost,
    _intpdhxa.UnidadCobro? unit,
    Object? capacity = _Undefined,
    Object? inventoryItemId = _Undefined,
    Object? maxQuantity = _Undefined,
    bool? acceptsBudget,
    bool? requiredInQuote,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteOption(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      fieldId: fieldId ?? this.fieldId,
      field: field is _if3xhdwb.QuoteField? ? field : this.field?.copyWith(),
      name: name ?? this.name,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      photoUrls: photoUrls is List<String>?
          ? photoUrls
          : this.photoUrls?.map((e0) => e0).toList(),
      price: price ?? this.price,
      cost: cost ?? this.cost,
      unit: unit ?? this.unit,
      capacity: capacity is int? ? capacity : this.capacity,
      inventoryItemId: inventoryItemId is _is.UuidValue?
          ? inventoryItemId
          : this.inventoryItemId,
      maxQuantity: maxQuantity is int? ? maxQuantity : this.maxQuantity,
      acceptsBudget: acceptsBudget ?? this.acceptsBudget,
      requiredInQuote: requiredInQuote ?? this.requiredInQuote,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteOptionUpdateTable extends _is.UpdateTable<QuoteOptionTable> {
  QuoteOptionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> tenantId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.tenantId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> fieldId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.fieldId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> photoUrl(String? value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> photoUrls(List<String>? value) =>
      _is.ColumnValue(
        table.photoUrls,
        value,
      );

  _is.ColumnValue<int, int> price(int value) => _is.ColumnValue(
    table.price,
    value,
  );

  _is.ColumnValue<int, int> cost(int value) => _is.ColumnValue(
    table.cost,
    value,
  );

  _is.ColumnValue<_intpdhxa.UnidadCobro, _intpdhxa.UnidadCobro> unit(
    _intpdhxa.UnidadCobro value,
  ) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<int, int> capacity(int? value) => _is.ColumnValue(
    table.capacity,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> inventoryItemId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.inventoryItemId,
    value,
  );

  _is.ColumnValue<int, int> maxQuantity(int? value) => _is.ColumnValue(
    table.maxQuantity,
    value,
  );

  _is.ColumnValue<bool, bool> acceptsBudget(bool value) => _is.ColumnValue(
    table.acceptsBudget,
    value,
  );

  _is.ColumnValue<bool, bool> requiredInQuote(bool value) => _is.ColumnValue(
    table.requiredInQuote,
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

class QuoteOptionTable extends _is.Table<_is.UuidValue?> {
  QuoteOptionTable({super.tableRelation}) : super(tableName: 'quote_option') {
    updateTable = QuoteOptionUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    fieldId = _is.ColumnUuid(
      'fieldId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    photoUrls = _is.ColumnSerializable<List<String>>(
      'photoUrls',
      this,
    );
    price = _is.ColumnInt(
      'price',
      this,
    );
    cost = _is.ColumnInt(
      'cost',
      this,
      hasDefault: true,
    );
    unit = _is.ColumnEnum(
      'unit',
      this,
      _is.EnumSerialization.byName,
    );
    capacity = _is.ColumnInt(
      'capacity',
      this,
    );
    inventoryItemId = _is.ColumnUuid(
      'inventoryItemId',
      this,
    );
    maxQuantity = _is.ColumnInt(
      'maxQuantity',
      this,
    );
    acceptsBudget = _is.ColumnBool(
      'acceptsBudget',
      this,
      hasDefault: true,
    );
    requiredInQuote = _is.ColumnBool(
      'requiredInQuote',
      this,
      hasDefault: true,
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

  late final QuoteOptionUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid fieldId;

  _if3xhdwb.QuoteFieldTable? _field;

  late final _is.ColumnString name;

  /// Portada: siempre es la primera de [photoUrls].
  late final _is.ColumnString photoUrl;

  /// Todas las fotos de la opción, en orden; la primera es la portada.
  /// Nulo en opciones guardadas antes de admitir varias fotos.
  late final _is.ColumnSerializable<List<String>> photoUrls;

  /// Centavos.
  late final _is.ColumnInt price;

  /// Centavos, para rentabilidad.
  late final _is.ColumnInt cost;

  late final _is.ColumnEnum<_intpdhxa.UnidadCobro> unit;

  /// Personas por mesa. Solo tiene sentido en campos con rol `mesa`.
  late final _is.ColumnInt capacity;

  /// Artículo del inventario que consume (opcional; el catálogo de
  /// inventario se modela en una fase posterior).
  late final _is.ColumnUuid inventoryItemId;

  /// Tope para campos de tipo `cantidad`.
  late final _is.ColumnInt maxQuantity;

  /// Se incluye obligatoriamente cuando se ofrece en la cotización.
  late final _is.ColumnBool acceptsBudget;

  late final _is.ColumnBool requiredInQuote;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: QuoteOption.t.tenantId,
      foreignField: _ieya62zs.Tenant.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ieya62zs.TenantTable(tableRelation: foreignTableRelation),
    );
    return _tenant!;
  }

  _if3xhdwb.QuoteFieldTable get field {
    if (_field != null) return _field!;
    _field = _is.createRelationTable(
      relationFieldName: 'field',
      field: QuoteOption.t.fieldId,
      foreignField: _if3xhdwb.QuoteField.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _if3xhdwb.QuoteFieldTable(tableRelation: foreignTableRelation),
    );
    return _field!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    tenantId,
    fieldId,
    name,
    photoUrl,
    photoUrls,
    price,
    cost,
    unit,
    capacity,
    inventoryItemId,
    maxQuantity,
    acceptsBudget,
    requiredInQuote,
    active,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'tenant') {
      return tenant;
    }
    if (relationField == 'field') {
      return field;
    }
    return null;
  }
}

class QuoteOptionInclude extends _is.IncludeObject {
  QuoteOptionInclude._({
    _ieya62zs.TenantInclude? tenant,
    _if3xhdwb.QuoteFieldInclude? field,
  }) {
    _tenant = tenant;
    _field = field;
  }

  _ieya62zs.TenantInclude? _tenant;

  _if3xhdwb.QuoteFieldInclude? _field;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'field': _field,
  };

  @override
  _is.Table<_is.UuidValue?> get table => QuoteOption.t;
}

class QuoteOptionIncludeList extends _is.IncludeList {
  QuoteOptionIncludeList._({
    _is.WhereExpressionBuilder<QuoteOptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuoteOption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuoteOption.t;
}

class QuoteOptionRepository {
  const QuoteOptionRepository._();

  final attachRow = const QuoteOptionAttachRowRepository._();

  /// Returns a list of [QuoteOption]s matching the given query parameters.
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
  Future<List<QuoteOption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    _is.Transaction? transaction,
    QuoteOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuoteOption>(
      where: where?.call(QuoteOption.t),
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QuoteOption] matching the given query parameters.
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
  Future<QuoteOption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteOptionTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    _is.Transaction? transaction,
    QuoteOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuoteOption>(
      where: where?.call(QuoteOption.t),
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuoteOption] by its [id] or null if no such row exists.
  Future<QuoteOption?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuoteOption>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuoteOption]s in the list and returns the inserted rows.
  ///
  /// The returned [QuoteOption]s will have their `id` fields set.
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
  Future<List<QuoteOption>> insert(
    _is.DatabaseSession session,
    List<QuoteOption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuoteOption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuoteOption] and returns the inserted row.
  ///
  /// The returned [QuoteOption] will have its `id` field set.
  Future<QuoteOption> insertRow(
    _is.DatabaseSession session,
    QuoteOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuoteOption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuoteOption]s in the list and returns the resulting rows.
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
  /// The returned [QuoteOption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteOption>> upsert(
    _is.DatabaseSession session,
    List<QuoteOption> rows, {
    required _is.ColumnSelections<QuoteOptionTable> conflictColumns,
    _is.ColumnSelections<QuoteOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteOptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuoteOption>(
      rows,
      conflictColumns: conflictColumns(QuoteOption.t),
      updateColumns: updateColumns?.call(QuoteOption.t),
      updateWhere: updateWhere?.call(QuoteOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuoteOption] and returns the resulting row.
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
  /// The returned [QuoteOption] will have its `id` field set.
  Future<QuoteOption?> upsertRow(
    _is.DatabaseSession session,
    QuoteOption row, {
    required _is.ColumnSelections<QuoteOptionTable> conflictColumns,
    _is.ColumnSelections<QuoteOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteOptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuoteOption>(
      row,
      conflictColumns: conflictColumns(QuoteOption.t),
      updateColumns: updateColumns?.call(QuoteOption.t),
      updateWhere: updateWhere?.call(QuoteOption.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteOption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteOption>> update(
    _is.DatabaseSession session,
    List<QuoteOption> rows, {
    _is.ColumnSelections<QuoteOptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuoteOption>(
      rows,
      columns: columns?.call(QuoteOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuoteOption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuoteOption> updateRow(
    _is.DatabaseSession session,
    QuoteOption row, {
    _is.ColumnSelections<QuoteOptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuoteOption>(
      row,
      columns: columns?.call(QuoteOption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuoteOption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuoteOption?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteOptionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuoteOption>(
      id,
      columnValues: columnValues(QuoteOption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuoteOption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuoteOption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteOptionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteOptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuoteOption>(
      columnValues: columnValues(QuoteOption.t.updateTable),
      where: where(QuoteOption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuoteOption]s in the list and returns the deleted rows.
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
  Future<List<QuoteOption>> delete(
    _is.DatabaseSession session,
    List<QuoteOption> rows, {
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuoteOption>(
      rows,
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuoteOption].
  Future<QuoteOption> deleteRow(
    _is.DatabaseSession session,
    QuoteOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuoteOption>(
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
  Future<List<QuoteOption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteOptionTable> where,
    _is.OrderByBuilder<QuoteOptionTable>? orderBy,
    _is.OrderByListBuilder<QuoteOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuoteOption>(
      where: where(QuoteOption.t),
      orderBy: orderBy?.call(QuoteOption.t),
      orderByList: orderByList?.call(QuoteOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteOptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuoteOption>(
      where: where?.call(QuoteOption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuoteOption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteOptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuoteOption>(
      where: where(QuoteOption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteOptionAttachRowRepository {
  const QuoteOptionAttachRowRepository._();

  /// Creates a relation between the given [QuoteOption] and [Tenant]
  /// by setting the [QuoteOption]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    QuoteOption quoteOption,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quoteOption.id == null) {
      throw ArgumentError.notNull('quoteOption.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quoteOption = quoteOption.copyWith(tenantId: tenant.id);
    await session.db.updateRow<QuoteOption>(
      $quoteOption,
      columns: [QuoteOption.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [QuoteOption] and [QuoteField]
  /// by setting the [QuoteOption]'s foreign key `fieldId` to refer to the [QuoteField].
  Future<void> field(
    _is.DatabaseSession session,
    QuoteOption quoteOption,
    _if3xhdwb.QuoteField field, {
    _is.Transaction? transaction,
  }) async {
    if (quoteOption.id == null) {
      throw ArgumentError.notNull('quoteOption.id');
    }
    if (field.id == null) {
      throw ArgumentError.notNull('field.id');
    }

    var $quoteOption = quoteOption.copyWith(fieldId: field.id);
    await session.db.updateRow<QuoteOption>(
      $quoteOption,
      columns: [QuoteOption.t.fieldId],
      transaction: transaction,
    );
  }
}
