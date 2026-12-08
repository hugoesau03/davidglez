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

  /// El admin del planeador puede todo; los demás, lo que digan sus permisos.
  bool get esAdmin => usuario.role == Role.adminPlaneador;

  PermisosUsuario get permisos =>
      esAdmin ? permisosDeAdmin : (usuario.permissions ?? permisosPorOmision);

  /// Precios, totales, pagos, costos y reportes financieros.
  bool get veDinero => esAdmin || permisos.verDinero;

  /// Alias histórico de [veDinero].
  bool get veCostos => veDinero;

  /// Todos los eventos del planeador, o solo los asignados.
  bool get veTodosLosEventos => esAdmin || permisos.todosLosEventos;

  /// Ve a todos los clientes (no solo los de sus eventos visibles).
  bool get veTodosLosClientes =>
      esAdmin || (permisos.todosLosEventos && permisos.tiposEvento == null);

  bool tieneSeccion(String seccion) =>
      esAdmin || permisos.secciones.contains(seccion);

  bool puedeVerTipo(String tipo) {
    final tipos = permisos.tiposEvento;
    return esAdmin || tipos == null || tipos.contains(tipo);
  }

  /// ¿Puede ver y operar este evento? Por asignación y por tipo.
  bool puedeVerEvento(Event e) =>
      (veTodosLosEventos || e.coordinatorUserId == userId) &&
      puedeVerTipo(e.type);

  /// Filtro de eventos para listas: tenant, asignación y tipos.
  Expression<dynamic> filtroEventos(EventTable t) {
    Expression<dynamic> filtro = t.tenantId.equals(tenantId);
    if (!veTodosLosEventos) {
      filtro = filtro & t.coordinatorUserId.equals(userId);
    }
    final tipos = permisos.tiposEvento;
    if (!esAdmin && tipos != null) {
      filtro = filtro & t.type.inSet(tipos.toSet());
    }
    return filtro;
  }

  /// Corta la petición si no se cumple [permitido].
  void exigir(bool permitido) {
    if (!permitido) {
      throw AetherException(
        code: 'forbidden',
        message: 'No tienes permiso para esta acción.',
      );
    }
  }
}

/// Secciones que se pueden dar a un usuario.
const seccionesConPermiso = {
  'eventos',
  'agenda',
  'clientes',
  'checkin',
  'formularios',
  'inventario',
  'rentabilidad',
};

/// Lo que puede un usuario sin permisos guardados: lo mismo que el
/// coordinador antes de los permisos (sus eventos asignados, sin dinero).
final permisosPorOmision = PermisosUsuario(
  secciones: ['eventos', 'agenda', 'clientes', 'checkin'],
  todosLosEventos: false,
  verDinero: false,
  editarEventos: false,
  enviarCotizaciones: true,
  registrarPagos: false,
  agendarCitas: true,
);

final permisosDeAdmin = PermisosUsuario(
  secciones: seccionesConPermiso.toList(),
  todosLosEventos: true,
  verDinero: true,
  editarEventos: true,
  enviarCotizaciones: true,
  registrarPagos: true,
  agendarCitas: true,
);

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
