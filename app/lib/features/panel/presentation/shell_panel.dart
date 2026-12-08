import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';

import '../../../shared/servidor.dart';
import '../data/notificaciones_providers.dart';
import '../data/panel_providers.dart';
import 'campo_logo.dart' show LogoPlaneador;
import 'secciones.dart';

/// Desde este ancho el menú lateral (plegable en tableta); debajo es celular
/// con barra inferior. Las pantallas lo usan para saber si hay menú lateral.
const anchoTableta = 600.0;

/// Desde este ancho el menú lateral queda siempre desplegado.
const anchoEscritorio = 1200.0;

/// Redondeo de las esquinas del menú que no tocan el borde de la pantalla.
const _radioMenu = 24.0;

/// Marco del panel: menú lateral desplegado en escritorio, menú lateral
/// plegable en tableta y barra inferior en celular.
class ShellPanel extends ConsumerWidget {
  const ShellPanel({super.key, required this.ruta, required this.child});

  final String ruta;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yo = ref.watch(yoProvider).value;
    final rol = yo?.role;
    final secciones = seccionesPara(yo);
    if (rol == Role.superAdmin) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/admin');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Los tipos de evento del planeador se cargan antes de mostrar la
    // pantalla para que cada evento salga con su nombre; si fallan, se usan
    // los nombres base.
    final tipos = ref.watch(tiposEventoProvider);
    final child = tipos.isLoading && !tipos.hasValue
        ? const ListaEsqueleto()
        : this.child;

    return LayoutBuilder(
      builder: (context, medidas) {
        if (medidas.maxWidth >= anchoTableta) {
          return _MenuLateral(
            secciones: secciones,
            ruta: ruta,
            plegable: medidas.maxWidth < anchoEscritorio,
            child: child,
          );
        }
        return _Celular(secciones: secciones, ruta: ruta, child: child);
      },
    );
  }
}

/// Contenido de la sección sobre el fondo del panel (como el del login). Las
/// pantallas quedan transparentes para que se vea el diseño; la barra de
/// arriba se vuelve sólida al desplazar para que el contenido no se encime con
/// el título.
/// Pantallas que se abren desde Configuración y la marcan en el menú.
const _dentroDeConfiguracion = [
  '/panel/usuarios',
  '/panel/ajustes',
  '/panel/reglas',
];

int _indiceActivo(List<SeccionPanel> secciones, String ruta) {
  if (_dentroDeConfiguracion.any(ruta.startsWith)) {
    ruta = '/panel/configuracion';
  }
  final i = secciones.lastIndexWhere(
    (s) => s.ruta == '/panel' ? ruta == '/panel' : ruta.startsWith(s.ruta),
  );
  return i < 0 ? 0 : i;
}

class _MenuLateral extends ConsumerStatefulWidget {
  const _MenuLateral({
    required this.secciones,
    required this.ruta,
    required this.plegable,
    required this.child,
  });

  final List<SeccionPanel> secciones;
  final String ruta;

  /// En tableta empieza plegado (solo íconos) y se despliega con el botón de
  /// menú; en escritorio siempre está desplegado.
  final bool plegable;
  final Widget child;

  @override
  ConsumerState<_MenuLateral> createState() => _MenuLateralState();
}

class _MenuLateralState extends ConsumerState<_MenuLateral> {
  bool _abierto = false;

  bool get _desplegado => !widget.plegable || _abierto;

  Widget _botonPlegar() => IconButton(
    tooltip: _abierto ? 'Plegar menú' : 'Desplegar menú',
    color: Colors.white,
    onPressed: () => setState(() => _abierto = !_abierto),
    icon: Icon(_abierto ? Icons.menu_open : Icons.menu),
  );

