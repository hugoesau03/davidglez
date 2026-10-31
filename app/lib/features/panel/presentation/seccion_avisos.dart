import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';

/// Avisos que el cliente ve en su portal, dentro del expediente del evento.
class SeccionAvisos extends ConsumerWidget {
  const SeccionAvisos({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<void> _publicar(BuildContext context, WidgetRef ref) async {
    final datos = await showDialog<(String, String)>(
      context: context,
      builder: (_) => const _DialogoAviso(),
    );
    if (datos == null || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(crearAvisoProvider)(eventoId, datos.$1, datos.$2);
      mensajes.showSnackBar(const SnackBar(content: Text('Aviso publicado')));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos publicar el aviso.')),
      );
    }
  }

  Future<void> _borrar(
    BuildContext context,
    WidgetRef ref,
    Announcement aviso,
  ) async {
    if (!await confirmarAccion(
          context,
          titulo: '¿Eliminar "${aviso.title}"?',
          mensaje: 'El cliente ya no lo verá en su portal.',
          confirmar: 'Eliminar',
          destructiva: true,
        ) ||
        !context.mounted) {
      return;
    }
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(eliminarAvisoProvider)(eventoId, aviso.id!);
      mensajes.showSnackBar(const SnackBar(content: Text('Aviso eliminado')));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos eliminar el aviso.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final avisos = ref.watch(avisosProvider(eventoId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Avisos al cliente',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: TextButton.icon(
                onPressed: () => _publicar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Nuevo aviso'),
              ),
            ),
            avisos.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los avisos.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(avisosProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const ListTile(title: Text('Aún no hay avisos.'))
                  : Column(
                      children: [
                        for (final a in lista)
                          ListTile(
                            title: Text(a.title),
                            subtitle: Text(a.body),
                            trailing: IconButton(
                              tooltip: 'Eliminar aviso',
                              onPressed: () => _borrar(context, ref, a),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogoAviso extends StatefulWidget {
  const _DialogoAviso();

  @override
  State<_DialogoAviso> createState() => _DialogoAvisoState();
}

class _DialogoAvisoState extends State<_DialogoAviso> {
  final _titulo = TextEditingController();
  final _mensaje = TextEditingController();

  @override
  void dispose() {
    _titulo.dispose();
    _mensaje.dispose();
    super.dispose();
  }

  bool get _completo =>
      _titulo.text.trim().isNotEmpty && _mensaje.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo aviso'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titulo,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Título'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _mensaje,
            minLines: 2,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Mensaje'),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _completo
              ? () => Navigator.pop(context, (
                  _titulo.text.trim(),
                  _mensaje.text.trim(),
                ))
              : null,
          child: const Text('Publicar'),
        ),
      ],
    );
  }
}
