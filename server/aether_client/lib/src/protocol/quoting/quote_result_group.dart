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

/// Subtotal de una categoría dentro del resultado de una cotización.
abstract class QuoteResultGroup
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteResultGroup._({
    required this.categoryId,
    required this.name,
    required this.subtotal,
  });

  factory QuoteResultGroup({
    required _isc.UuidValue categoryId,
    required String name,
    required int subtotal,
  }) = _QuoteResultGroupImpl;

  factory QuoteResultGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteResultGroup(
      categoryId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      name: jsonSerialization['name'] as String,
      subtotal: jsonSerialization['subtotal'] as int,
    );
  }

  _isc.UuidValue categoryId;

  String name;

  /// Centavos.
  int subtotal;

  /// Returns a shallow copy of this [QuoteResultGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteResultGroup copyWith({
    _isc.UuidValue? categoryId,
    String? name,
    int? subtotal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteResultGroup',
      'categoryId': categoryId.toJson(),
      'name': name,
      'subtotal': subtotal,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteResultGroup',
      'categoryId': categoryId.toJson(),
      'name': name,
      'subtotal': subtotal,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuoteResultGroupImpl extends QuoteResultGroup {
  _QuoteResultGroupImpl({
    required _isc.UuidValue categoryId,
    required String name,
    required int subtotal,
  }) : super._(
         categoryId: categoryId,
         name: name,
         subtotal: subtotal,
       );

  /// Returns a shallow copy of this [QuoteResultGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteResultGroup copyWith({
    _isc.UuidValue? categoryId,
    String? name,
    int? subtotal,
  }) {
    return QuoteResultGroup(
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      subtotal: subtotal ?? this.subtotal,
    );
  }
}
