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

/// Entrada de `QuoteEndpoint.calcular`. Las respuestas dinámicas del motor
/// (String | List<String> | Map<String,int> en `packages/cotizador`) se
/// reparten aquí en tres mapas estáticos, uno por tipo de campo, con los
/// ids de campo y opción como texto (son UUID).
abstract class QuoteCalculationRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteCalculationRequest._({
    required this.tenantId,
    required this.formId,
    required this.eventDate,
    required this.eventType,
    required this.guests,
    required this.selectedCategoryIds,
    required this.singleAnswers,
    required this.multipleAnswers,
    required this.quantityAnswers,
    this.ivaIncluido,
  });

  factory QuoteCalculationRequest({
    required _isc.UuidValue tenantId,
    required _isc.UuidValue formId,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_isc.UuidValue> selectedCategoryIds,
    required Map<String, _isc.UuidValue> singleAnswers,
    required Map<String, List<_isc.UuidValue>> multipleAnswers,
    required Map<String, Map<String, int>> quantityAnswers,
    bool? ivaIncluido,
  }) = _QuoteCalculationRequestImpl;

  factory QuoteCalculationRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return QuoteCalculationRequest(
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      formId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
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
      ivaIncluido: jsonSerialization['ivaIncluido'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['ivaIncluido']),
    );
  }

  _isc.UuidValue tenantId;

  _isc.UuidValue formId;

  DateTime eventDate;

  String eventType;

  int guests;

  List<_isc.UuidValue> selectedCategoryIds;

  /// fieldId -> opcionId, para campos `unica`.
  Map<String, _isc.UuidValue> singleAnswers;

  /// fieldId -> opcionIds, para campos `multiple`.
  Map<String, List<_isc.UuidValue>> multipleAnswers;

  /// fieldId -> (opcionId -> cantidad), para campos `cantidad`.
  Map<String, Map<String, int>> quantityAnswers;

  /// Nulo = usa el valor configurado en el tenant.
  bool? ivaIncluido;

  /// Returns a shallow copy of this [QuoteCalculationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteCalculationRequest copyWith({
    _isc.UuidValue? tenantId,
    _isc.UuidValue? formId,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_isc.UuidValue>? selectedCategoryIds,
    Map<String, _isc.UuidValue>? singleAnswers,
    Map<String, List<_isc.UuidValue>>? multipleAnswers,
    Map<String, Map<String, int>>? quantityAnswers,
    bool? ivaIncluido,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteCalculationRequest',
      'tenantId': tenantId.toJson(),
      'formId': formId.toJson(),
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
      if (ivaIncluido != null) 'ivaIncluido': ivaIncluido,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteCalculationRequest',
      'tenantId': tenantId.toJson(),
      'formId': formId.toJson(),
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
      if (ivaIncluido != null) 'ivaIncluido': ivaIncluido,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteCalculationRequestImpl extends QuoteCalculationRequest {
  _QuoteCalculationRequestImpl({
    required _isc.UuidValue tenantId,
    required _isc.UuidValue formId,
    required DateTime eventDate,
    required String eventType,
    required int guests,
    required List<_isc.UuidValue> selectedCategoryIds,
    required Map<String, _isc.UuidValue> singleAnswers,
    required Map<String, List<_isc.UuidValue>> multipleAnswers,
    required Map<String, Map<String, int>> quantityAnswers,
    bool? ivaIncluido,
  }) : super._(
         tenantId: tenantId,
         formId: formId,
         eventDate: eventDate,
         eventType: eventType,
         guests: guests,
         selectedCategoryIds: selectedCategoryIds,
         singleAnswers: singleAnswers,
         multipleAnswers: multipleAnswers,
         quantityAnswers: quantityAnswers,
         ivaIncluido: ivaIncluido,
       );

  /// Returns a shallow copy of this [QuoteCalculationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteCalculationRequest copyWith({
    _isc.UuidValue? tenantId,
    _isc.UuidValue? formId,
    DateTime? eventDate,
    String? eventType,
    int? guests,
    List<_isc.UuidValue>? selectedCategoryIds,
    Map<String, _isc.UuidValue>? singleAnswers,
    Map<String, List<_isc.UuidValue>>? multipleAnswers,
    Map<String, Map<String, int>>? quantityAnswers,
    Object? ivaIncluido = _Undefined,
  }) {
    return QuoteCalculationRequest(
      tenantId: tenantId ?? this.tenantId,
      formId: formId ?? this.formId,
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
      ivaIncluido: ivaIncluido is bool? ? ivaIncluido : this.ivaIncluido,
    );
  }
}
