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

/// La propuesta pendiente tal como la ve el cliente en su portal.
abstract class PortalCambio
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalCambio._({
    required this.description,
    required this.total,
    required this.createdAt,
  });

  factory PortalCambio({
    required String description,
    required int total,
    required DateTime createdAt,
  }) = _PortalCambioImpl;

  factory PortalCambio.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalCambio(
      description: jsonSerialization['description'] as String,
      total: jsonSerialization['total'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String description;

  int total;

  DateTime createdAt;

  /// Returns a shallow copy of this [PortalCambio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalCambio copyWith({
    String? description,
    int? total,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalCambio',
      'description': description,
      'total': total,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalCambio',
      'description': description,
      'total': total,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PortalCambioImpl extends PortalCambio {
  _PortalCambioImpl({
    required String description,
    required int total,
    required DateTime createdAt,
  }) : super._(
         description: description,
         total: total,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PortalCambio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalCambio copyWith({
    String? description,
    int? total,
    DateTime? createdAt,
  }) {
    return PortalCambio(
      description: description ?? this.description,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
