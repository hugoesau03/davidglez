import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Quién hace la petición desde el panel. El tenant sale siempre de aquí,
/// nunca de los parámetros (ver CLAUDE.md secciones 1 y 4).
class ContextoEquipo {
  ContextoEquipo(this.usuario);

  final AppUser usuario;

  UuidValue get tenantId => usuario.tenantId!;
  UuidValue get userId => usuario.id!;

  /// Los coordinadores no ven costos ni reportes financieros.
  bool get veCostos => usuario.role == Role.adminPlaneador;
}

const Set<Role> rolesDeEquipo = {Role.adminPlaneador, Role.coordinador};

/// Exige un usuario del equipo de un planeador con uno de los [roles].
Future<ContextoEquipo> requerirEquipo(
  Session session, {
  Set<Role> roles = rolesDeEquipo,
}) async {
  final usuario = await usuarioAutenticado(session);
  if (usuario.tenantId == null || !roles.contains(usuario.role)) {
    throw AetherException(
      code: 'forbidden',
      message: 'No tienes permiso para esta acción.',
    );
  }
  return ContextoEquipo(usuario);
}

/// Exige el rol super admin de Aether, que no pertenece a ningún tenant.
Future<AppUser> requerirSuperAdmin(Session session) async {
  final usuario = await usuarioAutenticado(session);
  if (usuario.role != Role.superAdmin || usuario.tenantId != null) {
    throw AetherException(
      code: 'forbidden',
      message: 'No tienes permiso para esta acción.',
    );
  }
  return usuario;
}

/// El AppUser de la sesión. La primera vez que alguien inicia sesión, se
/// vincula con el AppUser que un admin creó con su mismo correo verificado.
Future<AppUser> usuarioAutenticado(Session session) async {
  final auth = session.authenticated;
  if (auth == null) {
    throw AetherException(
      code: 'unauthenticated',
      message: 'Inicia sesión para continuar.',
    );
  }
  final authUserId = auth.authUserId;

  final vinculado = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
  final usuario = vinculado ?? await _vincularPorCorreo(session, authUserId);

  if (usuario == null || !usuario.active) {
    throw AetherException(
      code: 'not_invited',
      message:
          'Tu correo no tiene acceso. Pide al administrador que te invite.',
    );
  }
  return usuario;
}

Future<AppUser?> _vincularPorCorreo(
  Session session,
  UuidValue authUserId,
) async {
  final correos = {
    for (final cuenta in await EmailAccount.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    ))
      cuenta.email.toLowerCase(),
    for (final cuenta in await GoogleAccount.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    ))
      cuenta.email.toLowerCase(),
  };
  if (correos.isEmpty) return null;

  final invitado = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.email.inSet(correos) & t.authUserId.equals(null),
  );
  if (invitado == null) return null;

  return AppUser.db.updateRow(
    session,
    invitado.copyWith(
      authUserId: authUserId,
      updatedAt: DateTime.now().toUtc(),
    ),
  );
}
