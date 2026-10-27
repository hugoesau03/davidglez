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

/// Un movimiento del historial de un evento (P12).
abstract class MovimientoHistorial
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MovimientoHistorial._({
    required this.entity,
    required this.action,
    this.before,
    this.after,
    required this.actor,
    this.actorName,
    required this.createdAt,
  });

  factory MovimientoHistorial({
    required String entity,
    required String action,
    String? before,
    String? after,
    required String actor,
    String? actorName,
    required DateTime createdAt,
  }) = _MovimientoHistorialImpl;

  factory MovimientoHistorial.fromJson(Map<String, dynamic> jsonSerialization) {
    return MovimientoHistorial(
      entity: jsonSerialization['entity'] as String,
      action: jsonSerialization['action'] as String,
      before: jsonSerialization['before'] as String?,
      after: jsonSerialization['after'] as String?,
      actor: jsonSerialization['actor'] as String,
      actorName: jsonSerialization['actorName'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// "event", "quote", "payment", "quote_change_request", "guest"...
  String entity;

  /// "create", "status_change", "paid", "approve"...
  String action;

  String? before;

  String? after;

  /// "team", "aether", "client" o "system".
  String actor;

  /// Nombre de quien lo hizo, si fue del equipo.
  String? actorName;

  DateTime createdAt;

  /// Returns a shallow copy of this [MovimientoHistorial]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MovimientoHistorial copyWith({
    String? entity,
    String? action,
    String? before,
    String? after,
    String? actor,
    String? actorName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MovimientoHistorial',
      'entity': entity,
      'action': action,
      if (before != null) 'before': before,
      if (after != null) 'after': after,
      'actor': actor,
      if (actorName != null) 'actorName': actorName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MovimientoHistorial',
      'entity': entity,
      'action': action,
      if (before != null) 'before': before,
      if (after != null) 'after': after,
      'actor': actor,
      if (actorName != null) 'actorName': actorName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MovimientoHistorialImpl extends MovimientoHistorial {
  _MovimientoHistorialImpl({
    required String entity,
    required String action,
    String? before,
    String? after,
    required String actor,
    String? actorName,
    required DateTime createdAt,
  }) : super._(
         entity: entity,
         action: action,
         before: before,
         after: after,
         actor: actor,
         actorName: actorName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MovimientoHistorial]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MovimientoHistorial copyWith({
    String? entity,
    String? action,
    Object? before = _Undefined,
    Object? after = _Undefined,
    String? actor,
    Object? actorName = _Undefined,
    DateTime? createdAt,
  }) {
    return MovimientoHistorial(
      entity: entity ?? this.entity,
      action: action ?? this.action,
      before: before is String? ? before : this.before,
      after: after is String? ? after : this.after,
      actor: actor ?? this.actor,
      actorName: actorName is String? ? actorName : this.actorName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
