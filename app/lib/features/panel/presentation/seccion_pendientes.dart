import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart'
    show fechaParaServidor, formatoFechaEvento;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';

/// Checklist de pendientes del evento; el cliente lo ve en su portal.
class SeccionPendientes extends ConsumerWidget {
  const SeccionPendientes({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
    String falla,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
  }

  Future<void> _agregar(BuildContext context, WidgetRef ref) async {
    final datos = await showDialog<(String, DateTime?)>(
      context: context,
      builder: (_) => const _DialogoPendiente(),
    );
    if (datos == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref.read(crearTareaProvider)(eventoId, datos.$1, datos.$2),
      'No pudimos agregar el pendiente.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tareas = ref.watch(tareasProvider(eventoId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Pendientes',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: TextButton.icon(
                onPressed: () => _agregar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Agregar'),
              ),
            ),
            tareas.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los pendientes.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(tareasProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const ListTile(title: Text('Aún no hay pendientes.'))
                  : Column(
                      children: [
                        for (final t in lista)
                          CheckboxListTile(
                            value: t.done,
                            onChanged: (v) => _intentar(
                              context,
                              () => ref.read(marcarTareaProvider)(
                                eventoId,
                                t.id!,
                                v ?? false,
                              ),
                              'No pudimos actualizar el pendiente.',
                            ),
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(
                              t.title,
                              style: t.done
                                  ? const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                    )
                                  : null,
                            ),
                            subtitle: t.dueDate == null
                                ? null
                                : Text(
                                    'Para el ${formatoFechaEvento(t.dueDate!)}',
                                  ),
                            secondary: IconButton(
                              tooltip: 'Eliminar pendiente',
                              onPressed: () async {
                                if (!await confirmarAccion(
                                      context,
                                      titulo: '¿Eliminar "${t.title}"?',
                                      mensaje:
                                          'El cliente ya no lo verá en su portal.',
                                      confirmar: 'Eliminar',
                                      destructiva: true,
                                    ) ||
                                    !context.mounted) {
                                  return;
                                }
                                await _intentar(
                                  context,
                                  () => ref.read(eliminarTareaProvider)(
                                    eventoId,
                                    t.id!,
                                  ),
                                  'No pudimos eliminar el pendiente.',
                                );
                              },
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

class _DialogoPendiente extends StatefulWidget {
  const _DialogoPendiente();

  @override
  State<_DialogoPendiente> createState() => _DialogoPendienteState();
}

class _DialogoPendienteState extends State<_DialogoPendiente> {
  final _titulo = TextEditingController();
  DateTime? _vence;

  @override
  void dispose() {
    _titulo.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _vence ?? hoy,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 5),
    );
    if (elegida != null) setState(() => _vence = elegida);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo pendiente'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titulo,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Pendiente'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _elegirFecha,
            icon: const Icon(Icons.calendar_today),
            label: Text(
              _vence == null
                  ? 'Fecha límite (opcional)'
                  : formatoFechaEvento(fechaParaServidor(_vence!)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _titulo.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  _titulo.text.trim(),
                  _vence == null ? null : fechaParaServidor(_vence!),
                )),
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
