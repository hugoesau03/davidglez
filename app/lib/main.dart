import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'router.dart';
import 'shared/servidor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await inicializarServidor();
  final router = crearRouter(
    estaAutenticado: () => client.auth.isAuthenticated,
    alCambiarSesion: client.auth.authInfoListenable,
  );
  runApp(ProviderScope(child: AetherApp(router: router)));
}

class AetherApp extends StatelessWidget {
  const AetherApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Aether Eventos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: router,
    );
  }
}
