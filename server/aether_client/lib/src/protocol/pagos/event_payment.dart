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
import '../pagos/estado_pago.dart' as _icjehk7f;
import '../tenants/tenant.dart' as _ieya62zs;

/// Un pago del plan de pagos de un evento. Ver CLAUDE.md secciones 5 y 11.
/// Montos en centavos.
abstract class EventPayment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventPayment._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.concept,
    required this.amount,
    required this.dueDate,
    _icjehk7f.EstadoPago? status,
    this.method,
    this.paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _icjehk7f.EstadoPago.pendiente,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventPayment({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String concept,
    required int amount,
    required DateTime dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventPaymentImpl;

  factory EventPayment.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventPayment(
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
      concept: jsonSerialization['concept'] as String,
      amount: jsonSerialization['amount'] as int,
      dueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['dueDate'],
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _icjehk7f.EstadoPago.fromJson(
              (jsonSerialization['status'] as String),
            ),
      method: jsonSerialization['method'] as String?,
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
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

  String concept;

  int amount;

  /// Fecha límite, sin hora.
  DateTime dueDate;

  _icjehk7f.EstadoPago status;

  /// "efectivo", "transferencia", "tarjeta"...
  String? method;

  DateTime? paidAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [EventPayment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventPayment copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? concept,
    int? amount,
    DateTime? dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventPayment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'status': status.toJson(),
      if (method != null) 'method': method,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventPayment',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate.toJson(),
      'status': status.toJson(),
      if (method != null) 'method': method,
      if (paidAt != null) 'paidAt': paidAt?.toJson(),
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

class _EventPaymentImpl extends EventPayment {
  _EventPaymentImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String concept,
    required int amount,
    required DateTime dueDate,
    _icjehk7f.EstadoPago? status,
    String? method,
    DateTime? paidAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         concept: concept,
         amount: amount,
         dueDate: dueDate,
         status: status,
         method: method,
         paidAt: paidAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventPayment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventPayment copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    String? concept,
    int? amount,
    DateTime? dueDate,
    _icjehk7f.EstadoPago? status,
    Object? method = _Undefined,
    Object? paidAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventPayment(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      method: method is String? ? method : this.method,
      paidAt: paidAt is DateTime? ? paidAt : this.paidAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
