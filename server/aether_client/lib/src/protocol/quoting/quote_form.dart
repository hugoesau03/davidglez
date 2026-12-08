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
import '../quoting/seleccion_campo.dart' as _i5u3f52g;
import '../tenants/tenant.dart' as _ieya62zs;

/// Formulario de cotización, asignado a uno o varios tipos de evento.
/// Ver CLAUDE.md sección 6.
abstract class QuoteForm
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuoteForm._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.name,
    this.eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    this.items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : guestsLabel = guestsLabel ?? 'Invitados',
       guestsMin = guestsMin ?? 10,
       guestsMax = guestsMax ?? 500,
       guestsStep = guestsStep ?? 1,
       version = version ?? 1,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuoteForm({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuoteFormImpl;

  factory QuoteForm.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuoteForm(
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
      eventTypes: jsonSerialization['eventTypes'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['eventTypes'],
            ),
      guestsLabel: jsonSerialization['guestsLabel'] as String?,
      guestsMin: jsonSerialization['guestsMin'] as int?,
      guestsMax: jsonSerialization['guestsMax'] as int?,
      guestsStep: jsonSerialization['guestsStep'] as int?,
      items: jsonSerialization['items'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<_i5u3f52g.SeleccionCampo>>(
              jsonSerialization['items'],
            ),
      version: jsonSerialization['version'] as int?,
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

  /// Nulo = aplica a cualquier tipo de evento.
  List<String>? eventTypes;

  /// Campo de número de invitados (uno por formulario).
  String guestsLabel;

  int guestsMin;

  int guestsMax;

  int guestsStep;

  /// Plantilla: qué toma del catálogo y qué va fijo. Nulo en los formularios
  /// anteriores al catálogo: usan todas sus categorías y el cliente elige.
  List<_i5u3f52g.SeleccionCampo>? items;

  int version;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QuoteForm]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuoteForm copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    String? name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuoteForm',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'name': name,
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      'guestsLabel': guestsLabel,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'guestsStep': guestsStep,
      if (items != null) 'items': items?.toJson(valueToJson: (v) => v.toJson()),
      'version': version,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuoteForm',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'name': name,
      if (eventTypes != null) 'eventTypes': eventTypes?.toJson(),
      'guestsLabel': guestsLabel,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'guestsStep': guestsStep,
      if (items != null)
        'items': items?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'version': version,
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

class _QuoteFormImpl extends QuoteForm {
  _QuoteFormImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required String name,
    List<String>? eventTypes,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    List<_i5u3f52g.SeleccionCampo>? items,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         name: name,
         eventTypes: eventTypes,
         guestsLabel: guestsLabel,
         guestsMin: guestsMin,
         guestsMax: guestsMax,
         guestsStep: guestsStep,
         items: items,
         version: version,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuoteForm]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuoteForm copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    String? name,
    Object? eventTypes = _Undefined,
    String? guestsLabel,
    int? guestsMin,
    int? guestsMax,
    int? guestsStep,
    Object? items = _Undefined,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuoteForm(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      name: name ?? this.name,
      eventTypes: eventTypes is List<String>?
          ? eventTypes
          : this.eventTypes?.map((e0) => e0).toList(),
      guestsLabel: guestsLabel ?? this.guestsLabel,
      guestsMin: guestsMin ?? this.guestsMin,
      guestsMax: guestsMax ?? this.guestsMax,
      guestsStep: guestsStep ?? this.guestsStep,
      items: items is List<_i5u3f52g.SeleccionCampo>?
          ? items
          : this.items?.map((e0) => e0.copyWith()).toList(),
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
