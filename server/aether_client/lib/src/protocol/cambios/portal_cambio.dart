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
import '../quoting/quote_calculation_request.dart' as _i1660ixf;

/// La propuesta pendiente tal como la ve el cliente en su portal.
abstract class PortalCambio
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalCambio._({
    required this.description,
    required this.total,
    required this.createdAt,
    this.lockedCategoryIds,
    this.proposal,
  });

  factory PortalCambio({
    required String description,
    required int total,
    required DateTime createdAt,
    List<_isc.UuidValue>? lockedCategoryIds,
    _i1660ixf.QuoteCalculationRequest? proposal,
  }) = _PortalCambioImpl;

  factory PortalCambio.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalCambio(
      description: jsonSerialization['description'] as String,
      total: jsonSerialization['total'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      lockedCategoryIds: jsonSerialization['lockedCategoryIds'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_isc.UuidValue>>(
              jsonSerialization['lockedCategoryIds'],
            ),
      proposal: jsonSerialization['proposal'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_i1660ixf.QuoteCalculationRequest>(
              jsonSerialization['proposal'],
            ),
    );
  }

  String description;

  int total;

  DateTime createdAt;

  /// Categorías que ya mandó y están en revisión: no las puede cambiar hasta
  /// que el planeador responda. Las demás las sigue cotizando.
  List<_isc.UuidValue>? lockedCategoryIds;

  /// Lo que eligió (para mostrarlo en su cotizador). Es su propia propuesta.
  _i1660ixf.QuoteCalculationRequest? proposal;

  /// Returns a shallow copy of this [PortalCambio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalCambio copyWith({
    String? description,
    int? total,
    DateTime? createdAt,
    List<_isc.UuidValue>? lockedCategoryIds,
    _i1660ixf.QuoteCalculationRequest? proposal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalCambio',
      'description': description,
      'total': total,
      'createdAt': createdAt.toJson(),
      if (lockedCategoryIds != null)
        'lockedCategoryIds': lockedCategoryIds?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (proposal != null) 'proposal': proposal?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalCambio',
      'description': description,
      'total': total,
      'createdAt': createdAt.toJson(),
      if (lockedCategoryIds != null)
        'lockedCategoryIds': lockedCategoryIds?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (proposal != null) 'proposal': proposal?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalCambioImpl extends PortalCambio {
  _PortalCambioImpl({
    required String description,
    required int total,
    required DateTime createdAt,
    List<_isc.UuidValue>? lockedCategoryIds,
    _i1660ixf.QuoteCalculationRequest? proposal,
  }) : super._(
         description: description,
         total: total,
         createdAt: createdAt,
         lockedCategoryIds: lockedCategoryIds,
         proposal: proposal,
       );

  /// Returns a shallow copy of this [PortalCambio]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalCambio copyWith({
    String? description,
    int? total,
    DateTime? createdAt,
    Object? lockedCategoryIds = _Undefined,
    Object? proposal = _Undefined,
  }) {
    return PortalCambio(
      description: description ?? this.description,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
      lockedCategoryIds: lockedCategoryIds is List<_isc.UuidValue>?
          ? lockedCategoryIds
          : this.lockedCategoryIds?.map((e0) => e0).toList(),
      proposal: proposal is _i1660ixf.QuoteCalculationRequest?
          ? proposal
          : this.proposal?.copyWith(),
    );
  }
}
