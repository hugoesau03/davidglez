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
import '../cambios/estado_extra.dart' as _iswzhcbo;

abstract class ExtraEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExtraEvento._({
    this.id,
    required this.tenantId,
    required this.eventId,
    required this.service,
    required this.detail,
    this.inspirationPhotos,
    this.budget,
    this.amount,
    required this.status,
    int? revision,
    required this.history,
    DateTime? updatedAt,
  }) : revision = revision ?? 1,
       updatedAt = updatedAt ?? DateTime.now();

  factory ExtraEvento({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String service,
    required String detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    required _iswzhcbo.EstadoExtra status,
    int? revision,
    required List<String> history,
    DateTime? updatedAt,
  }) = _ExtraEventoImpl;

  factory ExtraEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExtraEvento(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      service: jsonSerialization['service'] as String,
      detail: jsonSerialization['detail'] as String,
      inspirationPhotos: jsonSerialization['inspirationPhotos'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['inspirationPhotos'],
            ),
      budget: jsonSerialization['budget'] as int?,
      amount: jsonSerialization['amount'] as int?,
      status: _iswzhcbo.EstadoExtra.fromJson(
        (jsonSerialization['status'] as String),
      ),
      revision: jsonSerialization['revision'] as int?,
      history: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['history'],
      ),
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

  _isc.UuidValue eventId;

  String service;

  String detail;

  List<String>? inspirationPhotos;

  int? budget;

  int? amount;

  _iswzhcbo.EstadoExtra status;

  int revision;

  List<String> history;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ExtraEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExtraEvento copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? service,
    String? detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    _iswzhcbo.EstadoExtra? status,
    int? revision,
    List<String>? history,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExtraEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'service': service,
      'detail': detail,
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(),
      if (budget != null) 'budget': budget,
      if (amount != null) 'amount': amount,
      'status': status.toJson(),
      'revision': revision,
      'history': history.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExtraEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'service': service,
      'detail': detail,
      if (inspirationPhotos != null)
        'inspirationPhotos': inspirationPhotos?.toJson(),
      if (budget != null) 'budget': budget,
      if (amount != null) 'amount': amount,
      'status': status.toJson(),
      'revision': revision,
      'history': history.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExtraEventoImpl extends ExtraEvento {
  _ExtraEventoImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String service,
    required String detail,
    List<String>? inspirationPhotos,
    int? budget,
    int? amount,
    required _iswzhcbo.EstadoExtra status,
    int? revision,
    required List<String> history,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         eventId: eventId,
         service: service,
         detail: detail,
         inspirationPhotos: inspirationPhotos,
         budget: budget,
         amount: amount,
         status: status,
         revision: revision,
         history: history,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExtraEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExtraEvento copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? service,
    String? detail,
    Object? inspirationPhotos = _Undefined,
    Object? budget = _Undefined,
    Object? amount = _Undefined,
    _iswzhcbo.EstadoExtra? status,
    int? revision,
    List<String>? history,
    DateTime? updatedAt,
  }) {
    return ExtraEvento(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      eventId: eventId ?? this.eventId,
      service: service ?? this.service,
      detail: detail ?? this.detail,
      inspirationPhotos: inspirationPhotos is List<String>?
          ? inspirationPhotos
          : this.inspirationPhotos?.map((e0) => e0).toList(),
      budget: budget is int? ? budget : this.budget,
      amount: amount is int? ? amount : this.amount,
      status: status ?? this.status,
      revision: revision ?? this.revision,
      history: history ?? this.history.map((e0) => e0).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
