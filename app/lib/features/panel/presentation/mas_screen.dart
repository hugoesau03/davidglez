import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../shared/servidor.dart';
import '../data/panel_providers.dart';
import 'secciones.dart';

/// En celular, las secciones que no caben en la barra inferior.
class MasScreen extends ConsumerWidget {
  const MasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rol = ref.watch(yoProvider).value?.role;
    final resto = seccionesPara(rol).skip(seccionesEnBarra);

    return Scaffold(
      appBar: AppBar(title: const Text('Más')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          for (final s in resto)
            Card(
              child: ListTile(
                leading: Icon(s.icono),
                title: Text(s.etiqueta),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go(s.ruta),
              ),
            ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            onTap: () => client.auth.signOutDevice(),
          ),
        ],
      ),
    );
  }
}
