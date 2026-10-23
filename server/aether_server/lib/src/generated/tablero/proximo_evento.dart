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
import 'package:serverpod/serverpod.dart' as _is;
import '../events/estado_evento.dart' as _iyv6fwux;

/// Un evento de la lista "Próximos eventos" del tablero.
abstract class ProximoEvento
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ProximoEvento._({
    required this.id,
    required this.type,
    required this.date,
    required this.clientName,
    required this.status,
    this.guests,
  });

  factory ProximoEvento({
    required _is.UuidValue id,
    required String type,
    required DateTime date,
    required String clientName,
    required _iyv6fwux.EstadoEvento status,
    int? guests,
  }) = _ProximoEventoImpl;

  factory ProximoEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProximoEvento(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      type: jsonSerialization['type'] as String,
      date: _is.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      clientName: jsonSerialization['clientName'] as String,
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      guests: jsonSerialization['guests'] as int?,
    );
  }

  _is.UuidValue id;

  String type;

  DateTime date;

  String clientName;

  _iyv6fwux.EstadoEvento status;

  /// De la última versión de su cotización; nulo si aún no tiene.
  int? guests;

  /// Returns a shallow copy of this [ProximoEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProximoEvento copyWith({
    _is.UuidValue? id,
    String? type,
    DateTime? date,
    String? clientName,
    _iyv6fwux.EstadoEvento? status,
    int? guests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProximoEvento',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      'clientName': clientName,
      'status': status.toJson(),
      if (guests != null) 'guests': guests,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProximoEvento',
      'id': id.toJson(),
      'type': type,
      'date': date.toJson(),
      'clientName': clientName,
      'status': status.toJson(),
      if (guests != null) 'guests': guests,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProximoEventoImpl extends ProximoEvento {
  _ProximoEventoImpl({
    required _is.UuidValue id,
    required String type,
    required DateTime date,
    required String clientName,
    required _iyv6fwux.EstadoEvento status,
    int? guests,
  }) : super._(
         id: id,
         type: type,
         date: date,
         clientName: clientName,
         status: status,
         guests: guests,
       );

  /// Returns a shallow copy of this [ProximoEvento]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProximoEvento copyWith({
    _is.UuidValue? id,
    String? type,
    DateTime? date,
    String? clientName,
    _iyv6fwux.EstadoEvento? status,
    Object? guests = _Undefined,
  }) {
    return ProximoEvento(
      id: id ?? this.id,
      type: type ?? this.type,
      date: date ?? this.date,
      clientName: clientName ?? this.clientName,
      status: status ?? this.status,
      guests: guests is int? ? guests : this.guests,
    );
  }
}
