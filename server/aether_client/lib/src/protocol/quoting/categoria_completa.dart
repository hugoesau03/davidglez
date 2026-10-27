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
import '../quoting/campo_completo.dart' as _ij2kqkb0;
import '../quoting/quote_category.dart' as _it7lrnj7;

/// Una categoría con sus campos, para el editor de formularios (P14).
abstract class CategoriaCompleta
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoriaCompleta._({
    required this.category,
    required this.fields,
  });

  factory CategoriaCompleta({
    required _it7lrnj7.QuoteCategory category,
    required List<_ij2kqkb0.CampoCompleto> fields,
  }) = _CategoriaCompletaImpl;

  factory CategoriaCompleta.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoriaCompleta(
      category: _i4vlbx5d.Protocol().deserialize<_it7lrnj7.QuoteCategory>(
        jsonSerialization['category'],
      ),
      fields: _i4vlbx5d.Protocol().deserialize<List<_ij2kqkb0.CampoCompleto>>(
        jsonSerialization['fields'],
      ),
    );
  }

  _it7lrnj7.QuoteCategory category;

  List<_ij2kqkb0.CampoCompleto> fields;

  /// Returns a shallow copy of this [CategoriaCompleta]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoriaCompleta copyWith({
    _it7lrnj7.QuoteCategory? category,
    List<_ij2kqkb0.CampoCompleto>? fields,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoriaCompleta',
      'category': category.toJson(),
      'fields': fields.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoriaCompleta',
      'category': category.toJsonForProtocol(),
      'fields': fields.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoriaCompletaImpl extends CategoriaCompleta {
  _CategoriaCompletaImpl({
    required _it7lrnj7.QuoteCategory category,
    required List<_ij2kqkb0.CampoCompleto> fields,
  }) : super._(
         category: category,
         fields: fields,
       );

  /// Returns a shallow copy of this [CategoriaCompleta]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoriaCompleta copyWith({
    _it7lrnj7.QuoteCategory? category,
    List<_ij2kqkb0.CampoCompleto>? fields,
  }) {
    return CategoriaCompleta(
      category: category ?? this.category.copyWith(),
      fields: fields ?? this.fields.map((e0) => e0.copyWith()).toList(),
    );
  }
}
