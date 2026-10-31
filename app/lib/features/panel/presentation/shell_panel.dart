import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../shared/servidor.dart';
import '../../../shared/widgets/logo_aether.dart';
import '../data/panel_providers.dart';
import 'secciones.dart';

const _anchoEscritorio = 840.0;

/// Marco del panel: menú lateral en escritorio y barra inferior en celular.
class ShellPanel extends ConsumerWidget {
  const ShellPanel({super.key, required this.ruta, required this.child});

  final String ruta;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rol = ref.watch(yoProvider).value?.role;
    final secciones = seccionesPara(rol);

    return LayoutBuilder(
      builder: (context, medidas) {
        if (medidas.maxWidth >= _anchoEscritorio) {
          return _Escritorio(secciones: secciones, ruta: ruta, child: child);
        }
        return _Celular(secciones: secciones, ruta: ruta, child: child);
      },
    );
  }
}

int _indiceActivo(List<SeccionPanel> secciones, String ruta) {
  final i = secciones.lastIndexWhere(
    (s) => s.ruta == '/panel' ? ruta == '/panel' : ruta.startsWith(s.ruta),
  );
  return i < 0 ? 0 : i;
}

class _Escritorio extends StatelessWidget {
  const _Escritorio({
    required this.secciones,
    required this.ruta,
    required this.child,
  });

  final List<SeccionPanel> secciones;
  final String ruta;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: true,
            minExtendedWidth: 220,
            leading: const Padding(
              padding: EdgeInsets.fromLTRB(8, 16, 8, 24),
              child: LogoAether(conNombre: true, colorTexto: Colors.white),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton.icon(
                    // El menú es negro: el texto va en el color de acento.
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.secondary,
                    ),
                    onPressed: () => client.auth.signOutDevice(),
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                  ),
                ),
              ),
            ),
            selectedIndex: _indiceActivo(secciones, ruta),
            onDestinationSelected: (i) => context.go(secciones[i].ruta),
            destinations: [
              for (final s in secciones)
                NavigationRailDestination(
                  icon: Icon(s.icono),
                  label: Text(s.etiqueta),
                ),
            ],
          ),
          Expanded(child: child),
        ],
      ),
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
    final indice = ruta == '/panel/mas' || activo >= seccionesEnBarra
        ? seccionesEnBarra
        : activo;

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice,
        onDestinationSelected: (i) =>
            context.go(i < enBarra.length ? enBarra[i].ruta : '/panel/mas'),
        destinations: [
          for (final s in enBarra)
            NavigationDestination(icon: Icon(s.icono), label: s.etiqueta),
          const NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            label: 'Más',
          ),
        ],
      ),
    );
  }
}
