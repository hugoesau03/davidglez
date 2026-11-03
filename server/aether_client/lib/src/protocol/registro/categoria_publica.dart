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
import '../registro/opcion_publica.dart' as _izqowhe4;

/// Una categoría de cotización tal como la ve un visitante de la página web (W2).
abstract class CategoriaPublica
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoriaPublica._({
    required this.name,
    this.imageUrl,
    required this.optionCount,
    this.fromPrice,
    required this.examples,
    required this.options,
  });

  factory CategoriaPublica({
    required String name,
    String? imageUrl,
    required int optionCount,
    int? fromPrice,
    required List<String> examples,
    required List<_izqowhe4.OpcionPublica> options,
  }) = _CategoriaPublicaImpl;

  factory CategoriaPublica.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoriaPublica(
      name: jsonSerialization['name'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      optionCount: jsonSerialization['optionCount'] as int,
      fromPrice: jsonSerialization['fromPrice'] as int?,
      examples: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['examples'],
      ),
      options: _i4vlbx5d.Protocol().deserialize<List<_izqowhe4.OpcionPublica>>(
        jsonSerialization['options'],
      ),
    );
  }

  String name;

  String? imageUrl;

  /// Opciones activas de la categoría.
  int optionCount;

  /// Precio "desde", antes de IVA, en centavos; nulo si no hay precios.
  int? fromPrice;

  /// Hasta tres nombres de opciones como ejemplo.
  List<String> examples;

  List<_izqowhe4.OpcionPublica> options;

  /// Returns a shallow copy of this [CategoriaPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoriaPublica copyWith({
    String? name,
    String? imageUrl,
    int? optionCount,
    int? fromPrice,
    List<String>? examples,
    List<_izqowhe4.OpcionPublica>? options,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoriaPublica',
      'name': name,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'optionCount': optionCount,
      if (fromPrice != null) 'fromPrice': fromPrice,
      'examples': examples.toJson(),
      'options': options.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoriaPublica',
      'name': name,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'optionCount': optionCount,
      if (fromPrice != null) 'fromPrice': fromPrice,
      'examples': examples.toJson(),
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategoriaPublicaImpl extends CategoriaPublica {
  _CategoriaPublicaImpl({
    required String name,
    String? imageUrl,
    required int optionCount,
    int? fromPrice,
    required List<String> examples,
    required List<_izqowhe4.OpcionPublica> options,
  }) : super._(
         name: name,
         imageUrl: imageUrl,
         optionCount: optionCount,
         fromPrice: fromPrice,
         examples: examples,
         options: options,
       );

  /// Returns a shallow copy of this [CategoriaPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoriaPublica copyWith({
    String? name,
    Object? imageUrl = _Undefined,
    int? optionCount,
    Object? fromPrice = _Undefined,
    List<String>? examples,
    List<_izqowhe4.OpcionPublica>? options,
  }) {
    return CategoriaPublica(
      name: name ?? this.name,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      optionCount: optionCount ?? this.optionCount,
      fromPrice: fromPrice is int? ? fromPrice : this.fromPrice,
      examples: examples ?? this.examples.map((e0) => e0).toList(),
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
    );
  }
}
