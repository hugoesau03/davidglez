import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../portal/portal_tokens.dart';

/// Cuenta propia, invitaciones al equipo y links del portal.
class EquipoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// El AppUser de la sesión. La primera llamada tras iniciar sesión vincula
  /// la cuenta con la invitación que tenga el mismo correo.
  Future<AppUser> yo(Session session) => usuarioAutenticado(session);

  /// Invita a alguien al equipo del tenant. Solo el admin del planeador.
  Future<AppUser> invitar(
    Session session,
    String email,
    String nombre,
    Role rol,
  ) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    if (!rolesDeEquipo.contains(rol)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Solo se puede invitar como administrador o coordinador.',
      );
    }
    final correo = normalizarCorreo(email);
    if (nombre.trim().isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Falta el nombre.',
      );
    }

    final existente = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(correo),
    );
    if (existente != null) {
      throw AetherException(
        code: 'already_exists',
        message: 'Ese correo ya tiene una cuenta.',
      );
    }

    return session.db.transaction((tx) async {
      final invitado = await AppUser.db.insertRow(
        session,
        AppUser(
          tenantId: ctx.tenantId,
          email: correo,
          name: nombre.trim(),
          role: rol,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'app_user',
        entityId: invitado.id!,
        action: 'invite',
        after: {'email': correo, 'role': rol.name},
        transaction: tx,
      );
      return invitado;
    });
  }

  /// El equipo del tenant (activos e inactivos). Solo el admin.
  Future<List<AppUser>> listar(Session session) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    return AppUser.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  /// Cambia el rol de alguien del equipo (admin o coordinador). Un admin no
  /// puede cambiar su propio rol, para que el tenant nunca se quede sin admin.
  Future<AppUser> cambiarRol(
    Session session,
    UuidValue appUserId,
    Role rol,
  ) => _cambiar(session, appUserId, rol: rol);

  /// Devuelve el acceso a alguien que se había desactivado.
  Future<AppUser> reactivar(Session session, UuidValue appUserId) =>
      _cambiar(session, appUserId, activo: true);

  Future<AppUser> _cambiar(
    Session session,
    UuidValue appUserId, {
    Role? rol,
    bool? activo,
  }) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    if (rol != null && !rolesDeEquipo.contains(rol)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Solo puede ser administrador o coordinador.',
      );
    }
    if (rol != null && appUserId == ctx.userId) {
      throw AetherException(
        code: 'invalid_request',
        message: 'No puedes cambiar tu propio rol.',
      );
    }
    final usuario = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.id.equals(appUserId) & t.tenantId.equals(ctx.tenantId),
    );
    if (usuario == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El usuario no existe.',
      );
    }
    return session.db.transaction((tx) async {
      final actualizado = await AppUser.db.updateRow(
        session,
        usuario.copyWith(
          role: rol ?? usuario.role,
          active: activo ?? usuario.active,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'app_user',
        entityId: usuario.id!,
        action: rol != null ? 'change_role' : 'reactivate',
        before: {'role': usuario.role.name, 'active': usuario.active},
        after: {'role': actualizado.role.name, 'active': actualizado.active},
        transaction: tx,
      );
      return actualizado;
    });
  }

  /// Quita el acceso a alguien del equipo sin borrar su historial.
  Future<AppUser> desactivar(Session session, UuidValue appUserId) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    if (appUserId == ctx.userId) {
      throw AetherException(
        code: 'invalid_request',
        message: 'No puedes quitarte el acceso a ti mismo.',
      );
    }
    final usuario = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.id.equals(appUserId) & t.tenantId.equals(ctx.tenantId),
    );
    if (usuario == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El usuario no existe.',
      );
    }

    return session.db.transaction((tx) async {
      final actualizado = await AppUser.db.updateRow(
        session,
        usuario.copyWith(active: false, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'app_user',
        entityId: usuario.id!,
        action: 'deactivate',
        before: {'active': usuario.active},
        after: {'active': false},
        transaction: tx,
      );
      return actualizado;
    });
  }

  /// Lo que puede hacer un usuario (no admin) del equipo: secciones, tipos de
  /// evento, alcance, dinero y acciones. Solo el admin.
  Future<AppUser> cambiarPermisos(
    Session session,
    UuidValue appUserId,
    PermisosUsuario permisos,
  ) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    final usuario = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.id.equals(appUserId) & t.tenantId.equals(ctx.tenantId),
    );
    if (usuario == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El usuario no existe.',
      );
    }
    if (usuario.role != Role.coordinador) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El administrador siempre puede todo.',
      );
    }
    final secciones = {...permisos.secciones};
    if (!seccionesConPermiso.containsAll(secciones)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Hay una sección que no existe.',
      );
    }
    if (permisos.registrarPagos && !permisos.verDinero) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Para registrar pagos tiene que poder ver dinero.',
      );
    }
    final tipos = permisos.tiposEvento;
    final limpios = permisos.copyWith(
      secciones: [
        for (final s in seccionesConPermiso)
          if (secciones.contains(s)) s,
      ],
      // Ningún tipo marcado no significa "todos": se guarda la lista vacía.
      tiposEvento: tipos == null ? null : {...tipos}.toList(),
    );

    return session.db.transaction((tx) async {
      final actualizado = await AppUser.db.updateRow(
        session,
        usuario.copyWith(
          permissions: limpios,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'app_user',
        entityId: usuario.id!,
        action: 'change_permissions',
        before: (usuario.permissions ?? permisosPorOmision).toJson(),
        after: limpios.toJson(),
        transaction: tx,
      );
      return actualizado;
    });
  }

  /// Genera el link del portal del cliente para compartirlo por WhatsApp.
  /// Generar uno nuevo invalida el anterior.
  Future<PortalLink> generarLinkPortal(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);

    final link = emitirLinkDePortal(session, evento.date);
    final token = link.token;
    final vence = link.expiresAt;
    final ahora = DateTime.now().toUtc();

    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          portalTokenHash: link.hash,
          portalTokenExpiresAt: vence,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'portal_link_generated',
        after: {'expiresAt': vence.toIso8601String()},
        transaction: tx,
      );
    });

    return PortalLink(eventId: evento.id!, token: token, expiresAt: vence);
  }
}

String normalizarCorreo(String email) {
  final correo = email.trim().toLowerCase();
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(correo)) {
    throw AetherException(
      code: 'invalid_request',
      message: 'El correo no es válido.',
    );
  }
  return correo;
}
