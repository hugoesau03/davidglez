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

/// Ingreso, costo y margen de un evento (solo admin).
abstract class RentabilidadEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RentabilidadEvento._({
    required this.eventId,
    required this.clientName,
    required this.type,
    required this.date,
    required this.status,
    required this.income,
    required this.cost,
    required this.costIsReal,
    required this.margin,
    required this.marginPercent,
  });

  factory RentabilidadEvento({
    required _isc.UuidValue eventId,
    required String clientName,
    required String type,
    required DateTime date,
    required _iyv6fwux.EstadoEvento status,
    required int income,
    required int cost,
    required bool costIsReal,
    required int margin,
    required double marginPercent,
  }) = _RentabilidadEventoImpl;

  factory RentabilidadEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return RentabilidadEvento(
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      clientName: jsonSerialization['clientName'] as String,
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      status: _iyv6fwux.EstadoEvento.fromJson(
        (jsonSerialization['status'] as String),
      ),
      income: jsonSerialization['income'] as int,
      cost: jsonSerialization['cost'] as int,
      costIsReal: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['costIsReal'],
      ),
      margin: jsonSerialization['margin'] as int,
      marginPercent: (jsonSerialization['marginPercent'] as num).toDouble(),
    );
  }

  _isc.UuidValue eventId;

  String clientName;

  String type;

  DateTime date;

  _iyv6fwux.EstadoEvento status;

  /// Cotización aceptada, sin IVA (centavos).
  int income;

  /// Costos registrados o, si no hay, el estimado de las opciones.
  int cost;

  /// Verdadero si el costo viene de costos registrados.
  bool costIsReal;

  int margin;

  /// Margen sobre el ingreso, en puntos porcentuales (0 si no hay ingreso).
  double marginPercent;

  /// Returns a shallow copy of this [RentabilidadEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RentabilidadEvento copyWith({
    _isc.UuidValue? eventId,
    String? clientName,
    String? type,
    DateTime? date,
    _iyv6fwux.EstadoEvento? status,
    int? income,
    int? cost,
    bool? costIsReal,
    int? margin,
    double? marginPercent,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentabilidadEvento',
      'eventId': eventId.toJson(),
      'clientName': clientName,
      'type': type,
      'date': date.toJson(),
      'status': status.toJson(),
      'income': income,
      'cost': cost,
      'costIsReal': costIsReal,
      'margin': margin,
      'marginPercent': marginPercent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentabilidadEvento',
      'eventId': eventId.toJson(),
      'clientName': clientName,
      'type': type,
      'date': date.toJson(),
      'status': status.toJson(),
      'income': income,
      'cost': cost,
      'costIsReal': costIsReal,
      'margin': margin,
      'marginPercent': marginPercent,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RentabilidadEventoImpl extends RentabilidadEvento {
  _RentabilidadEventoImpl({
    required _isc.UuidValue eventId,
    required String clientName,
    required String type,
    required DateTime date,
    required _iyv6fwux.EstadoEvento status,
    required int income,
    required int cost,
    required bool costIsReal,
    required int margin,
    required double marginPercent,
  }) : super._(
         eventId: eventId,
         clientName: clientName,
         type: type,
         date: date,
         status: status,
         income: income,
         cost: cost,
         costIsReal: costIsReal,
         margin: margin,
         marginPercent: marginPercent,
       );

  /// Returns a shallow copy of this [RentabilidadEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RentabilidadEvento copyWith({
    _isc.UuidValue? eventId,
    String? clientName,
    String? type,
    DateTime? date,
    _iyv6fwux.EstadoEvento? status,
    int? income,
    int? cost,
    bool? costIsReal,
    int? margin,
    double? marginPercent,
  }) {
    return RentabilidadEvento(
      eventId: eventId ?? this.eventId,
      clientName: clientName ?? this.clientName,
      type: type ?? this.type,
      date: date ?? this.date,
      status: status ?? this.status,
      income: income ?? this.income,
      cost: cost ?? this.cost,
      costIsReal: costIsReal ?? this.costIsReal,
      margin: margin ?? this.margin,
      marginPercent: marginPercent ?? this.marginPercent,
    );
  }
}
