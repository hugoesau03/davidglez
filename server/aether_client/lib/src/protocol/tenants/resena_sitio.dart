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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Reseña de un cliente en la pagina web del planeador (W1).
abstract class ResenaSitio
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResenaSitio._({
    required this.author,
    required this.text,
    this.eventLabel,
  });

  factory ResenaSitio({
    required String author,
    required String text,
    String? eventLabel,
  }) = _ResenaSitioImpl;

  factory ResenaSitio.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResenaSitio(
      author: jsonSerialization['author'] as String,
      text: jsonSerialization['text'] as String,
      eventLabel: jsonSerialization['eventLabel'] as String?,
    );
  }

  String author;

  String text;

  /// Tipo de evento, como texto libre (p. ej. "Boda").
  String? eventLabel;

  /// Returns a shallow copy of this [ResenaSitio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResenaSitio copyWith({
    String? author,
    String? text,
    String? eventLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResenaSitio',
      'author': author,
      'text': text,
      if (eventLabel != null) 'eventLabel': eventLabel,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResenaSitio',
      'author': author,
      'text': text,
      if (eventLabel != null) 'eventLabel': eventLabel,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResenaSitioImpl extends ResenaSitio {
  _ResenaSitioImpl({
    required String author,
    required String text,
    String? eventLabel,
  }) : super._(
         author: author,
         text: text,
         eventLabel: eventLabel,
       );

  /// Returns a shallow copy of this [ResenaSitio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResenaSitio copyWith({
    String? author,
    String? text,
    Object? eventLabel = _Undefined,
  }) {
    return ResenaSitio(
      author: author ?? this.author,
      text: text ?? this.text,
      eventLabel: eventLabel is String? ? eventLabel : this.eventLabel,
    );
  }
}
