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
import '../quoting/quote_field.dart' as _if3xhdwb;
import '../quoting/quote_option.dart' as _id55ebsw;

/// Un campo con sus opciones, para el editor de formularios (P14).
abstract class CampoCompleto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampoCompleto._({
    required this.field,
    required this.options,
    this.fixedSingle,
    this.fixedMultiple,
    this.fixedQuantities,
  });

  factory CampoCompleto({
    required _if3xhdwb.QuoteField field,
    required List<_id55ebsw.QuoteOption> options,
    _isc.UuidValue? fixedSingle,
    List<_isc.UuidValue>? fixedMultiple,
    Map<String, int>? fixedQuantities,
  }) = _CampoCompletoImpl;

  factory CampoCompleto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampoCompleto(
      field: _i4vlbx5d.Protocol().deserialize<_if3xhdwb.QuoteField>(
        jsonSerialization['field'],
      ),
      options: _i4vlbx5d.Protocol().deserialize<List<_id55ebsw.QuoteOption>>(
        jsonSerialization['options'],
      ),
      fixedSingle: jsonSerialization['fixedSingle'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['fixedSingle'],
            ),
      fixedMultiple: jsonSerialization['fixedMultiple'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_isc.UuidValue>>(
              jsonSerialization['fixedMultiple'],
            ),
      fixedQuantities: jsonSerialization['fixedQuantities'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['fixedQuantities'],
            ),
    );
  }

  _if3xhdwb.QuoteField field;

  List<_id55ebsw.QuoteOption> options;

  /// Respuesta fija del planeador (ver [SeleccionCampo]); nulo = el cliente
  /// elige.
  _isc.UuidValue? fixedSingle;

  List<_isc.UuidValue>? fixedMultiple;

  Map<String, int>? fixedQuantities;

  /// Returns a shallow copy of this [CampoCompleto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampoCompleto copyWith({
    _if3xhdwb.QuoteField? field,
    List<_id55ebsw.QuoteOption>? options,
    _isc.UuidValue? fixedSingle,
    List<_isc.UuidValue>? fixedMultiple,
    Map<String, int>? fixedQuantities,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampoCompleto',
      'field': field.toJson(),
      'options': options.toJson(valueToJson: (v) => v.toJson()),
      if (fixedSingle != null) 'fixedSingle': fixedSingle?.toJson(),
      if (fixedMultiple != null)
        'fixedMultiple': fixedMultiple?.toJson(valueToJson: (v) => v.toJson()),
      if (fixedQuantities != null) 'fixedQuantities': fixedQuantities?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampoCompleto',
      'field': field.toJsonForProtocol(),
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (fixedSingle != null) 'fixedSingle': fixedSingle?.toJson(),
      if (fixedMultiple != null)
        'fixedMultiple': fixedMultiple?.toJson(valueToJson: (v) => v.toJson()),
      if (fixedQuantities != null) 'fixedQuantities': fixedQuantities?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampoCompletoImpl extends CampoCompleto {
  _CampoCompletoImpl({
    required _if3xhdwb.QuoteField field,
    required List<_id55ebsw.QuoteOption> options,
    _isc.UuidValue? fixedSingle,
    List<_isc.UuidValue>? fixedMultiple,
    Map<String, int>? fixedQuantities,
  }) : super._(
         field: field,
         options: options,
         fixedSingle: fixedSingle,
         fixedMultiple: fixedMultiple,
         fixedQuantities: fixedQuantities,
       );

  /// Returns a shallow copy of this [CampoCompleto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampoCompleto copyWith({
    _if3xhdwb.QuoteField? field,
    List<_id55ebsw.QuoteOption>? options,
    Object? fixedSingle = _Undefined,
    Object? fixedMultiple = _Undefined,
    Object? fixedQuantities = _Undefined,
  }) {
    return CampoCompleto(
      field: field ?? this.field.copyWith(),
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
      fixedSingle: fixedSingle is _isc.UuidValue?
          ? fixedSingle
          : this.fixedSingle,
      fixedMultiple: fixedMultiple is List<_isc.UuidValue>?
          ? fixedMultiple
          : this.fixedMultiple?.map((e0) => e0).toList(),
      fixedQuantities: fixedQuantities is Map<String, int>?
          ? fixedQuantities
          : this.fixedQuantities?.map(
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
