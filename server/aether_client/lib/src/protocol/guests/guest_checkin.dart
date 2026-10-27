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
import '../guests/guest.dart' as _inwk3jth;
import '../tenants/tenant.dart' as _ieya62zs;

/// Entrada de un invitado al evento (puede ser parcial: varias entradas).
abstract class GuestCheckin
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuestCheckin._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.guestId,
    this.guest,
    required this.eventId,
    required this.people,
    this.scannedByUserId,
    DateTime? scannedAt,
  }) : scannedAt = scannedAt ?? DateTime.now();

  factory GuestCheckin({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue guestId,
    _inwk3jth.Guest? guest,
    required _isc.UuidValue eventId,
    required int people,
    _isc.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  }) = _GuestCheckinImpl;

  factory GuestCheckin.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestCheckin(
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
      guestId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['guestId'],
      ),
      guest: jsonSerialization['guest'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_inwk3jth.Guest>(
              jsonSerialization['guest'],
            ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      people: jsonSerialization['people'] as int,
      scannedByUserId: jsonSerialization['scannedByUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['scannedByUserId'],
            ),
      scannedAt: jsonSerialization['scannedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['scannedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _ieya62zs.Tenant? tenant;

  _isc.UuidValue guestId;

  _inwk3jth.Guest? guest;

  _isc.UuidValue eventId;

  int people;

  _isc.UuidValue? scannedByUserId;

  DateTime scannedAt;

  /// Returns a shallow copy of this [GuestCheckin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuestCheckin copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? guestId,
    _inwk3jth.Guest? guest,
    _isc.UuidValue? eventId,
    int? people,
    _isc.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestCheckin',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'guestId': guestId.toJson(),
      if (guest != null) 'guest': guest?.toJson(),
      'eventId': eventId.toJson(),
      'people': people,
      if (scannedByUserId != null) 'scannedByUserId': scannedByUserId?.toJson(),
      'scannedAt': scannedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestCheckin',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'guestId': guestId.toJson(),
      if (guest != null) 'guest': guest?.toJsonForProtocol(),
      'eventId': eventId.toJson(),
      'people': people,
      if (scannedByUserId != null) 'scannedByUserId': scannedByUserId?.toJson(),
      'scannedAt': scannedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestCheckinImpl extends GuestCheckin {
  _GuestCheckinImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required _isc.UuidValue guestId,
    _inwk3jth.Guest? guest,
    required _isc.UuidValue eventId,
    required int people,
    _isc.UuidValue? scannedByUserId,
    DateTime? scannedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         guestId: guestId,
         guest: guest,
         eventId: eventId,
         people: people,
         scannedByUserId: scannedByUserId,
         scannedAt: scannedAt,
       );

  /// Returns a shallow copy of this [GuestCheckin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuestCheckin copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    _isc.UuidValue? guestId,
    Object? guest = _Undefined,
    _isc.UuidValue? eventId,
    int? people,
    Object? scannedByUserId = _Undefined,
    DateTime? scannedAt,
  }) {
    return GuestCheckin(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      guestId: guestId ?? this.guestId,
      guest: guest is _inwk3jth.Guest? ? guest : this.guest?.copyWith(),
      eventId: eventId ?? this.eventId,
      people: people ?? this.people,
      scannedByUserId: scannedByUserId is _isc.UuidValue?
          ? scannedByUserId
          : this.scannedByUserId,
      scannedAt: scannedAt ?? this.scannedAt,
    );
  }
}
