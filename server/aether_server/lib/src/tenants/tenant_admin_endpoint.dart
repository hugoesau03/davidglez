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

  /// Todos los planeadores, del más nuevo al más antiguo, con cuántos
  /// usuarios y eventos tiene cada uno.
  Future<List<PlaneadorResumen>> listarPlaneadores(Session session) async {
    await requerirSuperAdmin(session);
    final tenants = await Tenant.db.find(
      session,
      orderByList: (t) => [t.createdAt.desc()],
    );
    final usuarios = await AppUser.db.find(
      session,
      where: (t) => t.tenantId.notEquals(null),
      orderBy: (t) => t.createdAt,
    );
    final eventos = <UuidValue, int>{};
    for (final e in await Event.db.find(session)) {
      eventos[e.tenantId] = (eventos[e.tenantId] ?? 0) + 1;
    }
    return [
      for (final t in tenants)
        () {
          final suyos = usuarios.where((u) => u.tenantId == t.id).toList();
          return PlaneadorResumen(
            tenant: t,
            usuarios: suyos.length,
            usuariosActivos: suyos
                .where((u) => u.active && u.authUserId != null)
                .length,
            eventos: eventos[t.id] ?? 0,
            correoAdmin: suyos
                .where((u) => u.role == Role.adminPlaneador)
                .firstOrNull
                ?.email,
          );
        }(),
    ];
  }

  /// El equipo de un planeador (activos, invitados y desactivados).
  Future<List<AppUser>> usuariosDe(Session session, UuidValue tenantId) async {
    await requerirSuperAdmin(session);
    await _tenant(session, tenantId);
    return AppUser.db.find(
      session,
      where: (t) => t.tenantId.equals(tenantId),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Invita a alguien al equipo de un planeador (admin o coordinador). Entra
  /// la primera vez con ese correo verificado.
  Future<AppUser> invitarUsuario(
    Session session,
    UuidValue tenantId,
    String email,
    String nombre,
    Role rol,
  ) async {
    final superAdmin = await requerirSuperAdmin(session);
    await _tenant(session, tenantId);
    if (!rolesDeEquipo.contains(rol)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Solo se puede invitar como administrador o coordinador.',
      );
    }
    if (nombre.trim().isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Falta el nombre.',
      );
    }
    final correo = normalizarCorreo(email);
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
      final invitado = await AppUser.db.insertRow(
        session,
        AppUser(
          tenantId: tenantId,
          email: correo,
          name: nombre.trim(),
          role: rol,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: tenantId,
        actor: Actor.aether(superAdmin.id!),
        entity: 'app_user',
        entityId: invitado.id!,
        action: 'invite',
        after: {'email': correo, 'role': rol.name},
        transaction: tx,
      );
      return invitado;
    });
  }

  /// Da o quita el acceso a un usuario de un planeador, sin borrar su
  /// historial. Nunca toca a otro super admin.
  Future<AppUser> cambiarAcceso(
    Session session,
    UuidValue appUserId,
    bool activo,
  ) async {
    final superAdmin = await requerirSuperAdmin(session);
    final usuario = await AppUser.db.findById(session, appUserId);
    final tenantId = usuario?.tenantId;
    if (usuario == null || tenantId == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El usuario no existe.',
      );
    }
    return session.db.transaction((tx) async {
      final actualizado = await AppUser.db.updateRow(
        session,
        usuario.copyWith(active: activo, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: tenantId,
        actor: Actor.aether(superAdmin.id!),
        entity: 'app_user',
        entityId: usuario.id!,
        action: activo ? 'reactivate' : 'deactivate',
        before: {'active': usuario.active},
        after: {'active': activo},
        transaction: tx,
      );
      return actualizado;
    });
  }

  Future<Tenant> _tenant(Session session, UuidValue tenantId) async {
    final tenant = await Tenant.db.findById(session, tenantId);
    if (tenant == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El planeador no existe.',
      );
    }
    return tenant;
  }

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
