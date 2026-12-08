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
import '../events/event.dart' as _inam5zsn;
import '../quoting/estado_cotizacion.dart' as _intljny7;
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../quoting/quote_result_adjustment.dart' as _ip3pisd9;
import '../tenants/tenant.dart' as _ieya62zs;

/// Una versión de la cotización de un evento. Guarda las respuestas del
/// cliente para poder recalcular y, al aceptarse, los totales congelados
/// (ver CLAUDE.md secciones 1, principio 8, y 6).
abstract class Quote
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Quote._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    this.formId,
    this.form,
    required this.version,
    _intljny7.EstadoCotizacion? status,
    required this.eventDate,
    required this.eventType,
    required this.guests,
    required this.selectedCategoryIds,
    required this.singleAnswers,
    required this.multipleAnswers,
    required this.quantityAnswers,
    this.customizationNotes,
    this.inspirationPhotos,
    this.customerBudgets,
    this.offeredAmounts,
    required this.ivaIncluido,
    required this.adjustments,
    this.manualAdjustments,
    required this.subtotal,
    required this.base,
    required this.iva,
    required this.total,
    required this.estimatedCost,
    required this.tables,
    required this.tableCapacity,
    this.sentAt,
    this.acceptedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _intljny7.EstadoCotizacion.borrador,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Quote({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required int version,
    _intljny7.EstadoCotizacion? status,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_is.UuidValue> selectedCategoryIds,
    required Map<String, _is.UuidValue> singleAnswers,
    required Map<String, List<_is.UuidValue>> multipleAnswers,
    required Map<String, Map<String, int>> quantityAnswers,
    Map<String, String>? customizationNotes,
    Map<String, List<String>>? inspirationPhotos,
    Map<String, int>? customerBudgets,
    Map<String, int>? offeredAmounts,
    required bool ivaIncluido,
    required List<_ip3pisd9.QuoteResultAdjustment> adjustments,
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
    required int subtotal,
    required int base,
    required int iva,
    required int total,
    required int estimatedCost,
    required int tables,
    required int tableCapacity,
    DateTime? sentAt,
    DateTime? acceptedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteImpl;

  factory Quote.fromJson(Map<String, dynamic> jsonSerialization) {
    return Quote(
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
      formId: jsonSerialization['formId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      form: jsonSerialization['form'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['form'],
            ),
      version: jsonSerialization['version'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _intljny7.EstadoCotizacion.fromJson(
              (jsonSerialization['status'] as String),
            ),
      eventDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      eventType: jsonSerialization['eventType'] as String,
      guests: jsonSerialization['guests'] as int,
      selectedCategoryIds: _ioikxmwd.Protocol()
          .deserialize<List<_is.UuidValue>>(
            jsonSerialization['selectedCategoryIds'],
          ),
      singleAnswers: _ioikxmwd.Protocol()
          .deserialize<Map<String, _is.UuidValue>>(
            jsonSerialization['singleAnswers'],
          ),
      multipleAnswers: _ioikxmwd.Protocol()
          .deserialize<Map<String, List<_is.UuidValue>>>(
            jsonSerialization['multipleAnswers'],
          ),
      quantityAnswers: _ioikxmwd.Protocol()
          .deserialize<Map<String, Map<String, int>>>(
            jsonSerialization['quantityAnswers'],
          ),
      customizationNotes: jsonSerialization['customizationNotes'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['customizationNotes'],
            ),
      inspirationPhotos: jsonSerialization['inspirationPhotos'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, List<String>>>(
              jsonSerialization['inspirationPhotos'],
            ),
      customerBudgets: jsonSerialization['customerBudgets'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['customerBudgets'],
            ),
      offeredAmounts: jsonSerialization['offeredAmounts'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['offeredAmounts'],
            ),
      ivaIncluido: _is.BoolJsonExtension.fromJson(
        jsonSerialization['ivaIncluido'],
      ),
      adjustments: _ioikxmwd.Protocol()
          .deserialize<List<_ip3pisd9.QuoteResultAdjustment>>(
            jsonSerialization['adjustments'],
          ),
      manualAdjustments: jsonSerialization['manualAdjustments'] == null
          ? null
          : _ioikxmwd.Protocol()
                .deserialize<List<_ip3pisd9.QuoteResultAdjustment>>(
                  jsonSerialization['manualAdjustments'],
                ),
      subtotal: jsonSerialization['subtotal'] as int,
      base: jsonSerialization['base'] as int,
      iva: jsonSerialization['iva'] as int,
      total: jsonSerialization['total'] as int,
      estimatedCost: jsonSerialization['estimatedCost'] as int,
      tables: jsonSerialization['tables'] as int,
      tableCapacity: jsonSerialization['tableCapacity'] as int,
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QuoteTable();

  static const db = QuoteRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _is.UuidValue eventId;

  _inam5zsn.Event? event;

  /// Plantilla de donde salió; nula si el evento no usa plantilla.
  _is.UuidValue? formId;

  _i7nhazzf.QuoteForm? form;

  int version;

  _intljny7.EstadoCotizacion status;

  /// Respuestas del cliente, en el mismo formato que QuoteCalculationRequest.
  DateTime eventDate;

  String eventType;

  int guests;

  List<_is.UuidValue> selectedCategoryIds;

  Map<String, _is.UuidValue> singleAnswers;

  Map<String, List<_is.UuidValue>> multipleAnswers;

  Map<String, Map<String, int>> quantityAnswers;

  Map<String, String>? customizationNotes;

  Map<String, List<String>>? inspirationPhotos;

  Map<String, int>? customerBudgets;

  Map<String, int>? offeredAmounts;

  bool ivaIncluido;

  /// Resultado del último cálculo; congelado desde que se acepta.
  List<_ip3pisd9.QuoteResultAdjustment> adjustments;

  /// Ajustes manuales del planeador; se reaplican cada vez que se recalcula.
  List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments;

  /// Centavos.
  int subtotal;

  /// Centavos.
  int base;

  /// Centavos.
  int iva;

  /// Centavos.
  int total;

  /// Centavos.
  int estimatedCost;

  int tables;

  int tableCapacity;

  DateTime? sentAt;

  DateTime? acceptedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Quote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Quote copyWith({
    _is.UuidValue? id,
    _is.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _is.UuidValue? eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    int? version,
    _intljny7.EstadoCotizacion? status,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_is.UuidValue>? selectedCategoryIds,
    Map<String, _is.UuidValue>? singleAnswers,
    Map<String, List<_is.UuidValue>>? multipleAnswers,
    Map<String, Map<String, int>>? quantityAnswers,
    Map<String, String>? customizationNotes,
    Map<String, List<String>>? inspirationPhotos,
    Map<String, int>? customerBudgets,
    Map<String, int>? offeredAmounts,
    bool? ivaIncluido,
    List<_ip3pisd9.QuoteResultAdjustment>? adjustments,
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
    int? subtotal,
    int? base,
    int? iva,
    int? total,
    int? estimatedCost,
    int? tables,
    int? tableCapacity,
    DateTime? sentAt,
    DateTime? acceptedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Quote',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJson(),
      'version': version,
      'status': status.toJson(),
      'eventDate': eventDate.toJson(),
      'eventType': eventType,
      'guests': guests,
      'selectedCategoryIds': selectedCategoryIds.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'singleAnswers': singleAnswers.toJson(valueToJson: (v) => v.toJson()),
      'multipleAnswers': multipleAnswers.toJson(
        valueToJson: (v) => v.toJson(valueToJson: (v) => v.toJson()),
      ),
      'quantityAnswers': quantityAnswers.toJson(valueToJson: (v) => v.toJson()),
      if (customizationNotes != null)
        'customizationNotes': customizationNotes?.toJson(),
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (customerBudgets != null) 'customerBudgets': customerBudgets?.toJson(),
      if (offeredAmounts != null) 'offeredAmounts': offeredAmounts?.toJson(),
      'ivaIncluido': ivaIncluido,
      'adjustments': adjustments.toJson(valueToJson: (v) => v.toJson()),
      if (manualAdjustments != null)
        'manualAdjustments': manualAdjustments?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      'subtotal': subtotal,
      'base': base,
      'iva': iva,
      'total': total,
      'estimatedCost': estimatedCost,
      'tables': tables,
      'tableCapacity': tableCapacity,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Quote',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (formId != null) 'formId': formId?.toJson(),
      if (form != null) 'form': form?.toJsonForProtocol(),
      'version': version,
      'status': status.toJson(),
      'eventDate': eventDate.toJson(),
      'eventType': eventType,
      'guests': guests,
      'selectedCategoryIds': selectedCategoryIds.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'singleAnswers': singleAnswers.toJson(valueToJson: (v) => v.toJson()),
      'multipleAnswers': multipleAnswers.toJson(
        valueToJson: (v) => v.toJson(valueToJson: (v) => v.toJson()),
      ),
      'quantityAnswers': quantityAnswers.toJson(valueToJson: (v) => v.toJson()),
      if (customizationNotes != null)
        'customizationNotes': customizationNotes?.toJson(),
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (customerBudgets != null) 'customerBudgets': customerBudgets?.toJson(),
      if (offeredAmounts != null) 'offeredAmounts': offeredAmounts?.toJson(),
      'ivaIncluido': ivaIncluido,
      'adjustments': adjustments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (manualAdjustments != null)
        'manualAdjustments': manualAdjustments?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      'subtotal': subtotal,
      'base': base,
      'iva': iva,
      'total': total,
      'estimatedCost': estimatedCost,
      'tables': tables,
      'tableCapacity': tableCapacity,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuoteInclude include({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
    _i7nhazzf.QuoteFormInclude? form,
  }) {
    return QuoteInclude._(
      tenant: tenant,
      event: event,
      form: form,
    );
  }

  static QuoteIncludeList includeList({
    _is.WhereExpressionBuilder<QuoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    QuoteInclude? include,
  }) {
    return QuoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteImpl extends Quote {
  _QuoteImpl({
    _is.UuidValue? id,
    required _is.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _is.UuidValue eventId,
    _inam5zsn.Event? event,
    _is.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required int version,
    _intljny7.EstadoCotizacion? status,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_is.UuidValue> selectedCategoryIds,
    required Map<String, _is.UuidValue> singleAnswers,
    required Map<String, List<_is.UuidValue>> multipleAnswers,
    required Map<String, Map<String, int>> quantityAnswers,
    Map<String, String>? customizationNotes,
    Map<String, List<String>>? inspirationPhotos,
    Map<String, int>? customerBudgets,
    Map<String, int>? offeredAmounts,
    required bool ivaIncluido,
    required List<_ip3pisd9.QuoteResultAdjustment> adjustments,
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
    required int subtotal,
    required int base,
    required int iva,
    required int total,
    required int estimatedCost,
    required int tables,
    required int tableCapacity,
    DateTime? sentAt,
    DateTime? acceptedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         formId: formId,
         form: form,
         version: version,
         status: status,
         eventDate: eventDate,
         eventType: eventType,
         guests: guests,
         selectedCategoryIds: selectedCategoryIds,
         singleAnswers: singleAnswers,
         multipleAnswers: multipleAnswers,
         quantityAnswers: quantityAnswers,
         customizationNotes: customizationNotes,
         inspirationPhotos: inspirationPhotos,
         customerBudgets: customerBudgets,
         offeredAmounts: offeredAmounts,
         ivaIncluido: ivaIncluido,
         adjustments: adjustments,
         manualAdjustments: manualAdjustments,
         subtotal: subtotal,
         base: base,
         iva: iva,
         total: total,
         estimatedCost: estimatedCost,
         tables: tables,
         tableCapacity: tableCapacity,
         sentAt: sentAt,
         acceptedAt: acceptedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Quote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Quote copyWith({
    Object? id = _Undefined,
    _is.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _is.UuidValue? eventId,
    Object? event = _Undefined,
    Object? formId = _Undefined,
    Object? form = _Undefined,
    int? version,
    _intljny7.EstadoCotizacion? status,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_is.UuidValue>? selectedCategoryIds,
    Map<String, _is.UuidValue>? singleAnswers,
    Map<String, List<_is.UuidValue>>? multipleAnswers,
    Map<String, Map<String, int>>? quantityAnswers,
    Object? customizationNotes = _Undefined,
    Object? inspirationPhotos = _Undefined,
    Object? customerBudgets = _Undefined,
    Object? offeredAmounts = _Undefined,
    bool? ivaIncluido,
    List<_ip3pisd9.QuoteResultAdjustment>? adjustments,
    Object? manualAdjustments = _Undefined,
    int? subtotal,
    int? base,
    int? iva,
    int? total,
    int? estimatedCost,
    int? tables,
    int? tableCapacity,
    Object? sentAt = _Undefined,
    Object? acceptedAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Quote(
      id: id is _is.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      formId: formId is _is.UuidValue? ? formId : this.formId,
      form: form is _i7nhazzf.QuoteForm? ? form : this.form?.copyWith(),
      version: version ?? this.version,
      status: status ?? this.status,
      eventDate: eventDate ?? this.eventDate,
      eventType: eventType ?? this.eventType,
      guests: guests ?? this.guests,
      selectedCategoryIds:
          selectedCategoryIds ??
          this.selectedCategoryIds.map((e0) => e0).toList(),
      singleAnswers:
          singleAnswers ??
          this.singleAnswers.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      multipleAnswers:
          multipleAnswers ??
          this.multipleAnswers.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0.map((e1) => e1).toList(),
            ),
          ),
      quantityAnswers:
          quantityAnswers ??
          this.quantityAnswers.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0.map(
                (
                  key1,
                  value1,
                ) => MapEntry(
                  key1,
                  value1,
                ),
              ),
            ),
          ),
      customizationNotes: customizationNotes is Map<String, String>?
          ? customizationNotes
          : this.customizationNotes?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      inspirationPhotos: inspirationPhotos is Map<String, List<String>>?
          ? inspirationPhotos
          : this.inspirationPhotos?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0.map((e1) => e1).toList(),
              ),
            ),
      customerBudgets: customerBudgets is Map<String, int>?
          ? customerBudgets
          : this.customerBudgets?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      offeredAmounts: offeredAmounts is Map<String, int>?
          ? offeredAmounts
          : this.offeredAmounts?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      ivaIncluido: ivaIncluido ?? this.ivaIncluido,
      adjustments:
          adjustments ?? this.adjustments.map((e0) => e0.copyWith()).toList(),
      manualAdjustments:
          manualAdjustments is List<_ip3pisd9.QuoteResultAdjustment>?
          ? manualAdjustments
          : this.manualAdjustments?.map((e0) => e0.copyWith()).toList(),
      subtotal: subtotal ?? this.subtotal,
      base: base ?? this.base,
      iva: iva ?? this.iva,
      total: total ?? this.total,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      tables: tables ?? this.tables,
      tableCapacity: tableCapacity ?? this.tableCapacity,
      sentAt: sentAt is DateTime? ? sentAt : this.sentAt,
      acceptedAt: acceptedAt is DateTime? ? acceptedAt : this.acceptedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuoteUpdateTable extends _is.UpdateTable<QuoteTable> {
  QuoteUpdateTable(super.table);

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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> formId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.formId,
        value,
      );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<_intljny7.EstadoCotizacion, _intljny7.EstadoCotizacion>
  status(_intljny7.EstadoCotizacion value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> eventDate(DateTime value) =>
      _is.ColumnValue(
        table.eventDate,
        value,
      );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<int, int> guests(int value) => _is.ColumnValue(
    table.guests,
    value,
  );

  _is.ColumnValue<List<_is.UuidValue>, List<_is.UuidValue>> selectedCategoryIds(
    List<_is.UuidValue> value,
  ) => _is.ColumnValue(
    table.selectedCategoryIds,
    value,
  );

  _is.ColumnValue<Map<String, _is.UuidValue>, Map<String, _is.UuidValue>>
  singleAnswers(Map<String, _is.UuidValue> value) => _is.ColumnValue(
    table.singleAnswers,
    value,
  );

  _is.ColumnValue<
    Map<String, List<_is.UuidValue>>,
    Map<String, List<_is.UuidValue>>
  >
  multipleAnswers(Map<String, List<_is.UuidValue>> value) => _is.ColumnValue(
    table.multipleAnswers,
    value,
  );

  _is.ColumnValue<Map<String, Map<String, int>>, Map<String, Map<String, int>>>
  quantityAnswers(Map<String, Map<String, int>> value) => _is.ColumnValue(
    table.quantityAnswers,
    value,
  );

  _is.ColumnValue<Map<String, String>, Map<String, String>> customizationNotes(
    Map<String, String>? value,
  ) => _is.ColumnValue(
    table.customizationNotes,
    value,
  );

  _is.ColumnValue<Map<String, List<String>>, Map<String, List<String>>>
  inspirationPhotos(Map<String, List<String>>? value) => _is.ColumnValue(
    table.inspirationPhotos,
    value,
  );

  _is.ColumnValue<Map<String, int>, Map<String, int>> customerBudgets(
    Map<String, int>? value,
  ) => _is.ColumnValue(
    table.customerBudgets,
    value,
  );

  _is.ColumnValue<Map<String, int>, Map<String, int>> offeredAmounts(
    Map<String, int>? value,
  ) => _is.ColumnValue(
    table.offeredAmounts,
    value,
  );

  _is.ColumnValue<bool, bool> ivaIncluido(bool value) => _is.ColumnValue(
    table.ivaIncluido,
    value,
  );

  _is.ColumnValue<
    List<_ip3pisd9.QuoteResultAdjustment>,
    List<_ip3pisd9.QuoteResultAdjustment>
  >
  adjustments(List<_ip3pisd9.QuoteResultAdjustment> value) => _is.ColumnValue(
    table.adjustments,
    value,
  );

  _is.ColumnValue<
    List<_ip3pisd9.QuoteResultAdjustment>,
    List<_ip3pisd9.QuoteResultAdjustment>
  >
  manualAdjustments(List<_ip3pisd9.QuoteResultAdjustment>? value) =>
      _is.ColumnValue(
        table.manualAdjustments,
        value,
      );

  _is.ColumnValue<int, int> subtotal(int value) => _is.ColumnValue(
    table.subtotal,
    value,
  );

  _is.ColumnValue<int, int> base(int value) => _is.ColumnValue(
    table.base,
    value,
  );

  _is.ColumnValue<int, int> iva(int value) => _is.ColumnValue(
    table.iva,
    value,
  );

  _is.ColumnValue<int, int> total(int value) => _is.ColumnValue(
    table.total,
    value,
  );

  _is.ColumnValue<int, int> estimatedCost(int value) => _is.ColumnValue(
    table.estimatedCost,
    value,
  );

  _is.ColumnValue<int, int> tables(int value) => _is.ColumnValue(
    table.tables,
    value,
  );

  _is.ColumnValue<int, int> tableCapacity(int value) => _is.ColumnValue(
    table.tableCapacity,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sentAt(DateTime? value) =>
      _is.ColumnValue(
        table.sentAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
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

class QuoteTable extends _is.Table<_is.UuidValue?> {
  QuoteTable({super.tableRelation}) : super(tableName: 'quote') {
    updateTable = QuoteUpdateTable(this);
    tenantId = _is.ColumnUuid(
      'tenantId',
      this,
    );
    eventId = _is.ColumnUuid(
      'eventId',
      this,
    );
    formId = _is.ColumnUuid(
      'formId',
      this,
    );
    version = _is.ColumnInt(
      'version',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    eventDate = _is.ColumnDateTime(
      'eventDate',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    guests = _is.ColumnInt(
      'guests',
      this,
    );
    selectedCategoryIds = _is.ColumnSerializable<List<_is.UuidValue>>(
      'selectedCategoryIds',
      this,
    );
    singleAnswers = _is.ColumnSerializable<Map<String, _is.UuidValue>>(
      'singleAnswers',
      this,
    );
    multipleAnswers = _is.ColumnSerializable<Map<String, List<_is.UuidValue>>>(
      'multipleAnswers',
      this,
    );
    quantityAnswers = _is.ColumnSerializable<Map<String, Map<String, int>>>(
      'quantityAnswers',
      this,
    );
    customizationNotes = _is.ColumnSerializable<Map<String, String>>(
      'customizationNotes',
      this,
    );
    inspirationPhotos = _is.ColumnSerializable<Map<String, List<String>>>(
      'inspirationPhotos',
      this,
    );
    customerBudgets = _is.ColumnSerializable<Map<String, int>>(
      'customerBudgets',
      this,
    );
    offeredAmounts = _is.ColumnSerializable<Map<String, int>>(
      'offeredAmounts',
      this,
    );
    ivaIncluido = _is.ColumnBool(
      'ivaIncluido',
      this,
    );
    adjustments = _is.ColumnSerializable<List<_ip3pisd9.QuoteResultAdjustment>>(
      'adjustments',
      this,
    );
    manualAdjustments =
        _is.ColumnSerializable<List<_ip3pisd9.QuoteResultAdjustment>>(
          'manualAdjustments',
          this,
        );
    subtotal = _is.ColumnInt(
      'subtotal',
      this,
    );
    base = _is.ColumnInt(
      'base',
      this,
    );
    iva = _is.ColumnInt(
      'iva',
      this,
    );
    total = _is.ColumnInt(
      'total',
      this,
    );
    estimatedCost = _is.ColumnInt(
      'estimatedCost',
      this,
    );
    tables = _is.ColumnInt(
      'tables',
      this,
    );
    tableCapacity = _is.ColumnInt(
      'tableCapacity',
      this,
    );
    sentAt = _is.ColumnDateTime(
      'sentAt',
      this,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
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

  late final QuoteUpdateTable updateTable;

  late final _is.ColumnUuid tenantId;

  _ieya62zs.TenantTable? _tenant;

  late final _is.ColumnUuid eventId;

  _inam5zsn.EventTable? _event;

  /// Plantilla de donde salió; nula si el evento no usa plantilla.
  late final _is.ColumnUuid formId;

  _i7nhazzf.QuoteFormTable? _form;

  late final _is.ColumnInt version;

  late final _is.ColumnEnum<_intljny7.EstadoCotizacion> status;

  /// Respuestas del cliente, en el mismo formato que QuoteCalculationRequest.
  late final _is.ColumnDateTime eventDate;

  late final _is.ColumnString eventType;

  late final _is.ColumnInt guests;

  late final _is.ColumnSerializable<List<_is.UuidValue>> selectedCategoryIds;

  late final _is.ColumnSerializable<Map<String, _is.UuidValue>> singleAnswers;

  late final _is.ColumnSerializable<Map<String, List<_is.UuidValue>>>
  multipleAnswers;

  late final _is.ColumnSerializable<Map<String, Map<String, int>>>
  quantityAnswers;

  late final _is.ColumnSerializable<Map<String, String>> customizationNotes;

  late final _is.ColumnSerializable<Map<String, List<String>>>
  inspirationPhotos;

  late final _is.ColumnSerializable<Map<String, int>> customerBudgets;

  late final _is.ColumnSerializable<Map<String, int>> offeredAmounts;

  late final _is.ColumnBool ivaIncluido;

  /// Resultado del último cálculo; congelado desde que se acepta.
  late final _is.ColumnSerializable<List<_ip3pisd9.QuoteResultAdjustment>>
  adjustments;

  /// Ajustes manuales del planeador; se reaplican cada vez que se recalcula.
  late final _is.ColumnSerializable<List<_ip3pisd9.QuoteResultAdjustment>>
  manualAdjustments;

  /// Centavos.
  late final _is.ColumnInt subtotal;

  /// Centavos.
  late final _is.ColumnInt base;

  /// Centavos.
  late final _is.ColumnInt iva;

  /// Centavos.
  late final _is.ColumnInt total;

  /// Centavos.
  late final _is.ColumnInt estimatedCost;

  late final _is.ColumnInt tables;

  late final _is.ColumnInt tableCapacity;

  late final _is.ColumnDateTime sentAt;

  late final _is.ColumnDateTime acceptedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ieya62zs.TenantTable get tenant {
    if (_tenant != null) return _tenant!;
    _tenant = _is.createRelationTable(
      relationFieldName: 'tenant',
      field: Quote.t.tenantId,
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
      field: Quote.t.eventId,
      foreignField: _inam5zsn.Event.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _inam5zsn.EventTable(tableRelation: foreignTableRelation),
    );
    return _event!;
  }

  _i7nhazzf.QuoteFormTable get form {
    if (_form != null) return _form!;
    _form = _is.createRelationTable(
      relationFieldName: 'form',
      field: Quote.t.formId,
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
    eventId,
    formId,
    version,
    status,
    eventDate,
    eventType,
    guests,
    selectedCategoryIds,
    singleAnswers,
    multipleAnswers,
    quantityAnswers,
    customizationNotes,
    inspirationPhotos,
    customerBudgets,
    offeredAmounts,
    ivaIncluido,
    adjustments,
    manualAdjustments,
    subtotal,
    base,
    iva,
    total,
    estimatedCost,
    tables,
    tableCapacity,
    sentAt,
    acceptedAt,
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
    if (relationField == 'form') {
      return form;
    }
    return null;
  }
}

class QuoteInclude extends _is.IncludeObject {
  QuoteInclude._({
    _ieya62zs.TenantInclude? tenant,
    _inam5zsn.EventInclude? event,
    _i7nhazzf.QuoteFormInclude? form,
  }) {
    _tenant = tenant;
    _event = event;
    _form = form;
  }

  _ieya62zs.TenantInclude? _tenant;

  _inam5zsn.EventInclude? _event;

  _i7nhazzf.QuoteFormInclude? _form;

  @override
  Map<String, _is.Include?> get includes => {
    'tenant': _tenant,
    'event': _event,
    'form': _form,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Quote.t;
}

class QuoteIncludeList extends _is.IncludeList {
  QuoteIncludeList._({
    _is.WhereExpressionBuilder<QuoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Quote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Quote.t;
}

class QuoteRepository {
  const QuoteRepository._();

  final attachRow = const QuoteAttachRowRepository._();

  final detachRow = const QuoteDetachRowRepository._();

  /// Returns a list of [Quote]s matching the given query parameters.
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
  Future<List<Quote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    _is.Transaction? transaction,
    QuoteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Quote>(
      where: where?.call(Quote.t),
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Quote] matching the given query parameters.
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
  Future<Quote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteTable>? where,
    int? offset,
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    _is.Transaction? transaction,
    QuoteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Quote>(
      where: where?.call(Quote.t),
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Quote] by its [id] or null if no such row exists.
  Future<Quote?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuoteInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Quote>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Quote]s in the list and returns the inserted rows.
  ///
  /// The returned [Quote]s will have their `id` fields set.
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
  Future<List<Quote>> insert(
    _is.DatabaseSession session,
    List<Quote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Quote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Quote] and returns the inserted row.
  ///
  /// The returned [Quote] will have its `id` field set.
  Future<Quote> insertRow(
    _is.DatabaseSession session,
    Quote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Quote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Quote]s in the list and returns the resulting rows.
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
  /// The returned [Quote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Quote>> upsert(
    _is.DatabaseSession session,
    List<Quote> rows, {
    required _is.ColumnSelections<QuoteTable> conflictColumns,
    _is.ColumnSelections<QuoteTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Quote>(
      rows,
      conflictColumns: conflictColumns(Quote.t),
      updateColumns: updateColumns?.call(Quote.t),
      updateWhere: updateWhere?.call(Quote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Quote] and returns the resulting row.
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
  /// The returned [Quote] will have its `id` field set.
  Future<Quote?> upsertRow(
    _is.DatabaseSession session,
    Quote row, {
    required _is.ColumnSelections<QuoteTable> conflictColumns,
    _is.ColumnSelections<QuoteTable>? updateColumns,
    _is.WhereExpressionBuilder<QuoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Quote>(
      row,
      conflictColumns: conflictColumns(Quote.t),
      updateColumns: updateColumns?.call(Quote.t),
      updateWhere: updateWhere?.call(Quote.t),
      transaction: transaction,
    );
  }

  /// Updates all [Quote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Quote>> update(
    _is.DatabaseSession session,
    List<Quote> rows, {
    _is.ColumnSelections<QuoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Quote>(
      rows,
      columns: columns?.call(Quote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Quote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Quote> updateRow(
    _is.DatabaseSession session,
    Quote row, {
    _is.ColumnSelections<QuoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Quote>(
      row,
      columns: columns?.call(Quote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Quote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Quote?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Quote>(
      id,
      columnValues: columnValues(Quote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Quote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Quote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Quote>(
      columnValues: columnValues(Quote.t.updateTable),
      where: where(Quote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Quote]s in the list and returns the deleted rows.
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
  Future<List<Quote>> delete(
    _is.DatabaseSession session,
    List<Quote> rows, {
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Quote>(
      rows,
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Quote].
  Future<Quote> deleteRow(
    _is.DatabaseSession session,
    Quote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Quote>(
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
  Future<List<Quote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteTable> where,
    _is.OrderByBuilder<QuoteTable>? orderBy,
    _is.OrderByListBuilder<QuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Quote>(
      where: where(Quote.t),
      orderBy: orderBy?.call(Quote.t),
      orderByList: orderByList?.call(Quote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Quote>(
      where: where?.call(Quote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Quote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Quote>(
      where: where(Quote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuoteAttachRowRepository {
  const QuoteAttachRowRepository._();

  /// Creates a relation between the given [Quote] and [Tenant]
  /// by setting the [Quote]'s foreign key `tenantId` to refer to the [Tenant].
  Future<void> tenant(
    _is.DatabaseSession session,
    Quote quote,
    _ieya62zs.Tenant tenant, {
    _is.Transaction? transaction,
  }) async {
    if (quote.id == null) {
      throw ArgumentError.notNull('quote.id');
    }
    if (tenant.id == null) {
      throw ArgumentError.notNull('tenant.id');
    }

    var $quote = quote.copyWith(tenantId: tenant.id);
    await session.db.updateRow<Quote>(
      $quote,
      columns: [Quote.t.tenantId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Quote] and [Event]
  /// by setting the [Quote]'s foreign key `eventId` to refer to the [Event].
  Future<void> event(
    _is.DatabaseSession session,
    Quote quote,
    _inam5zsn.Event event, {
    _is.Transaction? transaction,
  }) async {
    if (quote.id == null) {
      throw ArgumentError.notNull('quote.id');
    }
    if (event.id == null) {
      throw ArgumentError.notNull('event.id');
    }

    var $quote = quote.copyWith(eventId: event.id);
    await session.db.updateRow<Quote>(
      $quote,
      columns: [Quote.t.eventId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Quote] and [QuoteForm]
  /// by setting the [Quote]'s foreign key `formId` to refer to the [QuoteForm].
  Future<void> form(
    _is.DatabaseSession session,
    Quote quote,
    _i7nhazzf.QuoteForm form, {
    _is.Transaction? transaction,
  }) async {
    if (quote.id == null) {
      throw ArgumentError.notNull('quote.id');
    }
    if (form.id == null) {
      throw ArgumentError.notNull('form.id');
    }

    var $quote = quote.copyWith(formId: form.id);
    await session.db.updateRow<Quote>(
      $quote,
      columns: [Quote.t.formId],
      transaction: transaction,
    );
  }
}

class QuoteDetachRowRepository {
  const QuoteDetachRowRepository._();

  /// Detaches the relation between this [Quote] and the [QuoteForm] set in `form`
  /// by setting the [Quote]'s foreign key `formId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> form(
    _is.DatabaseSession session,
    Quote quote, {
    _is.Transaction? transaction,
  }) async {
    if (quote.id == null) {
      throw ArgumentError.notNull('quote.id');
    }

    var $quote = quote.copyWith(formId: null);
    await session.db.updateRow<Quote>(
      $quote,
      columns: [Quote.t.formId],
      transaction: transaction,
    );
  }
}
