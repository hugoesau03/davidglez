import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Todos los planeadores, para el panel de super admin de Aether.
final planeadoresProvider = FutureProvider.autoDispose<List<PlaneadorResumen>>(
  (ref) => client.tenantAdmin.listarPlaneadores(),
);

/// El equipo de un planeador.
final usuariosDePlaneadorProvider = FutureProvider.autoDispose
    .family<List<AppUser>, UuidValue>(
      (ref, tenantId) => client.tenantAdmin.usuariosDe(tenantId),
    );

/// Acciones del super admin; los tests la reemplazan.
class GestionAether {
  GestionAether(this._ref);

  final Ref _ref;

  Future<void> crearPlaneador(
    String nombre,
    String subdominio,
    String correoAdmin,
    String nombreAdmin,
  ) async {
    await client.tenantAdmin.crearTenant(
      nombre,
      subdominio,
      correoAdmin,
      nombreAdmin,
    );
    _ref.invalidate(planeadoresProvider);
  }

  Future<void> invitar(
    UuidValue tenantId,
    String correo,
    String nombre,
    Role rol,
  ) async {
    await client.tenantAdmin.invitarUsuario(tenantId, correo, nombre, rol);
    _refrescar(tenantId);
  }

  Future<void> cambiarAcceso(
    UuidValue tenantId,
    UuidValue usuarioId,
    bool activo,
  ) async {
    await client.tenantAdmin.cambiarAcceso(usuarioId, activo);
    _refrescar(tenantId);
  }

  void _refrescar(UuidValue tenantId) {
    _ref.invalidate(usuariosDePlaneadorProvider(tenantId));
    _ref.invalidate(planeadoresProvider);
  }
}

final gestionAetherProvider = Provider<GestionAether>(GestionAether.new);
