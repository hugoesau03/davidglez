import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Cliente único del servidor. La URL sale de `--dart-define=SERVER_URL=...`
/// o, si no se define, de http://localhost:8080/.
late final Client client;

Future<void> inicializarServidor() async {
  client = Client(await getServerUrl())
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
}

/// Botón "Entrar como demo": solo si la app se compila con
/// `--dart-define=DEMO_LOGIN=true`. El servidor además lo rechaza fuera de
/// desarrollo.
const bool entradaDemo = bool.fromEnvironment('DEMO_LOGIN');

/// Google solo aparece si la app se compila con su clientId
/// (`--dart-define=GOOGLE_CLIENT_ID=...`).
const bool googleConfigurado = String.fromEnvironment('GOOGLE_CLIENT_ID') != '';
