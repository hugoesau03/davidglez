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

  /// Genera el link del portal del cliente para compartirlo por WhatsApp.
  /// Generar uno nuevo invalida el anterior.
  Future<PortalLink> generarLinkPortal(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);

    final token = nuevoTokenDePortal();
    final ahora = DateTime.now().toUtc();
    final referencia = evento.date.isAfter(ahora) ? evento.date : ahora;
    final vence = referencia.add(vigenciaDespuesDelEvento);

    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          portalTokenHash: hashDeTokenDePortal(session, token),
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
