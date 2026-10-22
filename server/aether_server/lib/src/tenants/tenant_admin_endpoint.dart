import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../users/equipo_endpoint.dart';

/// Alta de planeadores. Solo el super admin de Aether; vive aparte de los
/// endpoints de tenant (ver CLAUDE.md sección 4).
class TenantAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Crea un tenant y la invitación de su primer administrador.
  Future<Tenant> crearTenant(
    Session session,
    String nombre,
    String subdominio,
    String emailAdmin,
    String nombreAdmin,
  ) async {
    final superAdmin = await requerirSuperAdmin(session);

    final sub = subdominio.trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9](?:[a-z0-9-]{1,38}[a-z0-9])$').hasMatch(sub)) {
      throw AetherException(
        code: 'invalid_request',
        message:
            'El subdominio debe tener de 3 a 40 letras, números o guiones.',
      );
    }
    if (nombre.trim().isEmpty || nombreAdmin.trim().isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Faltan nombres.',
      );
    }
    final correo = normalizarCorreo(emailAdmin);

    if (await Tenant.db.findFirstRow(
          session,
          where: (t) => t.subdomain.equals(sub),
        ) !=
        null) {
      throw AetherException(
        code: 'already_exists',
        message: 'Ese subdominio ya está en uso.',
      );
    }
    if (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals(correo),
        ) !=
        null) {
      throw AetherException(
        code: 'already_exists',
        message: 'Ese correo ya tiene una cuenta.',
      );
    }

    return session.db.transaction((tx) async {
      final tenant = await Tenant.db.insertRow(
        session,
        Tenant(name: nombre.trim(), subdomain: sub),
        transaction: tx,
      );
      await AppUser.db.insertRow(
        session,
        AppUser(
          tenantId: tenant.id!,
          email: correo,
          name: nombreAdmin.trim(),
          role: Role.adminPlaneador,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: tenant.id!,
        actor: Actor.aether(superAdmin.id!),
        entity: 'tenant',
        entityId: tenant.id!,
        action: 'create',
        after: {'subdomain': sub, 'adminEmail': correo},
        transaction: tx,
      );
      return tenant;
    });
  }
}
