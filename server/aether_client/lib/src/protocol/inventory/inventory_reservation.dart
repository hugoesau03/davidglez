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
import '../inventory/inventory_item.dart' as _igafkanm;
import '../tenants/tenant.dart' as _ieya62zs;

/// Reserva de piezas del inventario para un evento. Se genera al confirmar
/// el evento, a partir de las líneas de la cotización con artículo de inventario.
abstract class InventoryReservation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InventoryReservation._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.itemId,
    this.item,
    required this.eventId,
    this.event,
    required this.quantity,
    required this.outDate,
    required this.returnDate,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory InventoryReservation({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue itemId,
    _igafkanm.InventoryItem? item,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
    DateTime? createdAt,
  }) = _InventoryReservationImpl;

  factory InventoryReservation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return InventoryReservation(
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
      itemId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      item: jsonSerialization['item'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_igafkanm.InventoryItem>(
              jsonSerialization['item'],
            ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      event: jsonSerialization['event'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inam5zsn.Event>(
              jsonSerialization['event'],
            ),
      quantity: jsonSerialization['quantity'] as int,
      outDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['outDate'],
      ),
      returnDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['returnDate'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue itemId;

  _igafkanm.InventoryItem? item;

  _isc.UuidValue eventId;

  _inam5zsn.Event? event;

  int quantity;

  /// Salida y regreso, sin hora (incluyen montaje y recolección).
  DateTime outDate;

  DateTime returnDate;

  DateTime createdAt;

  /// Returns a shallow copy of this [InventoryReservation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InventoryReservation copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? itemId,
    _igafkanm.InventoryItem? item,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryReservation',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'itemId': itemId.toJson(),
      if (item != null) 'item': item?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryReservation',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'itemId': itemId.toJson(),
      if (item != null) 'item': item?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'quantity': quantity,
      'outDate': outDate.toJson(),
      'returnDate': returnDate.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryReservationImpl extends InventoryReservation {
  _InventoryReservationImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue itemId,
    _igafkanm.InventoryItem? item,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required int quantity,
    required DateTime outDate,
    required DateTime returnDate,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         itemId: itemId,
         item: item,
         eventId: eventId,
         event: event,
         quantity: quantity,
         outDate: outDate,
         returnDate: returnDate,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InventoryReservation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InventoryReservation copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? itemId,
    Object? item = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    int? quantity,
    DateTime? outDate,
    DateTime? returnDate,
    DateTime? createdAt,
  }) {
    return InventoryReservation(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      itemId: itemId ?? this.itemId,
      item: item is _igafkanm.InventoryItem? ? item : this.item?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      quantity: quantity ?? this.quantity,
      outDate: outDate ?? this.outDate,
      returnDate: returnDate ?? this.returnDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
