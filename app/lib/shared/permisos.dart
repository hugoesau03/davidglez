import 'package:aether_client/aether_client.dart';

/// Secciones que el admin puede dar a un usuario, en el orden del menú.
const seccionesConPermiso = [
  'eventos',
  'agenda',
  'clientes',
  'checkin',
  'formularios',
  'inventario',
  'rentabilidad',
];

/// Lo que puede un usuario sin permisos guardados. Debe coincidir con
/// `permisosPorOmision` del servidor (auth/contexto.dart), que es quien
/// realmente decide; aquí solo se acomoda la interfaz.
final permisosPorOmision = PermisosUsuario(
  secciones: ['eventos', 'agenda', 'clientes', 'checkin'],
  todosLosEventos: false,
  verDinero: false,
  editarEventos: false,
  enviarCotizaciones: true,
  registrarPagos: false,
  agendarCitas: true,
);

/// Qué puede ver y hacer quien usa el panel. El admin puede todo.
extension PermisosDelUsuario on AppUser? {
  bool get esAdmin => this?.role == Role.adminPlaneador;

  PermisosUsuario get permisos => this?.permissions ?? permisosPorOmision;

  bool get veDinero => esAdmin || permisos.verDinero;

  bool tieneSeccion(String seccion) =>
      esAdmin || permisos.secciones.contains(seccion);

  bool get puedeEditarEventos => esAdmin || permisos.editarEventos;

  bool get puedeAgendarCitas => esAdmin || permisos.agendarCitas;

  bool get puedeCotizar => esAdmin || permisos.enviarCotizaciones;
}
