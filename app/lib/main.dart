import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';

import 'router.dart';
import 'shared/platform/rutas_del_sitio.dart';
import 'shared/servidor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // En web, `/mi-evento/abc` en vez de `/#/mi-evento/abc`, para que los links
  // del portal y del registro se abran directo; `/admin` queda tal cual.
  usarRutasDelSitio();
  await inicializarServidor();
  final router = crearRouter(
    estaAutenticado: () => client.auth.isAuthenticated,
    alCambiarSesion: client.auth.authInfoListenable,
  );
  runApp(ProviderScope(child: AetherApp(router: router)));
}

class AetherApp extends StatelessWidget {
  const AetherApp({
    super.key,
    required this.router,
    this.familiaFuente = 'Plus Jakarta Sans',
  });

  final GoRouter router;

  /// Fuente de Google Fonts; nulo usa la del sistema (pruebas sin red).
  final String? familiaFuente;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Aether Eventos',
      theme: temaAether(brillo: Brightness.light, familiaFuente: familiaFuente),
      darkTheme: temaAether(
        brillo: Brightness.dark,
        familiaFuente: familiaFuente,
      ),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      // Calendarios, selectores de hora y textos de Material en español de
      // México.
      locale: const Locale('es', 'MX'),
      supportedLocales: const [Locale('es', 'MX')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      // Horas en 24 h, igual que en el resto de la app.
      builder: (context, hijo) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: hijo!,
      ),
      routerConfig: router,
    );
  }
}