  @override
  Widget build(BuildContext context) {
    final marca = ref.watch(marcaPanelProvider).asData?.value;
    final acento = Theme.of(
      context,
    ).navigationRailTheme.selectedIconTheme?.color;
    final nombre = marca?.name ?? '';

    final Widget logo = marca == null
        ? const SizedBox(height: 48)
        : _desplegado
        ? ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: LogoPlaneador(
              logo: marca.logoUrl,
              nombre: nombre,
              colorTexto: Colors.white,
            ),
          )
        : SizedBox(
            width: 48,
            height: 48,
            child: LogoPlaneador(
              logo: marca.logoUrl,
              nombre: nombre.isEmpty ? '' : nombre.characters.first,
              colorTexto: Colors.white,
              alto: 40,
            ),
          );

    return Scaffold(
      body: Row(
        children: [
          // Solo se redondean las esquinas que no tocan el borde.
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              right: Radius.circular(_radioMenu),
            ),
            child: NavigationRail(
              extended: _desplegado,
              minExtendedWidth: 220,
              leading: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                child: !widget.plegable
                    ? Padding(padding: const EdgeInsets.all(8), child: logo)
                    // En tableta el logo va en la barra de arriba de cada
                    // pantalla; aquí solo queda el botón para plegar.
                    : SizedBox(
                        width: _desplegado ? 204 : null,
                        child: Align(
                          alignment: _desplegado
                              ? Alignment.centerLeft
                              : Alignment.center,
                          child: _botonPlegar(),
                        ),
                      ),
              ),
              trailing: Expanded(
                child: Align(
                  alignment: _desplegado
                      ? Alignment.bottomLeft
                      : Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _desplegado
                        ? TextButton.icon(
                            // El menú es negro: el texto va en el color de acento.
                            style: TextButton.styleFrom(
                              foregroundColor: acento,
                            ),
                            onPressed: () => client.auth.signOutDevice(),
                            icon: const Icon(Icons.logout),
                            label: const Text('Cerrar sesión'),
                          )
                        : IconButton(
                            tooltip: 'Cerrar sesión',
                            color: acento,
                            onPressed: () => client.auth.signOutDevice(),
                            icon: const Icon(Icons.logout),
                          ),
                  ),
                ),
              ),
              selectedIndex: _indiceActivo(widget.secciones, widget.ruta),
              onDestinationSelected: (i) {
                // En tableta, elegir una sección vuelve a plegar el menú.
                setState(() => _abierto = false);
                context.go(widget.secciones[i].ruta);
              },
              destinations: [
                for (final s in widget.secciones)
                  NavigationRailDestination(
                    icon: _IconoSeccion(seccion: s),
                    label: Text(s.etiqueta),
                  ),
              ],
            ),
          ),
          Expanded(child: ConFondoPanel(child: widget.child)),
        ],
      ),
    );
  }
}

/// Ícono de la sección; Inicio lleva el número de avisos sin leer.
class _IconoSeccion extends ConsumerWidget {
  const _IconoSeccion({required this.seccion});

  final SeccionPanel seccion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final icono = Icon(seccion.icono);
    if (seccion.ruta != '/panel') return icono;
    final n = ref.watch(noLeidasProvider).asData?.value ?? 0;
    return Badge(
      isLabelVisible: n > 0,
      label: Text(n > 99 ? '99+' : '$n'),
      child: icono,
    );
  }
}

class _Celular extends StatelessWidget {
  const _Celular({
    required this.secciones,
    required this.ruta,
    required this.child,
  });

  final List<SeccionPanel> secciones;
  final String ruta;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final enBarra = secciones.take(seccionesEnBarra).toList();
    final activo = _indiceActivo(secciones, ruta);
    // Las demás secciones se abren desde los accesos de Inicio, así que
    // estando en una de ellas queda marcado Inicio.
    final indice = activo < enBarra.length ? activo : 0;

    return Scaffold(
      body: ConFondoPanel(child: child),
      // Solo se redondean las esquinas que no tocan el borde.
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(_radioMenu),
        ),
        child: NavigationBar(
          selectedIndex: indice,
          onDestinationSelected: (i) => context.go(enBarra[i].ruta),
          destinations: [
            for (final s in enBarra)
              NavigationDestination(
                icon: _IconoSeccion(seccion: s),
                label: s.etiqueta,
              ),
          ],
        ),
      ),
    );
  }
}
