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

/// Lo que una plantilla (o un evento) toma de un campo del catálogo: qué
/// productos ofrece y si van fijos o el cliente elige.
abstract class SeleccionCampo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SeleccionCampo._({
    required this.fieldId,
    required this.optionIds,
    required this.fixed,
    this.quantities,
    this.prices,
  });

  factory SeleccionCampo({
    required _isc.UuidValue fieldId,
    required List<_isc.UuidValue> optionIds,
    required bool fixed,
    Map<String, int>? quantities,
    Map<String, int>? prices,
  }) = _SeleccionCampoImpl;

  factory SeleccionCampo.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeleccionCampo(
      fieldId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['fieldId'],
      ),
      optionIds: _i4vlbx5d.Protocol().deserialize<List<_isc.UuidValue>>(
        jsonSerialization['optionIds'],
      ),
      fixed: _isc.BoolJsonExtension.fromJson(jsonSerialization['fixed']),
      quantities: jsonSerialization['quantities'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['quantities'],
            ),
      prices: jsonSerialization['prices'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['prices'],
            ),
    );
  }

  _isc.UuidValue fieldId;

  /// Productos de ese campo que se ofrecen, en el orden del catálogo.
  List<_isc.UuidValue> optionIds;

  /// Fijo: lo decide el planeador y el cliente no lo cambia. En un campo de
  /// opción única va un solo producto; en uno múltiple, todos los ofrecidos;
  /// en uno de cantidad, las cantidades de [quantities].
  bool fixed;

  /// Cantidades fijas por producto (id → cantidad), solo en campos de
  /// cantidad.
  Map<String, int>? quantities;

  /// Precio especial por producto (id → centavos), solo para este evento.
  Map<String, int>? prices;

  /// Returns a shallow copy of this [SeleccionCampo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SeleccionCampo copyWith({
    _isc.UuidValue? fieldId,
    List<_isc.UuidValue>? optionIds,
    bool? fixed,
    Map<String, int>? quantities,
    Map<String, int>? prices,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeleccionCampo',
      'fieldId': fieldId.toJson(),
      'optionIds': optionIds.toJson(valueToJson: (v) => v.toJson()),
      'fixed': fixed,
      if (quantities != null) 'quantities': quantities?.toJson(),
      if (prices != null) 'prices': prices?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeleccionCampo',
      'fieldId': fieldId.toJson(),
      'optionIds': optionIds.toJson(valueToJson: (v) => v.toJson()),
      'fixed': fixed,
      if (quantities != null) 'quantities': quantities?.toJson(),
      if (prices != null) 'prices': prices?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeleccionCampoImpl extends SeleccionCampo {
  _SeleccionCampoImpl({
    required _isc.UuidValue fieldId,
    required List<_isc.UuidValue> optionIds,
    required bool fixed,
    Map<String, int>? quantities,
    Map<String, int>? prices,
  }) : super._(
         fieldId: fieldId,
         optionIds: optionIds,
         fixed: fixed,
         quantities: quantities,
         prices: prices,
       );

  /// Returns a shallow copy of this [SeleccionCampo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SeleccionCampo copyWith({
    _isc.UuidValue? fieldId,
    List<_isc.UuidValue>? optionIds,
    bool? fixed,
    Object? quantities = _Undefined,
    Object? prices = _Undefined,
  }) {
    return SeleccionCampo(
      fieldId: fieldId ?? this.fieldId,
      optionIds: optionIds ?? this.optionIds.map((e0) => e0).toList(),
      fixed: fixed ?? this.fixed,
      quantities: quantities is Map<String, int>?
          ? quantities
          : this.quantities?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      prices: prices is Map<String, int>?
          ? prices
          : this.prices?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
    );
  }
}
