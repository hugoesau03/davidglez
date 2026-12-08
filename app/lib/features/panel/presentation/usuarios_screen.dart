import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import 'dialogo_permisos.dart';
import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';

String etiquetaRol(Role r) => switch (r) {
  Role.adminPlaneador => 'Administrador',
  Role.coordinador => 'Usuario',
  Role.superAdmin => 'Aether',
  _ => r.name,
};

/// Equipo del planeador: invitar por correo, cambiar rol, ajustar los
/// permisos de cada usuario y desactivar.
class UsuariosScreen extends ConsumerWidget {
  const UsuariosScreen({super.key});

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos completar la acción.')),
      );
    }
  }

  Future<void> _invitar(BuildContext context, WidgetRef ref) async {
    final datos = await showDialog<(String, String, Role)>(
      context: context,
      builder: (_) => const _DialogoInvitar(),
    );
    if (datos == null || !context.mounted) return;
    await _intentar(
      context,
      () =>
          ref.read(gestionEquipoProvider).invitar(datos.$1, datos.$2, datos.$3),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipo = ref.watch(equipoProvider);
    final yo = ref.watch(yoProvider).value;
    final gestion = ref.read(gestionEquipoProvider);
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/configuracion'),
        ),
        title: const Text('Usuarios'),
        actions: const [AccionesPanel()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _invitar(context, ref),
        icon: const Icon(Icons.person_add),
        label: const Text('Invitar'),
      ),
      body: equipo.when(
        loading: () => const ListaEsqueleto(cantidad: 4, alto: 76),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar el equipo.',
            alReintentar: () => ref.invalidate(equipoProvider),
          ),
        ),
        data: (lista) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            for (final u in lista)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(u.name),
                  subtitle: Text(
                    '${u.email} · ${etiquetaRol(u.role)}'
                    '${u.authUserId == null ? ' · Invitación pendiente' : ''}'
                    '${u.active ? '' : ' · Sin acceso'}'
                    '${u.role == Role.coordinador ? '\n${resumenPermisos(u.permissions ?? permisosPorOmision)}' : ''}',
                  ),
                  isThreeLine: u.role == Role.coordinador,
                  trailing: u.id == yo?.id
                      ? const Text('Tú')
                      : PopupMenuButton<String>(
                          tooltip: 'Acciones de ${u.name}',
                          onSelected: (v) async {
                            if (v == 'activo' &&
                                u.active &&
                                (!await confirmarAccion(
                                      context,
                                      titulo: '¿Quitar el acceso a ${u.name}?',
                                      mensaje:
                                          'Ya no podrá entrar al panel. Puedes '
                                          'devolvérselo cuando quieras.',
                                      confirmar: 'Quitar acceso',
                                      destructiva: true,
                                    ) ||
                                    !context.mounted)) {
                              return;
                            }
                            if (v == 'permisos') {
                              final nuevos = await showDialog<PermisosUsuario>(
                                context: context,
                                builder: (_) => DialogoPermisos(usuario: u),
                              );
                              if (nuevos == null || !context.mounted) return;
                              await _intentar(
                                context,
                                () => gestion.cambiarPermisos(u.id!, nuevos),
                              );
                              return;
                            }
                            await _intentar(context, () async {
                              switch (v) {
                                case 'rol':
                                  await gestion.cambiarRol(
                                    u.id!,
                                    u.role == Role.adminPlaneador
                                        ? Role.coordinador
                                        : Role.adminPlaneador,
                                  );
                                case 'activo':
                                  await gestion.activar(u.id!, !u.active);
                              }
                            });
                          },
                          itemBuilder: (_) => [
                            if (u.role == Role.coordinador)
                              const PopupMenuItem(
                                value: 'permisos',
                                child: Text('Permisos'),
                              ),
                            PopupMenuItem(
                              value: 'rol',
                              child: Text(
                                u.role == Role.adminPlaneador
                                    ? 'Hacer usuario'
                                    : 'Hacer administrador',
                              ),
                            ),
                            PopupMenuItem(
                              value: 'activo',
                              child: Text(
                                u.active ? 'Quitar acceso' : 'Devolver acceso',
                              ),
                            ),
                          ],
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DialogoInvitar extends StatefulWidget {
  const _DialogoInvitar();

  @override
  State<_DialogoInvitar> createState() => _DialogoInvitarState();
}

class _DialogoInvitarState extends State<_DialogoInvitar> {
  final _correo = TextEditingController();
  final _nombre = TextEditingController();
  Role _rol = Role.coordinador;

  @override
  void dispose() {
    _correo.dispose();
    _nombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final valido =
        _nombre.text.trim().isNotEmpty &&
        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_correo.text.trim());
    return DialogoAether(
      titulo: const Text('Invitar al equipo'),
      contenido: [
        TextField(
          controller: _nombre,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nombre'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _correo,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: 'Correo'),
          onChanged: (_) => setState(() {}),
        ),
        DropdownButtonFormField<Role>(
          initialValue: _rol,
          decoration: const InputDecoration(labelText: 'Rol'),
          items: [
            for (final r in [Role.coordinador, Role.adminPlaneador])
              DropdownMenuItem(value: r, child: Text(etiquetaRol(r))),
          ],
          onChanged: (v) => setState(() => _rol = v ?? _rol),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(context, (
                  _correo.text.trim(),
                  _nombre.text.trim(),
                  _rol,
                ))
              : null,
          child: const Text('Invitar'),
        ),
      ],
    );
  }
}
