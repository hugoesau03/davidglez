import 'package:aether_client/aether_client.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'features/auth/presentation/login_screen.dart';
import 'features/checkin/presentation/checkin_screen.dart';
import 'features/invitados/presentation/invitado_screen.dart';
import 'features/panel/presentation/clientes_screen.dart';
import 'features/panel/presentation/configuracion_screen.dart';
import 'features/panel/presentation/evento_screen.dart';
import 'features/panel/presentation/eventos_screen.dart';
import 'features/panel/presentation/mas_screen.dart';
import 'features/panel/presentation/nuevo_evento_screen.dart';
import 'features/panel/presentation/seccion_pendiente_screen.dart';
import 'features/panel/presentation/secciones.dart';
import 'features/panel/presentation/shell_panel.dart';
import 'features/panel/presentation/tablero_screen.dart';
import 'features/portal/presentation/portal_screen.dart';
import 'features/registro/presentation/registro_screen.dart';
import 'shared/home_screen.dart';

/// Rutas de la única app Flutter (web + Android + iOS). Deben funcionar
/// como links directos en web y como deep links en nativo (ver CLAUDE.md
/// secciones 3 y 10).
///
/// `/panel` exige sesión del equipo; quien ya tiene sesión no ve el login.
String? redireccionPorSesion(String ruta, bool autenticado) {
  if (ruta.startsWith('/panel') && !autenticado) return '/login';
  if (ruta == '/login' && autenticado) return '/panel';
  return null;
}

/// [alCambiarSesion] vuelve a evaluar la redirección cuando alguien inicia
/// o cierra sesión.
GoRouter crearRouter({
  required bool Function() estaAutenticado,
  Listenable? alCambiarSesion,
}) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: alCambiarSesion,
    redirect: (context, state) =>
        redireccionPorSesion(state.matchedLocation, estaAutenticado()),
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/registro/:tenant',
        builder: (context, state) =>
            RegistroScreen(tenant: state.pathParameters['tenant']!),
      ),
      GoRoute(
        path: '/mi-evento/:token',
        builder: (context, state) =>
            PortalScreen(token: state.pathParameters['token']!),
      ),
      GoRoute(
        path: '/invitado/:token',
        builder: (context, state) =>
            InvitadoScreen(token: state.pathParameters['token']!),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            ShellPanel(ruta: state.matchedLocation, child: child),
        routes: [
          GoRoute(
            path: '/panel',
            builder: (context, state) => const TableroScreen(),
          ),
          GoRoute(
            path: '/panel/eventos',
            builder: (context, state) => const EventosScreen(),
          ),
          GoRoute(
            path: '/panel/eventos/nuevo',
            builder: (context, state) => NuevoEventoScreen(
              fechaInicial: DateTime.tryParse(
                state.uri.queryParameters['fecha'] ?? '',
              ),
            ),
          ),
          GoRoute(
            path: '/panel/eventos/:id',
            builder: (context, state) => EventoScreen(
              eventoId: UuidValue.fromString(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/panel/clientes',
            builder: (context, state) => const ClientesScreen(),
          ),
          GoRoute(
            path: '/panel/mas',
            builder: (context, state) => const MasScreen(),
          ),
          GoRoute(
            path: '/panel/configuracion',
            builder: (context, state) => const ConfiguracionScreen(),
          ),
          for (final s in seccionesPanel.skip(3))
            if (s.ruta != '/panel/configuracion')
              GoRoute(
                path: s.ruta,
                builder: (context, state) =>
                    SeccionPendienteScreen(titulo: s.etiqueta),
              ),
        ],
      ),
      GoRoute(
        path: '/checkin/:evento',
        builder: (context, state) =>
            CheckinScreen(eventoId: state.pathParameters['evento']!),
      ),
    ],
  );
}
