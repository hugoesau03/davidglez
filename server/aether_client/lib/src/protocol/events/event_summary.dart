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

/// Un renglón de la lista de eventos del panel.
abstract class EventSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventSummary._({
    required this.id,
    required this.type,
    required this.date,
    this.place,
    required this.status,
    required this.clientName,
    this.clientPhone,
    this.guests,
    this.coordinatorId,
    this.coordinatorName,
    this.quotedTotal,
    this.paidAmount,
  });

  factory EventSummary({
    required _isc.UuidValue id,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    required String clientName,
    String? clientPhone,
    int? guests,
    _isc.UuidValue? coordinatorId,
    String? coordinatorName,
    int? quotedTotal,
    int? paidAmount,
  }) = _EventSummaryImpl;

  factory EventSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventSummary(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      place: jsonSerialization['place'] as String?,
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      clientName: jsonSerialization['clientName'] as String,
      clientPhone: jsonSerialization['clientPhone'] as String?,
      guests: jsonSerialization['guests'] as int?,
      coordinatorId: jsonSerialization['coordinatorId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['coordinatorId'],
            ),
      coordinatorName: jsonSerialization['coordinatorName'] as String?,
      quotedTotal: jsonSerialization['quotedTotal'] as int?,
      paidAmount: jsonSerialization['paidAmount'] as int?,
    );
  }

  _isc.UuidValue id;

  String type;

  DateTime date;

  String? place;

  _iyv6fwux.EstadoEvento status;

  String clientName;

  String? clientPhone;

  int? guests;

  _isc.UuidValue? coordinatorId;

  String? coordinatorName;

  /// Centavos de la última cotización enviada o aceptada; nulo si no hay o
  /// si quien consulta no ve montos (coordinador).
  int? quotedTotal;

  /// Centavos ya pagados; nulo para quien no ve montos.
  int? paidAmount;

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventSummary copyWith({
    _isc.UuidValue? id,
    String? type,
    DateTime? date,
    String? place,
    _iyv6fwux.EstadoEvento? status,
    String? clientName,
    String? clientPhone,
    int? guests,
    _isc.UuidValue? coordinatorId,
    String? coordinatorName,
    int? quotedTotal,
    int? paidAmount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventSummary',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      if (guests != null) 'guests': guests,
      if (coordinatorId != null) 'coordinatorId': coordinatorId?.toJson(),
      if (coordinatorName != null) 'coordinatorName': coordinatorName,
      if (quotedTotal != null) 'quotedTotal': quotedTotal,
      if (paidAmount != null) 'paidAmount': paidAmount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventSummary',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      if (place != null) 'place': place,
      'status': status.toJson(),
      'clientName': clientName,
      if (clientPhone != null) 'clientPhone': clientPhone,
      if (guests != null) 'guests': guests,
      if (coordinatorId != null) 'coordinatorId': coordinatorId?.toJson(),
      if (coordinatorName != null) 'coordinatorName': coordinatorName,
      if (quotedTotal != null) 'quotedTotal': quotedTotal,
      if (paidAmount != null) 'paidAmount': paidAmount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventSummaryImpl extends EventSummary {
  _EventSummaryImpl({
    required _isc.UuidValue id,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    required String clientName,
    String? clientPhone,
    int? guests,
    _isc.UuidValue? coordinatorId,
    String? coordinatorName,
    int? quotedTotal,
    int? paidAmount,
  }) : super._(
         id: id,
         type: type,
         date: date,
         place: place,
         status: status,
         clientName: clientName,
         clientPhone: clientPhone,
         guests: guests,
         coordinatorId: coordinatorId,
         coordinatorName: coordinatorName,
         quotedTotal: quotedTotal,
         paidAmount: paidAmount,
       );

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventSummary copyWith({
    _isc.UuidValue? id,
    String? type,
    DateTime? date,
    Object? place = _Undefined,
    _iyv6fwux.EstadoEvento? status,
    String? clientName,
    Object? clientPhone = _Undefined,
    Object? guests = _Undefined,
    Object? coordinatorId = _Undefined,
    Object? coordinatorName = _Undefined,
    Object? quotedTotal = _Undefined,
    Object? paidAmount = _Undefined,
  }) {
    return EventSummary(
      id: id ?? this.id,
      type: type ?? this.type,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone is String? ? clientPhone : this.clientPhone,
      guests: guests is int? ? guests : this.guests,
      coordinatorId: coordinatorId is _isc.UuidValue?
          ? coordinatorId
          : this.coordinatorId,
      coordinatorName: coordinatorName is String?
          ? coordinatorName
          : this.coordinatorName,
      quotedTotal: quotedTotal is int? ? quotedTotal : this.quotedTotal,
      paidAmount: paidAmount is int? ? paidAmount : this.paidAmount,
    );
  }
}
