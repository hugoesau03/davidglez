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
import '../events/estado_evento.dart' as _iyv6fwux;

/// Resumen de un evento para el expediente del panel (P5).
abstract class EventDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventDetail._({
    required this.id,
    required this.type,
    required this.date,
    this.place,
    required this.status,
    required this.clientId,
    required this.clientName,
    this.clientPhone,
    this.clientEmail,
    this.coordinatorName,
    this.coordinatorId,
    this.quoteFormName,
    this.guests,
    this.notes,
  });

  factory EventDetail({
    required _isc.UuidValue id,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    required _isc.UuidValue clientId,
    required String clientName,
    String? clientPhone,
    String? clientEmail,
    String? coordinatorName,
    _isc.UuidValue? coordinatorId,
    String? quoteFormName,
    int? guests,
    String? notes,
  }) = _EventDetailImpl;

  factory EventDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventDetail(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      clientId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['clientId'],
      ),
      clientName: jsonSerialization['clientName'] as String,
      clientPhone: jsonSerialization['clientPhone'] as String?,
      clientEmail: jsonSerialization['clientEmail'] as String?,
      coordinatorName: jsonSerialization['coordinatorName'] as String?,
      coordinatorId: jsonSerialization['coordinatorId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['coordinatorId'],
            ),
      quoteFormName: jsonSerialization['quoteFormName'] as String?,
      guests: jsonSerialization['guests'] as int?,
      notes: jsonSerialization['notes'] as String?,
    );
  }

  _isc.UuidValue id;

  String type;

  DateTime date;

  String? place;

  _iyv6fwux.EstadoEvento status;

  /// Para abrir su perfil desde el expediente.
  _isc.UuidValue clientId;

  String clientName;

  String? clientPhone;

  String? clientEmail;

  String? coordinatorName;

  _isc.UuidValue? coordinatorId;

  String? quoteFormName;

  int? guests;

  String? notes;

  /// Returns a shallow copy of this [EventDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventDetail copyWith({
    _isc.UuidValue? id,
    String? type,
    DateTime? date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    _isc.UuidValue? clientId,
    String? clientName,
    String? clientPhone,
    String? clientEmail,
    String? coordinatorName,
    _isc.UuidValue? coordinatorId,
    String? quoteFormName,
    int? guests,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventDetail',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      'clientId': clientId.toJson(),
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      if (clientEmail != null) 'clientEmail': clientEmail,
      if (coordinatorName != null) 'coordinatorName': coordinatorName,
      if (coordinatorId != null) 'coordinatorId': coordinatorId?.toJson(),
      if (quoteFormName != null) 'quoteFormName': quoteFormName,
      if (guests != null) 'guests': guests,
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventDetail',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      'clientId': clientId.toJson(),
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      if (clientEmail != null) 'clientEmail': clientEmail,
      if (coordinatorName != null) 'coordinatorName': coordinatorName,
      if (coordinatorId != null) 'coordinatorId': coordinatorId?.toJson(),
      if (quoteFormName != null) 'quoteFormName': quoteFormName,
      if (guests != null) 'guests': guests,
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventDetailImpl extends EventDetail {
  _EventDetailImpl({
    required _isc.UuidValue id,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    required _isc.UuidValue clientId,
    required String clientName,
    String? clientPhone,
    String? clientEmail,
    String? coordinatorName,
    _isc.UuidValue? coordinatorId,
    String? quoteFormName,
    int? guests,
    String? notes,
  }) : super._(
         id: id,
         type: type,
         date: date,
         place: place,
         status: status,
         clientId: clientId,
         clientName: clientName,
         clientPhone: clientPhone,
         clientEmail: clientEmail,
         coordinatorName: coordinatorName,
         coordinatorId: coordinatorId,
         quoteFormName: quoteFormName,
         guests: guests,
         notes: notes,
       );

  /// Returns a shallow copy of this [EventDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventDetail copyWith({
    _isc.UuidValue? id,
    String? type,
    DateTime? date,
    Object? place = _Undefined,
    _iyv6fwux.EstadoEvento? status,
    _isc.UuidValue? clientId,
    String? clientName,
    Object? clientPhone = _Undefined,
    Object? clientEmail = _Undefined,
    Object? coordinatorName = _Undefined,
    Object? coordinatorId = _Undefined,
    Object? quoteFormName = _Undefined,
    Object? guests = _Undefined,
    Object? notes = _Undefined,
  }) {
    return EventDetail(
      id: id ?? this.id,
      type: type ?? this.type,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone is String? ? clientPhone : this.clientPhone,
      clientEmail: clientEmail is String? ? clientEmail : this.clientEmail,
      coordinatorName: coordinatorName is String?
          ? coordinatorName
          : this.coordinatorName,
      coordinatorId: coordinatorId is _isc.UuidValue?
          ? coordinatorId
          : this.coordinatorId,
      quoteFormName: quoteFormName is String?
          ? quoteFormName
          : this.quoteFormName,
      guests: guests is int? ? guests : this.guests,
      notes: notes is String? ? notes : this.notes,
    );
  }
}
