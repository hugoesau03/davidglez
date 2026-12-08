/// Cómo se escriben las direcciones de la app en el navegador (ver
/// CLAUDE.md sección 3: código por plataforma aislado aquí).
library;

export 'rutas_del_sitio_otras.dart'
    if (dart.library.js_interop) 'rutas_del_sitio_web.dart';
