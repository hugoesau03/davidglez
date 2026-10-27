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

/// Costo real de un evento (proveedor, concepto, monto). Ver CLAUDE.md sección 9.
abstract class EventCost
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventCost._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    this.vendorName,
    required this.concept,
    this.category,
    required this.amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : paid = paid ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory EventCost({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    required String concept,
    String? category,
    required int amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventCostImpl;

  factory EventCost.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventCost(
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
      vendorName: jsonSerialization['vendorName'] as String?,
      concept: jsonSerialization['concept'] as String,
      category: jsonSerialization['category'] as String?,
      amount: jsonSerialization['amount'] as int,
      paid: jsonSerialization['paid'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['paid']),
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

  String? vendorName;

  String concept;

  String? category;

  /// Centavos, sin IVA.
  int amount;

  bool paid;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [EventCost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventCost copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    String? concept,
    String? category,
    int? amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventCost',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      if (vendorName != null) 'vendorName': vendorName,
      'concept': concept,
      if (category != null) 'category': category,
      'amount': amount,
      'paid': paid,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventCost',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      if (vendorName != null) 'vendorName': vendorName,
      'concept': concept,
      if (category != null) 'category': category,
      'amount': amount,
      'paid': paid,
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

class _EventCostImpl extends EventCost {
  _EventCostImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    String? vendorName,
    required String concept,
    String? category,
    required int amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         vendorName: vendorName,
         concept: concept,
         category: category,
         amount: amount,
         paid: paid,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EventCost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventCost copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    Object? vendorName = _Undefined,
    String? concept,
    Object? category = _Undefined,
    int? amount,
    bool? paid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventCost(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      vendorName: vendorName is String? ? vendorName : this.vendorName,
      concept: concept ?? this.concept,
      category: category is String? ? category : this.category,
      amount: amount ?? this.amount,
      paid: paid ?? this.paid,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
