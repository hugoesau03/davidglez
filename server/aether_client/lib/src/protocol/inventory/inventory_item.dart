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
import '../tenants/tenant.dart' as _ieya62zs;

/// Artículo del inventario de mobiliario. Ver CLAUDE.md secciones 9 y 11.
/// Los artículos no se borran: se marcan como inactivos.
abstract class InventoryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InventoryItem._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.category,
    this.photoUrl,
    required this.total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : cost = cost ?? 0,
       inMaintenance = inMaintenance ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory InventoryItem({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? category,
    String? photoUrl,
    required int total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _InventoryItemImpl;

  factory InventoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryItem(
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
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String?,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      total: jsonSerialization['total'] as int,
      cost: jsonSerialization['cost'] as int?,
      inMaintenance: jsonSerialization['inMaintenance'] as int?,
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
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

  String name;

  String? category;

  /// Foto del artículo (link público).
  String? photoUrl;

  /// Piezas que posee el planeador.
  int total;

  /// Costo por pieza, en centavos.
  int cost;

  /// Piezas fuera de servicio.
  int inMaintenance;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InventoryItem copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    String? category,
    String? photoUrl,
    int? total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (category != null) 'category': category,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'total': total,
      'cost': cost,
      'inMaintenance': inMaintenance,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (category != null) 'category': category,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'total': total,
      'cost': cost,
      'inMaintenance': inMaintenance,
      'active': active,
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

class _InventoryItemImpl extends InventoryItem {
  _InventoryItemImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    String? category,
    String? photoUrl,
    required int total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         category: category,
         photoUrl: photoUrl,
         total: total,
         cost: cost,
         inMaintenance: inMaintenance,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InventoryItem copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? category = _Undefined,
    Object? photoUrl = _Undefined,
    int? total,
    int? cost,
    int? inMaintenance,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      category: category is String? ? category : this.category,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      total: total ?? this.total,
      cost: cost ?? this.cost,
      inMaintenance: inMaintenance ?? this.inMaintenance,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
