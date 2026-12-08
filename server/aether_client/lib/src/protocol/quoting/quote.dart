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
import 'package:aether_client/src/protocol/protocol.dart' as _i4vlbx5d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../events/event.dart' as _inam5zsn;
import '../quoting/estado_cotizacion.dart' as _intljny7;
import '../quoting/quote_form.dart' as _i7nhazzf;
import '../quoting/quote_result_adjustment.dart' as _ip3pisd9;
import '../tenants/tenant.dart' as _ieya62zs;

/// Una versión de la cotización de un evento. Guarda las respuestas del
/// cliente para poder recalcular y, al aceptarse, los totales congelados
/// (ver CLAUDE.md secciones 1, principio 8, y 6).
abstract class Quote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required int version,
    _intljny7.EstadoCotizacion? status,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_isc.UuidValue> selectedCategoryIds,
    required Map<String, _isc.UuidValue> singleAnswers,
    required Map<String, List<_isc.UuidValue>> multipleAnswers,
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
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      formId: jsonSerialization['formId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      form: jsonSerialization['form'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i7nhazzf.QuoteForm>(
              jsonSerialization['form'],
            ),
      version: jsonSerialization['version'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _intljny7.EstadoCotizacion.fromJson(
              (jsonSerialization['status'] as String),
            ),
      eventDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      eventType: jsonSerialization['eventType'] as String,
      guests: jsonSerialization['guests'] as int,
      selectedCategoryIds: _i4vlbx5d.Protocol()
          .deserialize<List<_isc.UuidValue>>(
            jsonSerialization['selectedCategoryIds'],
          ),
      singleAnswers: _i4vlbx5d.Protocol()
          .deserialize<Map<String, _isc.UuidValue>>(
            jsonSerialization['singleAnswers'],
          ),
      multipleAnswers: _i4vlbx5d.Protocol()
          .deserialize<Map<String, List<_isc.UuidValue>>>(
            jsonSerialization['multipleAnswers'],
          ),
      quantityAnswers: _i4vlbx5d.Protocol()
          .deserialize<Map<String, Map<String, int>>>(
            jsonSerialization['quantityAnswers'],
          ),
      customizationNotes: jsonSerialization['customizationNotes'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['customizationNotes'],
            ),
      inspirationPhotos: jsonSerialization['inspirationPhotos'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, List<String>>>(
              jsonSerialization['inspirationPhotos'],
            ),
      customerBudgets: jsonSerialization['customerBudgets'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['customerBudgets'],
            ),
      offeredAmounts: jsonSerialization['offeredAmounts'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['offeredAmounts'],
            ),
      ivaIncluido: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['ivaIncluido'],
      ),
      adjustments: _i4vlbx5d.Protocol()
          .deserialize<List<_ip3pisd9.QuoteResultAdjustment>>(
            jsonSerialization['adjustments'],
          ),
      manualAdjustments: jsonSerialization['manualAdjustments'] == null
          ? null
          : _i4vlbx5d.Protocol()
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue eventId;

  _inam5zsn.Event? event;

  /// Plantilla de donde salió; nula si el evento no usa plantilla.
  _isc.UuidValue? formId;

  _i7nhazzf.QuoteForm? form;

  int version;

  _intljny7.EstadoCotizacion status;

  /// Respuestas del cliente, en el mismo formato que QuoteCalculationRequest.
  DateTime eventDate;

  String eventType;

  int guests;

  List<_isc.UuidValue> selectedCategoryIds;

  Map<String, _isc.UuidValue> singleAnswers;

  Map<String, List<_isc.UuidValue>> multipleAnswers;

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

  /// Returns a shallow copy of this [Quote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Quote copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    int? version,
    _intljny7.EstadoCotizacion? status,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_isc.UuidValue>? selectedCategoryIds,
    Map<String, _isc.UuidValue>? singleAnswers,
    Map<String, List<_isc.UuidValue>>? multipleAnswers,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteImpl extends Quote {
  _QuoteImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    _isc.UuidValue? formId,
    _i7nhazzf.QuoteForm? form,
    required int version,
    _intljny7.EstadoCotizacion? status,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_isc.UuidValue> selectedCategoryIds,
    required Map<String, _isc.UuidValue> singleAnswers,
    required Map<String, List<_isc.UuidValue>> multipleAnswers,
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
  @_isc.useResult
  @override
  Quote copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    Object? formId = _Undefined,
    Object? form = _Undefined,
    int? version,
    _intljny7.EstadoCotizacion? status,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_isc.UuidValue>? selectedCategoryIds,
    Map<String, _isc.UuidValue>? singleAnswers,
    Map<String, List<_isc.UuidValue>>? multipleAnswers,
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
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      formId: formId is _isc.UuidValue? ? formId : this.formId,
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
