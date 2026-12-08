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

/// Día que el planeador cerró a mano desde la agenda. Solo estos días salen
/// ocupados en el calendario público; los eventos ya no cierran fechas solos.
abstract class ClosedDay
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClosedDay._({
    this.id,
    required this.tenantId,
    this.tenant,
    required this.date,
    this.note,
    this.closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ClosedDay({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required DateTime date,
    String? note,
    _isc.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ClosedDayImpl;

  factory ClosedDay.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClosedDay(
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
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      note: jsonSerialization['note'] as String?,
      closedByUserId: jsonSerialization['closedByUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['closedByUserId'],
            ),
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

  /// Medianoche UTC del día cerrado, como las fechas de evento.
  DateTime date;

  /// Motivo interno; nunca se muestra en la página pública.
  String? note;

  _isc.UuidValue? closedByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ClosedDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClosedDay copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    DateTime? date,
    String? note,
    _isc.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClosedDay',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (closedByUserId != null) 'closedByUserId': closedByUserId?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClosedDay',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (closedByUserId != null) 'closedByUserId': closedByUserId?.toJson(),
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

class _ClosedDayImpl extends ClosedDay {
  _ClosedDayImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    _ieya62zs.Tenant? tenant,
    required DateTime date,
    String? note,
    _isc.UuidValue? closedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         date: date,
         note: note,
         closedByUserId: closedByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ClosedDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClosedDay copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    Object? tenant = _Undefined,
    DateTime? date,
    Object? note = _Undefined,
    Object? closedByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClosedDay(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      date: date ?? this.date,
      note: note is String? ? note : this.note,
      closedByUserId: closedByUserId is _isc.UuidValue?
          ? closedByUserId
          : this.closedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
