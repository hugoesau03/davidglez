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
import 'package:aether_server/src/generated/protocol.dart' as _ioikxmwd;
import 'package:serverpod/serverpod.dart' as _is;
import '../quoting/quote_result_adjustment.dart' as _ip3pisd9;

/// Respuestas del cliente a un formulario de cotización. El tenant sale de
/// la sesión (equipo) o del link del portal (cliente), nunca del request.
///
/// Las respuestas dinámicas del motor (String | List<String> | Map<String,int>
/// en `packages/cotizador`) se reparten en tres mapas estáticos, uno por tipo
/// de campo, con los ids de campo y opción como texto (son UUID).
abstract class QuoteCalculationRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  QuoteCalculationRequest._({
    this.formId,
    this.eventId,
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
    this.ivaIncluido,
    this.manualAdjustments,
  });

  factory QuoteCalculationRequest({
    _is.UuidValue? formId,
    _is.UuidValue? eventId,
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
    bool? ivaIncluido,
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
  }) = _QuoteCalculationRequestImpl;

  factory QuoteCalculationRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return QuoteCalculationRequest(
      formId: jsonSerialization['formId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      eventId: jsonSerialization['eventId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['eventId']),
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
      ivaIncluido: jsonSerialization['ivaIncluido'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
      manualAdjustments: jsonSerialization['manualAdjustments'] == null
          ? null
          : _ioikxmwd.Protocol()
                .deserialize<List<_ip3pisd9.QuoteResultAdjustment>>(
                  jsonSerialization['manualAdjustments'],
                ),
    );
  }

  /// Plantilla; nula si el evento se cotiza solo con lo armado para él.
  _is.UuidValue? formId;

  /// Evento que se cotiza: usa lo que el planeador armó para él (productos,
  /// fijos y precios especiales). El servidor lo pone; no se confía en el
  /// cliente.
  _is.UuidValue? eventId;

  /// Al cotizar para un evento guardado, se ignoran y se usan los del evento.
  DateTime eventDate;

  String eventType;

  int guests;

  List<_is.UuidValue> selectedCategoryIds;

  /// fieldId -> opcionId, para campos `unica`.
  Map<String, _is.UuidValue> singleAnswers;

  /// fieldId -> opcionIds, para campos `multiple`.
  Map<String, List<_is.UuidValue>> multipleAnswers;

  /// fieldId -> (opcionId -> cantidad), para campos `cantidad`.
  Map<String, Map<String, int>> quantityAnswers;

  /// Nulo = usa el valor configurado en el tenant.
  Map<String, String>? customizationNotes;

  Map<String, List<String>>? inspirationPhotos;

  Map<String, int>? customerBudgets;

  Map<String, int>? offeredAmounts;

  bool? ivaIncluido;

  /// Líneas libres y descuentos que agrega el planeador a mano. El portal del
  /// cliente nunca los acepta: se descartan en el servidor.
  List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments;

  /// Returns a shallow copy of this [QuoteCalculationRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuoteCalculationRequest copyWith({
    _is.UuidValue? formId,
    _is.UuidValue? eventId,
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
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteCalculationRequest',
      if (formId != null) 'formId': formId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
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
      if (ivaIncluido != null) 'ivaIncluido': ivaIncluido,
      if (manualAdjustments != null)
        'manualAdjustments': manualAdjustments?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteCalculationRequest',
      if (formId != null) 'formId': formId?.toJson(),
      if (eventId != null) 'eventId': eventId?.toJson(),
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
      if (ivaIncluido != null) 'ivaIncluido': ivaIncluido,
      if (manualAdjustments != null)
        'manualAdjustments': manualAdjustments?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteCalculationRequestImpl extends QuoteCalculationRequest {
  _QuoteCalculationRequestImpl({
    _is.UuidValue? formId,
    _is.UuidValue? eventId,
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
    bool? ivaIncluido,
    List<_ip3pisd9.QuoteResultAdjustment>? manualAdjustments,
  }) : super._(
         formId: formId,
         eventId: eventId,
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
         manualAdjustments: manualAdjustments,
       );

  /// Returns a shallow copy of this [QuoteCalculationRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuoteCalculationRequest copyWith({
    Object? formId = _Undefined,
    Object? eventId = _Undefined,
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
    Object? ivaIncluido = _Undefined,
    Object? manualAdjustments = _Undefined,
  }) {
    return QuoteCalculationRequest(
      formId: formId is _is.UuidValue? ? formId : this.formId,
      eventId: eventId is _is.UuidValue? ? eventId : this.eventId,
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
      ivaIncluido: ivaIncluido is bool? ? ivaIncluido : this.ivaIncluido,
      manualAdjustments:
          manualAdjustments is List<_ip3pisd9.QuoteResultAdjustment>?
          ? manualAdjustments
          : this.manualAdjustments?.map((e0) => e0.copyWith()).toList(),
    );
  }
}
