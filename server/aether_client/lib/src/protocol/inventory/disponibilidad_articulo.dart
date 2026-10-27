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
import '../inventory/inventory_item.dart' as _igafkanm;

/// Un artículo con su disponibilidad en una fecha (P-inventario).
abstract class DisponibilidadArticulo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DisponibilidadArticulo._({
    required this.item,
    required this.reserved,
    required this.available,
  });

  factory DisponibilidadArticulo({
    required _igafkanm.InventoryItem item,
    required int reserved,
    required int available,
  }) = _DisponibilidadArticuloImpl;

  factory DisponibilidadArticulo.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DisponibilidadArticulo(
      item: _i4vlbx5d.Protocol().deserialize<_igafkanm.InventoryItem>(
        jsonSerialization['item'],
      ),
      reserved: jsonSerialization['reserved'] as int,
      available: jsonSerialization['available'] as int,
    );
  }

  _igafkanm.InventoryItem item;

  /// Piezas reservadas por eventos que se traslapan con la fecha.
  int reserved;

  /// total - mantenimiento - reservado; negativo significa faltante.
  int available;

  /// Returns a shallow copy of this [DisponibilidadArticulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DisponibilidadArticulo copyWith({
    _igafkanm.InventoryItem? item,
    int? reserved,
    int? available,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DisponibilidadArticulo',
      'item': item.toJson(),
      'reserved': reserved,
      'available': available,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DisponibilidadArticulo',
      'item': item.toJsonForProtocol(),
      'reserved': reserved,
      'available': available,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DisponibilidadArticuloImpl extends DisponibilidadArticulo {
  _DisponibilidadArticuloImpl({
    required _igafkanm.InventoryItem item,
    required int reserved,
    required int available,
  }) : super._(
         item: item,
         reserved: reserved,
         available: available,
       );

  /// Returns a shallow copy of this [DisponibilidadArticulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DisponibilidadArticulo copyWith({
    _igafkanm.InventoryItem? item,
    int? reserved,
    int? available,
  }) {
    return DisponibilidadArticulo(
      item: item ?? this.item.copyWith(),
      reserved: reserved ?? this.reserved,
      available: available ?? this.available,
    );
  }
}
