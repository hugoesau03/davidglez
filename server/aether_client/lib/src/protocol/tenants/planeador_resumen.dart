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

/// Un planeador en el panel de super admin de Aether.
abstract class PlaneadorResumen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaneadorResumen._({
    required this.tenant,
    required this.usuarios,
    required this.usuariosActivos,
    required this.eventos,
    this.correoAdmin,
  });

  factory PlaneadorResumen({
    required _ieya62zs.Tenant tenant,
    required int usuarios,
    required int usuariosActivos,
    required int eventos,
    String? correoAdmin,
  }) = _PlaneadorResumenImpl;

  factory PlaneadorResumen.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaneadorResumen(
      tenant: _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
        jsonSerialization['tenant'],
      ),
      usuarios: jsonSerialization['usuarios'] as int,
      usuariosActivos: jsonSerialization['usuariosActivos'] as int,
      eventos: jsonSerialization['eventos'] as int,
      correoAdmin: jsonSerialization['correoAdmin'] as String?,
    );
  }

  _ieya62zs.Tenant tenant;

  /// Usuarios del equipo (activos e inactivos).
  int usuarios;

  /// Usuarios que ya entraron al menos una vez.
  int usuariosActivos;

  int eventos;

  /// Correo del primer administrador, para contactarlo.
  String? correoAdmin;

  /// Returns a shallow copy of this [PlaneadorResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaneadorResumen copyWith({
    _ieya62zs.Tenant? tenant,
    int? usuarios,
    int? usuariosActivos,
    int? eventos,
    String? correoAdmin,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaneadorResumen',
      'tenant': tenant.toJson(),
      'usuarios': usuarios,
      'usuariosActivos': usuariosActivos,
      'eventos': eventos,
      if (correoAdmin != null) 'correoAdmin': correoAdmin,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaneadorResumen',
      'tenant': tenant.toJsonForProtocol(),
      'usuarios': usuarios,
      'usuariosActivos': usuariosActivos,
      'eventos': eventos,
      if (correoAdmin != null) 'correoAdmin': correoAdmin,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaneadorResumenImpl extends PlaneadorResumen {
  _PlaneadorResumenImpl({
    required _ieya62zs.Tenant tenant,
    required int usuarios,
    required int usuariosActivos,
    required int eventos,
    String? correoAdmin,
  }) : super._(
         tenant: tenant,
         usuarios: usuarios,
         usuariosActivos: usuariosActivos,
         eventos: eventos,
         correoAdmin: correoAdmin,
       );

  /// Returns a shallow copy of this [PlaneadorResumen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaneadorResumen copyWith({
    _ieya62zs.Tenant? tenant,
    int? usuarios,
    int? usuariosActivos,
    int? eventos,
    Object? correoAdmin = _Undefined,
  }) {
    return PlaneadorResumen(
      tenant: tenant ?? this.tenant.copyWith(),
      usuarios: usuarios ?? this.usuarios,
      usuariosActivos: usuariosActivos ?? this.usuariosActivos,
      eventos: eventos ?? this.eventos,
      correoAdmin: correoAdmin is String? ? correoAdmin : this.correoAdmin,
    );
  }
}
