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
import '../quoting/quote.dart' as _izdj3vb4;
import '../quoting/quote_line.dart' as _ivyd71sy;

/// Una cotización con sus líneas. Respuesta de los métodos de QuoteEndpoint
/// que crean o cambian el estado de una cotización.
abstract class QuoteDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteDetail._({
    required this.quote,
    required this.lines,
    required this.costsHidden,
    this.optionPhotos,
  });

  factory QuoteDetail({
    required _izdj3vb4.Quote quote,
    required List<_ivyd71sy.QuoteLine> lines,
    required bool costsHidden,
    Map<String, List<String>>? optionPhotos,
  }) = _QuoteDetailImpl;

  factory QuoteDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteDetail(
      quote: _i4vlbx5d.Protocol().deserialize<_izdj3vb4.Quote>(
        jsonSerialization['quote'],
      ),
      lines: _i4vlbx5d.Protocol().deserialize<List<_ivyd71sy.QuoteLine>>(
        jsonSerialization['lines'],
      ),
      costsHidden: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['costsHidden'],
      ),
      optionPhotos: jsonSerialization['optionPhotos'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, List<String>>>(
              jsonSerialization['optionPhotos'],
            ),
    );
  }

  _izdj3vb4.Quote quote;

  List<_ivyd71sy.QuoteLine> lines;

  /// Verdadero si los costos vienen en 0 porque quien consulta no puede
  /// verlos (coordinadores y cliente, ver CLAUDE.md secciones 4 y 13).
  bool costsHidden;

  /// Fotos de cada producto elegido (id → fotos, la portada primero).
  Map<String, List<String>>? optionPhotos;

  /// Returns a shallow copy of this [QuoteDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteDetail copyWith({
    _izdj3vb4.Quote? quote,
    List<_ivyd71sy.QuoteLine>? lines,
    bool? costsHidden,
    Map<String, List<String>>? optionPhotos,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteDetail',
      'quote': quote.toJson(),
      'lines': lines.toJson(valueToJson: (v) => v.toJson()),
      'costsHidden': costsHidden,
      if (optionPhotos != null)
        'optionPhotos': optionPhotos?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteDetail',
      'quote': quote.toJsonForProtocol(),
      'lines': lines.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'costsHidden': costsHidden,
      if (optionPhotos != null)
        'optionPhotos': optionPhotos?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuoteDetailImpl extends QuoteDetail {
  _QuoteDetailImpl({
    required _izdj3vb4.Quote quote,
    required List<_ivyd71sy.QuoteLine> lines,
    required bool costsHidden,
    Map<String, List<String>>? optionPhotos,
  }) : super._(
         quote: quote,
         lines: lines,
         costsHidden: costsHidden,
         optionPhotos: optionPhotos,
       );

  /// Returns a shallow copy of this [QuoteDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteDetail copyWith({
    _izdj3vb4.Quote? quote,
    List<_ivyd71sy.QuoteLine>? lines,
    bool? costsHidden,
    Object? optionPhotos = _Undefined,
  }) {
    return QuoteDetail(
      quote: quote ?? this.quote.copyWith(),
      lines: lines ?? this.lines.map((e0) => e0.copyWith()).toList(),
      costsHidden: costsHidden ?? this.costsHidden,
      optionPhotos: optionPhotos is Map<String, List<String>>?
          ? optionPhotos
          : this.optionPhotos?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0.map((e1) => e1).toList(),
              ),
            ),
    );
  }
}
