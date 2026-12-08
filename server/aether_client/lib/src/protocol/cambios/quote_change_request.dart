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
import '../cambios/estado_cambio.dart' as _i2cg6ts7;
import '../events/event.dart' as _inam5zsn;
import '../tenants/tenant.dart' as _ieya62zs;

/// Cotización que el cliente propone desde el portal; el planeador la aprueba
/// o rechaza (ver CLAUDE.md sección 6, "Flujo de cambios del cliente").
abstract class QuoteChangeRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteChangeRequest._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.eventId,
    this.event,
    required this.proposal,
    required this.description,
    required this.total,
    this.budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    this.resolvedByUserId,
    this.resolvedAt,
    this.quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i2cg6ts7.EstadoCambio.pendiente,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteChangeRequest({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String proposal,
    required String description,
    required int total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _isc.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _isc.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteChangeRequestImpl;

  factory QuoteChangeRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteChangeRequest(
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
      proposal: jsonSerialization['proposal'] as String,
      description: jsonSerialization['description'] as String,
      total: jsonSerialization['total'] as int,
      budgetLabels: jsonSerialization['budgetLabels'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['budgetLabels'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _i2cg6ts7.EstadoCambio.fromJson(
              (jsonSerialization['status'] as String),
            ),
      resolvedByUserId: jsonSerialization['resolvedByUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['resolvedByUserId'],
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      quoteId: jsonSerialization['quoteId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['quoteId']),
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

  /// Las respuestas propuestas (QuoteCalculationRequest en JSON).
  String proposal;

  /// Resumen legible de lo que eligió el cliente.
  String description;

  /// Total oficial calculado por el servidor al recibirla, en centavos.
  int total;

  Map<String, String>? budgetLabels;

  _i2cg6ts7.EstadoCambio status;

  _isc.UuidValue? resolvedByUserId;

  DateTime? resolvedAt;

  /// La cotización creada al aprobar.
  _isc.UuidValue? quoteId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuoteChangeRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteChangeRequest copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? eventId,
    _inam5zsn.Event? event,
    String? proposal,
    String? description,
    int? total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _isc.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _isc.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteChangeRequest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJson(),
      'proposal': proposal,
      'description': description,
      'total': total,
      if (budgetLabels != null) 'budgetLabels': budgetLabels?.toJson(),
      'status': status.toJson(),
      if (resolvedByUserId != null)
        'resolvedByUserId': resolvedByUserId?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteChangeRequest',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      if (event != null) 'event': event?.toJsonForProtocol(),
      'proposal': proposal,
      'description': description,
      'total': total,
      if (budgetLabels != null) 'budgetLabels': budgetLabels?.toJson(),
      'status': status.toJson(),
      if (resolvedByUserId != null)
        'resolvedByUserId': resolvedByUserId?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId?.toJson(),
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

class _QuoteChangeRequestImpl extends QuoteChangeRequest {
  _QuoteChangeRequestImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue eventId,
    _inam5zsn.Event? event,
    required String proposal,
    required String description,
    required int total,
    Map<String, String>? budgetLabels,
    _i2cg6ts7.EstadoCambio? status,
    _isc.UuidValue? resolvedByUserId,
    DateTime? resolvedAt,
    _isc.UuidValue? quoteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         eventId: eventId,
         event: event,
         proposal: proposal,
         description: description,
         total: total,
         budgetLabels: budgetLabels,
         status: status,
         resolvedByUserId: resolvedByUserId,
         resolvedAt: resolvedAt,
         quoteId: quoteId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteChangeRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteChangeRequest copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? eventId,
    Object? event = _Undefined,
    String? proposal,
    String? description,
    int? total,
    Object? budgetLabels = _Undefined,
    _i2cg6ts7.EstadoCambio? status,
    Object? resolvedByUserId = _Undefined,
    Object? resolvedAt = _Undefined,
    Object? quoteId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteChangeRequest(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      eventId: eventId ?? this.eventId,
      event: event is _inam5zsn.Event? ? event : this.event?.copyWith(),
      proposal: proposal ?? this.proposal,
      description: description ?? this.description,
      total: total ?? this.total,
      budgetLabels: budgetLabels is Map<String, String>?
          ? budgetLabels
          : this.budgetLabels?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      status: status ?? this.status,
      resolvedByUserId: resolvedByUserId is _isc.UuidValue?
          ? resolvedByUserId
          : this.resolvedByUserId,
      resolvedAt: resolvedAt is DateTime? ? resolvedAt : this.resolvedAt,
      quoteId: quoteId is _isc.UuidValue? ? quoteId : this.quoteId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
