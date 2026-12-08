import 'package:dominio/dominio.dart' as dom;

/// Dominio base de los planeadores: cada uno vive en
/// `<subdominio>.<dominioBase>` (la página web en la raíz y la app en `/app`).
/// Debe ser el mismo que `BASE_DOMAIN` de la página web.
const dominioBase = String.fromEnvironment(
  'DOMINIO_BASE',
  defaultValue: 'aethereventos.mx',
);

/// Ruta donde se publica la app dentro del sitio del planeador, sin la
/// diagonal final: `/app` en producción, vacía en desarrollo (`flutter run`).
/// Debe coincidir con `--base-href` del build.
const rutaDeLaApp = String.fromEnvironment('APP_BASE_PATH');

/// Instalación de un solo planeador (p. ej. `davidgonzalez` en eventosdg.com):
/// igual que `SITE_TENANT` de la página, la app abre siempre su marca.
const planeadorFijo = String.fromEnvironment('SITE_TENANT');

/// Planeador del sitio donde está abierta la app, o nulo si no es un
/// subdominio de [dominioBase] (por ejemplo, localhost).
String? tenantDelSitio() =>
    planeadorFijo.isNotEmpty ? planeadorFijo : subdominioDe(Uri.base.host);

/// [tenantDelSitio] para un host dado; separado para probarlo.
String? subdominioDe(String host) => dom.subdominioDelHost(host, dominioBase);

/// Dirección base de la app para armar links (portal, registro, invitados,
/// login): `https://davidgonzalez.aethereventos.mx/app`. `PORTAL_BASE_URL`
/// la reemplaza si se publica en otro lado.
String baseDeLaApp() {
  const configurada = String.fromEnvironment('PORTAL_BASE_URL');
  if (configurada.isNotEmpty) return configurada;
  return '${_origen()}$rutaDeLaApp';
}

/// Origen del sitio donde corre la app. En nativo (Android/iOS) no hay sitio
/// (`Uri.base` es `file:///`), así que se usa el dominio principal; el build
/// nativo puede fijar la dirección real con `PORTAL_BASE_URL`.
String _origen() {
  final base = Uri.base;
  return base.isScheme('http') || base.isScheme('https')
      ? base.origin
      : 'https://$dominioBase';
}

/// Dirección del sitio del planeador (su subdominio, sin `/app`): ahí vive la
/// página de cada invitación, `<sitio>/invitacion/<token>`.
String baseDelSitio() {
  final app = baseDeLaApp();
  return rutaDeLaApp.isNotEmpty && app.endsWith(rutaDeLaApp)
      ? app.substring(0, app.length - rutaDeLaApp.length)
      : _origen();
}

/// `/admin` y lo que cuelga de él: la administración de Aether, que vive en
/// el dominio principal fuera de [rutaDeLaApp].
bool esRutaDeAdministracion(String ruta) =>
    ruta == '/admin' ||
    ruta.startsWith('/admin/') ||
    ruta.startsWith('/admin?');
