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
import 'package:serverpod/serverpod.dart' as _is;

abstract class CambioMapa
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CambioMapa._({
    required this.id,
    required this.createdAt,
    required this.author,
    required this.description,
  });

  factory CambioMapa({
    required _is.UuidValue id,
    required DateTime createdAt,
    required String author,
    required String description,
  }) = _CambioMapaImpl;

  factory CambioMapa.fromJson(Map<String, dynamic> jsonSerialization) {
    return CambioMapa(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      author: jsonSerialization['author'] as String,
      description: jsonSerialization['description'] as String,
    );
  }

  _is.UuidValue id;

  DateTime createdAt;

  String author;

  String description;

  /// Returns a shallow copy of this [CambioMapa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CambioMapa copyWith({
    _is.UuidValue? id,
    DateTime? createdAt,
    String? author,
    String? description,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CambioMapa',
      'id': id.toJson(),
      'createdAt': createdAt.toJson(),
      'author': author,
      'description': description,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CambioMapa',
      'id': id.toJson(),
      'createdAt': createdAt.toJson(),
      'author': author,
      'description': description,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CambioMapaImpl extends CambioMapa {
  _CambioMapaImpl({
    required _is.UuidValue id,
    required DateTime createdAt,
    required String author,
    required String description,
  }) : super._(
         id: id,
         createdAt: createdAt,
         author: author,
         description: description,
       );

  /// Returns a shallow copy of this [CambioMapa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CambioMapa copyWith({
    _is.UuidValue? id,
    DateTime? createdAt,
    String? author,
    String? description,
  }) {
    return CambioMapa(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      author: author ?? this.author,
      description: description ?? this.description,
    );
  }
}
