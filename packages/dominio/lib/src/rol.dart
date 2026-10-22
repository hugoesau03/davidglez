/// Roles del sistema (ver CLAUDE.md sección 4).
///
/// Los permisos se validan siempre en el servidor, en cada endpoint; esto
/// solo describe el catálogo de roles, no implementa la autorización.
enum Rol {
  superAdmin,
  adminPlaneador,
  coordinador,
  cliente,
  colaboradorCliente,
  proveedor,
}
