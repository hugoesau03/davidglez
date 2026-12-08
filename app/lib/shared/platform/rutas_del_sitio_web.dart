import 'package:flutter_web_plugins/url_strategy.dart';

import '../sitio.dart';

/// Direcciones sin `#` (`/mi-evento/abc`), bajo la ruta donde se publica la
/// app (`/app/...`). La administración de Aether es la excepción: vive en
/// `/admin` del dominio principal, fuera de `/app`, y su dirección no cambia.
void usarRutasDelSitio() => setUrlStrategy(_RutasDelSitio());

class _RutasDelSitio extends PathUrlStrategy {
  @override
  String prepareExternalUrl(String internalUrl) =>
      esRutaDeAdministracion(internalUrl)
      ? internalUrl
      : super.prepareExternalUrl(internalUrl);
}
