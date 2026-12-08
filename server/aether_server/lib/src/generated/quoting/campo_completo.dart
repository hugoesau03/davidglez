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
import '../quoting/quote_field.dart' as _if3xhdwb;
import '../quoting/quote_option.dart' as _id55ebsw;

/// Un campo con sus opciones, para el editor de formularios (P14).
abstract class CampoCompleto
    implements _is.SerializableModel, _is.ProtocolSerialization {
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
    _is.UuidValue? fixedSingle,
    List<_is.UuidValue>? fixedMultiple,
    Map<String, int>? fixedQuantities,
  }) = _CampoCompletoImpl;

  factory CampoCompleto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampoCompleto(
      field: _ioikxmwd.Protocol().deserialize<_if3xhdwb.QuoteField>(
        jsonSerialization['field'],
      ),
      options: _ioikxmwd.Protocol().deserialize<List<_id55ebsw.QuoteOption>>(
        jsonSerialization['options'],
      ),
      fixedSingle: jsonSerialization['fixedSingle'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['fixedSingle'],
            ),
      fixedMultiple: jsonSerialization['fixedMultiple'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<List<_is.UuidValue>>(
              jsonSerialization['fixedMultiple'],
            ),
      fixedQuantities: jsonSerialization['fixedQuantities'] == null
          ? null
          : _ioikxmwd.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['fixedQuantities'],
            ),
    );
  }

  _if3xhdwb.QuoteField field;

  List<_id55ebsw.QuoteOption> options;

  /// Respuesta fija del planeador (ver [SeleccionCampo]); nulo = el cliente
  /// elige.
  _is.UuidValue? fixedSingle;

  List<_is.UuidValue>? fixedMultiple;

  Map<String, int>? fixedQuantities;

  /// Returns a shallow copy of this [CampoCompleto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampoCompleto copyWith({
    _if3xhdwb.QuoteField? field,
    List<_id55ebsw.QuoteOption>? options,
    _is.UuidValue? fixedSingle,
    List<_is.UuidValue>? fixedMultiple,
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
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampoCompletoImpl extends CampoCompleto {
  _CampoCompletoImpl({
    required _if3xhdwb.QuoteField field,
    required List<_id55ebsw.QuoteOption> options,
    _is.UuidValue? fixedSingle,
    List<_is.UuidValue>? fixedMultiple,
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
  @_is.useResult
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
      fixedSingle: fixedSingle is _is.UuidValue?
          ? fixedSingle
          : this.fixedSingle,
      fixedMultiple: fixedMultiple is List<_is.UuidValue>?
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
