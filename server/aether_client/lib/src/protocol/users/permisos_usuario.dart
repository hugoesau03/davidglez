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

/// Lo que puede hacer un usuario (rol coordinador, "Usuario" en la app) de
/// un planeador. El admin del planeador puede todo y no usa esto. Nulo en un
/// usuario = los permisos por omisión (ver `permisosPorOmision`).
abstract class PermisosUsuario
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PermisosUsuario._({
    required this.secciones,
    this.tiposEvento,
    required this.todosLosEventos,
    required this.verDinero,
    required this.editarEventos,
    required this.enviarCotizaciones,
    required this.registrarPagos,
    required this.agendarCitas,
  });

  factory PermisosUsuario({
    required List<String> secciones,
    List<String>? tiposEvento,
    required bool todosLosEventos,
    required bool verDinero,
    required bool editarEventos,
    required bool enviarCotizaciones,
    required bool registrarPagos,
    required bool agendarCitas,
  }) = _PermisosUsuarioImpl;

  factory PermisosUsuario.fromJson(Map<String, dynamic> jsonSerialization) {
    return PermisosUsuario(
      secciones: _i4vlbx5d.Protocol().deserialize<List<String>>(
        jsonSerialization['secciones'],
      ),
      tiposEvento: jsonSerialization['tiposEvento'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['tiposEvento'],
            ),
      todosLosEventos: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['todosLosEventos'],
      ),
      verDinero: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['verDinero'],
      ),
      editarEventos: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['editarEventos'],
      ),
      enviarCotizaciones: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['enviarCotizaciones'],
      ),
      registrarPagos: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['registrarPagos'],
      ),
      agendarCitas: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['agendarCitas'],
      ),
    );
  }

  /// Secciones del panel: eventos, agenda, clientes, checkin, formularios,
  /// inventario, rentabilidad.
  List<String> secciones;

  /// Tipos de evento que ve (boda, xv_anos…); nulo = todos.
  List<String>? tiposEvento;

  /// Falso = solo los eventos que tiene asignados.
  bool todosLosEventos;

  /// Precios, totales, pagos y costos.
  bool verDinero;

  /// Dar de alta eventos y editar sus datos y los de sus clientes.
  bool editarEventos;

  /// Crear y enviar cotizaciones, y aprobar cambios del cliente.
  bool enviarCotizaciones;

  /// Plan de pagos, registrar pagos y recordatorios (exige ver dinero).
  bool registrarPagos;

  /// Agendar, mover y cambiar citas.
  bool agendarCitas;

  /// Returns a shallow copy of this [PermisosUsuario]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PermisosUsuario copyWith({
    List<String>? secciones,
    List<String>? tiposEvento,
    bool? todosLosEventos,
    bool? verDinero,
    bool? editarEventos,
    bool? enviarCotizaciones,
    bool? registrarPagos,
    bool? agendarCitas,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PermisosUsuario',
      'secciones': secciones.toJson(),
      if (tiposEvento != null) 'tiposEvento': tiposEvento?.toJson(),
      'todosLosEventos': todosLosEventos,
      'verDinero': verDinero,
      'editarEventos': editarEventos,
      'enviarCotizaciones': enviarCotizaciones,
      'registrarPagos': registrarPagos,
      'agendarCitas': agendarCitas,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PermisosUsuario',
      'secciones': secciones.toJson(),
      if (tiposEvento != null) 'tiposEvento': tiposEvento?.toJson(),
      'todosLosEventos': todosLosEventos,
      'verDinero': verDinero,
      'editarEventos': editarEventos,
      'enviarCotizaciones': enviarCotizaciones,
      'registrarPagos': registrarPagos,
      'agendarCitas': agendarCitas,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PermisosUsuarioImpl extends PermisosUsuario {
  _PermisosUsuarioImpl({
    required List<String> secciones,
    List<String>? tiposEvento,
    required bool todosLosEventos,
    required bool verDinero,
    required bool editarEventos,
    required bool enviarCotizaciones,
    required bool registrarPagos,
    required bool agendarCitas,
  }) : super._(
         secciones: secciones,
         tiposEvento: tiposEvento,
         todosLosEventos: todosLosEventos,
         verDinero: verDinero,
         editarEventos: editarEventos,
         enviarCotizaciones: enviarCotizaciones,
         registrarPagos: registrarPagos,
         agendarCitas: agendarCitas,
       );

  /// Returns a shallow copy of this [PermisosUsuario]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PermisosUsuario copyWith({
    List<String>? secciones,
    Object? tiposEvento = _Undefined,
    bool? todosLosEventos,
    bool? verDinero,
    bool? editarEventos,
    bool? enviarCotizaciones,
    bool? registrarPagos,
    bool? agendarCitas,
  }) {
    return PermisosUsuario(
      secciones: secciones ?? this.secciones.map((e0) => e0).toList(),
      tiposEvento: tiposEvento is List<String>?
          ? tiposEvento
          : this.tiposEvento?.map((e0) => e0).toList(),
      todosLosEventos: todosLosEventos ?? this.todosLosEventos,
      verDinero: verDinero ?? this.verDinero,
      editarEventos: editarEventos ?? this.editarEventos,
      enviarCotizaciones: enviarCotizaciones ?? this.enviarCotizaciones,
      registrarPagos: registrarPagos ?? this.registrarPagos,
      agendarCitas: agendarCitas ?? this.agendarCitas,
    );
  }
}
