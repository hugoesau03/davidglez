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

/// Un momento del programa tal como lo ve el cliente.
abstract class PortalPrograma
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PortalPrograma._({
    required this.minuteOfDay,
    required this.title,
    this.notes,
  });

  factory PortalPrograma({
    required int minuteOfDay,
    required String title,
    String? notes,
  }) = _PortalProgramaImpl;

  factory PortalPrograma.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalPrograma(
      minuteOfDay: jsonSerialization['minuteOfDay'] as int,
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String?,
    );
  }

  int minuteOfDay;

  String title;

  String? notes;

  /// Returns a shallow copy of this [PortalPrograma]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PortalPrograma copyWith({
    int? minuteOfDay,
    String? title,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalPrograma',
      'minuteOfDay': minuteOfDay,
      'title': title,
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalPrograma',
      'minuteOfDay': minuteOfDay,
      'title': title,
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalProgramaImpl extends PortalPrograma {
  _PortalProgramaImpl({
    required int minuteOfDay,
    required String title,
    String? notes,
  }) : super._(
         minuteOfDay: minuteOfDay,
         title: title,
         notes: notes,
       );

  /// Returns a shallow copy of this [PortalPrograma]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PortalPrograma copyWith({
    int? minuteOfDay,
    String? title,
    Object? notes = _Undefined,
  }) {
    return PortalPrograma(
      minuteOfDay: minuteOfDay ?? this.minuteOfDay,
      title: title ?? this.title,
      notes: notes is String? ? notes : this.notes,
    );
  }
}
