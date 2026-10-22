import 'package:go_router/go_router.dart';

import 'features/auth/presentation/login_screen.dart';
import 'features/checkin/presentation/checkin_screen.dart';
import 'features/invitados/presentation/invitado_screen.dart';
import 'features/panel/presentation/panel_screen.dart';
import 'features/portal/presentation/portal_screen.dart';
import 'features/registro/presentation/registro_screen.dart';
import 'shared/home_screen.dart';

/// Rutas de la única app Flutter (web + Android + iOS). Deben funcionar
/// como links directos en web y como deep links en nativo (ver CLAUDE.md
/// secciones 3 y 10): el link de registro, el del portal del cliente y el
/// de check-in se abren tal cual, sin pasar por una pantalla intermedia.
final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/registro/:tenant',
      builder: (context, state) => RegistroScreen(tenant: state.pathParameters['tenant']!),
    ),
    GoRoute(
      path: '/mi-evento/:token',
      builder: (context, state) => PortalScreen(token: state.pathParameters['token']!),
    ),
    GoRoute(
      path: '/invitado/:token',
      builder: (context, state) => InvitadoScreen(token: state.pathParameters['token']!),
    ),
    GoRoute(path: '/panel', builder: (context, state) => const PanelScreen()),
    GoRoute(
      path: '/checkin/:evento',
      builder: (context, state) => CheckinScreen(eventoId: state.pathParameters['evento']!),
    ),
  ],
);
