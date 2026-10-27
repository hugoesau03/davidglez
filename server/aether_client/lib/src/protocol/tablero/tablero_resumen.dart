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
import '../tablero/proximo_evento.dart' as _iu6x1eh0;

/// Indicadores del tablero del panel (ver especificación UX/UI, dashboard).
abstract class TableroResumen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TableroResumen._({
    required this.activeEvents,
    required this.prospects,
    required this.completedEvents,
    this.monthRevenue,
    required this.pendingChanges,
    this.overduePayments,
    this.inventoryShortages,
    required this.upcoming,
  });

  factory TableroResumen({
    required int activeEvents,
    required int prospects,
    required int completedEvents,
    int? monthRevenue,
    required int pendingChanges,
    int? overduePayments,
    int? inventoryShortages,
    required List<_iu6x1eh0.ProximoEvento> upcoming,
  }) = _TableroResumenImpl;

  factory TableroResumen.fromJson(Map<String, dynamic> jsonSerialization) {
    return TableroResumen(
      activeEvents: jsonSerialization['activeEvents'] as int,
      prospects: jsonSerialization['prospects'] as int,
      completedEvents: jsonSerialization['completedEvents'] as int,
      monthRevenue: jsonSerialization['monthRevenue'] as int?,
      pendingChanges: jsonSerialization['pendingChanges'] as int,
      overduePayments: jsonSerialization['overduePayments'] as int?,
      inventoryShortages: jsonSerialization['inventoryShortages'] as int?,
      upcoming: _i4vlbx5d.Protocol().deserialize<List<_iu6x1eh0.ProximoEvento>>(
        jsonSerialization['upcoming'],
      ),
    );
  }

  /// Confirmados o en planeación.
  int activeEvents;

  int prospects;

  int completedEvents;

  /// Centavos. Total de cotizaciones aceptadas este mes (mientras no exista
  /// el módulo de pagos). Nulo para quien no ve montos (coordinador).
  int? monthRevenue;

  /// Propuestas de cotización del cliente que esperan aprobación.
  int pendingChanges;

  /// Centavos. Pagos pendientes con fecha límite vencida. Nulo para quien no
  /// ve montos (coordinador).
  int? overduePayments;

  /// Artículos de inventario que faltan en alguna fecha de los próximos 90
  /// días. Nulo para quien no ve inventario (coordinador).
  int? inventoryShortages;

  List<_iu6x1eh0.ProximoEvento> upcoming;

  /// Returns a shallow copy of this [TableroResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TableroResumen copyWith({
    int? activeEvents,
    int? prospects,
    int? completedEvents,
    int? monthRevenue,
    int? pendingChanges,
    int? overduePayments,
    int? inventoryShortages,
    List<_iu6x1eh0.ProximoEvento>? upcoming,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TableroResumen',
      'activeEvents': activeEvents,
      'prospects': prospects,
      'completedEvents': completedEvents,
      if (monthRevenue != null) 'monthRevenue': monthRevenue,
      'pendingChanges': pendingChanges,
      if (overduePayments != null) 'overduePayments': overduePayments,
      if (inventoryShortages != null) 'inventoryShortages': inventoryShortages,
      'upcoming': upcoming.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TableroResumen',
      'activeEvents': activeEvents,
      'prospects': prospects,
      'completedEvents': completedEvents,
      if (monthRevenue != null) 'monthRevenue': monthRevenue,
      'pendingChanges': pendingChanges,
      if (overduePayments != null) 'overduePayments': overduePayments,
      if (inventoryShortages != null) 'inventoryShortages': inventoryShortages,
      'upcoming': upcoming.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TableroResumenImpl extends TableroResumen {
  _TableroResumenImpl({
    required int activeEvents,
    required int prospects,
    required int completedEvents,
    int? monthRevenue,
    required int pendingChanges,
    int? overduePayments,
    int? inventoryShortages,
    required List<_iu6x1eh0.ProximoEvento> upcoming,
  }) : super._(
         activeEvents: activeEvents,
         prospects: prospects,
         completedEvents: completedEvents,
         monthRevenue: monthRevenue,
         pendingChanges: pendingChanges,
         overduePayments: overduePayments,
         inventoryShortages: inventoryShortages,
         upcoming: upcoming,
       );

  /// Returns a shallow copy of this [TableroResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TableroResumen copyWith({
    int? activeEvents,
    int? prospects,
    int? completedEvents,
    Object? monthRevenue = _Undefined,
    int? pendingChanges,
    Object? overduePayments = _Undefined,
    Object? inventoryShortages = _Undefined,
    List<_iu6x1eh0.ProximoEvento>? upcoming,
  }) {
    return TableroResumen(
      activeEvents: activeEvents ?? this.activeEvents,
      prospects: prospects ?? this.prospects,
      completedEvents: completedEvents ?? this.completedEvents,
      monthRevenue: monthRevenue is int? ? monthRevenue : this.monthRevenue,
      pendingChanges: pendingChanges ?? this.pendingChanges,
      overduePayments: overduePayments is int?
          ? overduePayments
          : this.overduePayments,
      inventoryShortages: inventoryShortages is int?
          ? inventoryShortages
          : this.inventoryShortages,
      upcoming: upcoming ?? this.upcoming.map((e0) => e0.copyWith()).toList(),
    );
  }
}
