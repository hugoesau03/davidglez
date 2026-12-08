import 'package:aether_client/aether_client.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'shared/transiciones.dart';
import 'features/admin/presentation/admin_screen.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/checkin/presentation/checkin_screen.dart';
import 'features/checkin/presentation/elegir_evento_screen.dart';
import 'features/invitados/presentation/invitado_screen.dart';
import 'features/panel/presentation/agenda_screen.dart';
import 'features/panel/presentation/armado_evento_screen.dart';
import 'features/panel/presentation/cotizacion_version_screen.dart';
import 'features/panel/presentation/ajustes_screen.dart';
import 'features/panel/presentation/tipos_evento_screen.dart';
import 'features/panel/presentation/cliente_screen.dart';
import 'features/panel/presentation/clientes_screen.dart';
import 'features/panel/presentation/configuracion_screen.dart';
import 'features/panel/presentation/cuenta_screen.dart';
import 'features/panel/presentation/notificaciones_screen.dart';
import 'features/panel/presentation/evento_screen.dart';
import 'features/panel/presentation/eventos_screen.dart';
import 'features/panel/presentation/formulario_editor_screen.dart';
import 'features/panel/presentation/formularios_screen.dart';
import 'features/panel/presentation/inventario_screen.dart';
import 'features/panel/presentation/nuevo_evento_screen.dart';
import 'features/panel/presentation/reglas_screen.dart';
import 'features/panel/presentation/prueba_cliente_screen.dart';
import 'features/panel/presentation/rentabilidad_screen.dart';
import 'features/panel/presentation/usuarios_screen.dart';
import 'features/panel/presentation/shell_panel.dart';
import 'features/panel/presentation/tablero_screen.dart';
import 'features/portal/presentation/cotizador_screen.dart';
import 'features/portal/presentation/invitados_portal_screen.dart';
import 'features/portal/presentation/portal_screen.dart';
import 'features/registro/presentation/registro_screen.dart';

/// Rutas de la única app Flutter (web + Android + iOS). Deben funcionar
/// como links directos en web y como deep links en nativo (ver CLAUDE.md
/// secciones 3 y 10).

/// `/` lleva al panel si hay sesión y al login si no. `/panel` exige sesión del
/// equipo; quien ya tiene sesión no ve el login.
String? redireccionPorSesion(String ruta, bool autenticado) {
  if (ruta == '/') return autenticado ? '/panel' : '/login';
  // `/admin` muestra su propio login sin cambiar de dirección.
  if ((ruta.startsWith('/panel') || ruta.startsWith('/checkin')) &&
      !autenticado) {
    return '/login';
  }
  if ((ruta == '/login' || ruta.startsWith('/login/')) && autenticado) {
    return '/panel';
  }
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
      // `/` siempre redirige (ver redireccionPorSesion); no tiene pantalla.
      GoRoute(path: '/', builder: (context, state) => const SizedBox.shrink()),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) =>
            paginaSeccion(state, const LoginScreen()),
      ),
      // Super admin de Aether: planeadores y sus usuarios.
      GoRoute(
        path: '/admin',
        pageBuilder: (context, state) =>
            paginaSeccion(state, const AdminScreen()),
      ),
      // Login con la marca del planeador (su link propio).
      GoRoute(
        path: '/login/:tenant',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          LoginScreen(tenant: state.pathParameters['tenant']),
        ),
      ),
      GoRoute(
        path: '/registro/:tenant',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          RegistroScreen(tenant: state.pathParameters['tenant']!),
        ),
      ),
      GoRoute(
        path: '/mi-evento/:token',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          PortalScreen(token: state.pathParameters['token']!),
        ),
      ),
      GoRoute(
        path: '/mi-evento/:token/cotizar',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          CotizadorScreen(token: state.pathParameters['token']!),
        ),
      ),
      GoRoute(
        path: '/mi-evento/:token/invitados',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          InvitadosPortalScreen(token: state.pathParameters['token']!),
        ),
      ),
      GoRoute(
        path: '/invitado/:token',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          InvitadoScreen(token: state.pathParameters['token']!),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            ShellPanel(ruta: state.matchedLocation, child: child),
        routes: [
          GoRoute(
            path: '/panel',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const TableroScreen()),
          ),
          GoRoute(
            path: '/panel/eventos',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const EventosScreen()),
          ),
          GoRoute(
            path: '/panel/eventos/nuevo',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              NuevoEventoScreen(
                fechaInicial: DateTime.tryParse(
                  state.uri.queryParameters['fecha'] ?? '',
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/eventos/:id',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              EventoScreen(
                eventoId: UuidValue.fromString(state.pathParameters['id']!),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/eventos/:id/cotizaciones/:quote',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              CotizacionVersionScreen(
                eventoId: UuidValue.fromString(state.pathParameters['id']!),
                quoteId: UuidValue.fromString(state.pathParameters['quote']!),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/eventos/:id/cotizacion',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              ArmadoEventoScreen(
                eventoId: UuidValue.fromString(state.pathParameters['id']!),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/clientes',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const ClientesScreen()),
          ),
          GoRoute(
            path: '/panel/clientes/:id',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              ClienteScreen(
                clienteId: UuidValue.fromString(state.pathParameters['id']!),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/notificaciones',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const NotificacionesScreen()),
          ),
          GoRoute(
            path: '/panel/cuenta',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const CuentaScreen()),
          ),
          GoRoute(
            path: '/panel/configuracion',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const ConfiguracionScreen()),
          ),
          GoRoute(
            path: '/panel/agenda',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const AgendaScreen()),
          ),
          GoRoute(
            path: '/panel/usuarios',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const UsuariosScreen()),
          ),
          GoRoute(
            path: '/panel/ajustes',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const AjustesScreen()),
          ),
          GoRoute(
            path: '/panel/tipos-evento',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const TiposEventoScreen()),
          ),
          GoRoute(
            path: '/panel/reglas',
            pageBuilder: (context, state) =>
                paginaDetalle(state, const ReglasScreen()),
          ),
          GoRoute(
            path: '/panel/rentabilidad',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const RentabilidadScreen()),
          ),
          GoRoute(
            path: '/panel/inventario',
            pageBuilder: (context, state) =>
                paginaSeccion(state, const InventarioScreen()),
          ),
          GoRoute(
            path: '/panel/catalogo',
            pageBuilder: (context, state) => paginaSeccion(
              state,
              CatalogoScreen(
                pestanaInicial:
                    state.uri.queryParameters['pestana'] == 'plantillas'
                    ? 1
                    : 0,
              ),
            ),
          ),
          // Links anteriores al catálogo.
          GoRoute(
            path: '/panel/formularios',
            redirect: (context, state) => '/panel/catalogo',
          ),
          GoRoute(
            path: '/panel/catalogo/:id/probar',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              PruebaClienteScreen(
                formId: UuidValue.fromString(state.pathParameters['id']!),
              ),
            ),
          ),
          GoRoute(
            path: '/panel/catalogo/:id',
            pageBuilder: (context, state) => paginaDetalle(
              state,
              FormularioEditorScreen(
                formId: UuidValue.fromString(state.pathParameters['id']!),
              ),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/checkin',
        pageBuilder: (context, state) =>
            paginaSeccion(state, const ElegirEventoScreen()),
      ),
      GoRoute(
        path: '/checkin/:evento',
        pageBuilder: (context, state) => paginaDetalle(
          state,
          CheckinScreen(eventoId: state.pathParameters['evento']!),
        ),
      ),
    ],
  );
}
