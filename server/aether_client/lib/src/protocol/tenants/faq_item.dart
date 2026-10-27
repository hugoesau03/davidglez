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

/// Pregunta frecuente de la pagina web del planeador.
abstract class FaqItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FaqItem._({
    required this.question,
    required this.answer,
  });

  factory FaqItem({
    required String question,
    required String answer,
  }) = _FaqItemImpl;

  factory FaqItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return FaqItem(
      question: jsonSerialization['question'] as String,
      answer: jsonSerialization['answer'] as String,
    );
  }

  String question;

  String answer;

  /// Returns a shallow copy of this [FaqItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FaqItem copyWith({
    String? question,
    String? answer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FaqItem',
      'question': question,
      'answer': answer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FaqItem',
      'question': question,
      'answer': answer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FaqItemImpl extends FaqItem {
  _FaqItemImpl({
    required String question,
    required String answer,
  }) : super._(
         question: question,
         answer: answer,
       );

  /// Returns a shallow copy of this [FaqItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FaqItem copyWith({
    String? question,
    String? answer,
  }) {
    return FaqItem(
      question: question ?? this.question,
      answer: answer ?? this.answer,
    );
  }
}
