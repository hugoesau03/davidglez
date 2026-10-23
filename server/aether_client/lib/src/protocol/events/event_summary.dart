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
  });

  factory EventSummary({
    required _isc.UuidValue id,
    required String type,
    required DateTime date,
    String? place,
    required _iyv6fwux.EstadoEvento status,
    required String clientName,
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
    );
  }

  _isc.UuidValue id;

  String type;

  DateTime date;

  String? place;

  _iyv6fwux.EstadoEvento status;

  String clientName;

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
  }) : super._(
         id: id,
         type: type,
         date: date,
         place: place,
         status: status,
         clientName: clientName,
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
  }) {
    return EventSummary(
      id: id ?? this.id,
      type: type ?? this.type,
      date: date ?? this.date,
      place: place is String? ? place : this.place,
      status: status ?? this.status,
      clientName: clientName ?? this.clientName,
    );
  }
}
