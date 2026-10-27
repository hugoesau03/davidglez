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

/// Un pendiente tal como lo ve el cliente en su portal.
abstract class PortalTarea
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PortalTarea._({
    required this.title,
    this.dueDate,
    required this.done,
  });

  factory PortalTarea({
    required String title,
    DateTime? dueDate,
    required bool done,
  }) = _PortalTareaImpl;

  factory PortalTarea.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalTarea(
      title: jsonSerialization['title'] as String,
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      done: _is.BoolJsonExtension.fromJson(jsonSerialization['done']),
    );
  }

  String title;

  DateTime? dueDate;

  bool done;

  /// Returns a shallow copy of this [PortalTarea]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PortalTarea copyWith({
    String? title,
    DateTime? dueDate,
    bool? done,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalTarea',
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalTarea',
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalTareaImpl extends PortalTarea {
  _PortalTareaImpl({
    required String title,
    DateTime? dueDate,
    required bool done,
  }) : super._(
         title: title,
         dueDate: dueDate,
         done: done,
       );

  /// Returns a shallow copy of this [PortalTarea]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PortalTarea copyWith({
    String? title,
    Object? dueDate = _Undefined,
    bool? done,
  }) {
    return PortalTarea(
      title: title ?? this.title,
      dueDate: dueDate is DateTime? ? dueDate : this.dueDate,
      done: done ?? this.done,
    );
  }
}
