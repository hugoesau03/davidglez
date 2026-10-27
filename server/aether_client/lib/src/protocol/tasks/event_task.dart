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
import '../events/event.dart' as _inam5zsn;
import '../tenants/tenant.dart' as _ieya62zs;

/// Pendiente del checklist de un evento. Ver CLAUDE.md secciones 7 y 11.
abstract class EventTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventTask._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.title,
    this.dueDate,
    bool? done,
    this.doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : done = done ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventTask({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventTaskImpl;

  factory EventTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventTask(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      title: jsonSerialization['title'] as String,
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      done: jsonSerialization['done'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['done']),
      doneAt: jsonSerialization['doneAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['doneAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue eventId;

  _inam5zsn.Event? event;

  String title;

  /// Fecha límite, sin hora.
  DateTime? dueDate;

  bool done;

  DateTime? doneAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [EventTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventTask copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventTask',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventTask',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'title': title,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'done': done,
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventTaskImpl extends EventTask {
  _EventTaskImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String title,
    DateTime? dueDate,
    bool? done,
    DateTime? doneAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         title: title,
         dueDate: dueDate,
         done: done,
         doneAt: doneAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventTask copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    String? title,
    Object? dueDate = _Undefined,
    bool? done,
    Object? doneAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventTask(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      title: title ?? this.title,
      dueDate: dueDate is DateTime? ? dueDate : this.dueDate,
      done: done ?? this.done,
      doneAt: doneAt is DateTime? ? doneAt : this.doneAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
