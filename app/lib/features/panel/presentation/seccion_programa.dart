import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';

/// "17:30" para 1050 minutos desde la medianoche.
String horaDeMinutos(int minutos) =>
    '${(minutos ~/ 60).toString().padLeft(2, '0')}:'
    '${(minutos % 60).toString().padLeft(2, '0')}';

/// Programa del día del evento; el cliente lo ve en su portal.
class SeccionPrograma extends ConsumerWidget {
  const SeccionPrograma({super.key, required this.eventoId});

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
    final datos = await showDialog<(int, String, String?)>(
      context: context,
      builder: (_) => const _DialogoMomento(),
    );
    if (datos == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref
          .read(gestionProgramaProvider)
          .agregar(eventoId, datos.$1, datos.$2, datos.$3),
      'No pudimos agregar el momento.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programa = ref.watch(programaProvider(eventoId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Programa del día',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: TextButton.icon(
                onPressed: () => _agregar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Agregar'),
              ),
            ),
            programa.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar el programa.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(programaProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const ListTile(title: Text('Aún no hay programa.'))
                  : Column(
                      children: [
                        for (final p in lista)
                          ListTile(
                            leading: Text(horaDeMinutos(p.minuteOfDay)),
                            title: Text(p.title),
                            subtitle: p.notes == null ? null : Text(p.notes!),
                            trailing: IconButton(
                              tooltip: 'Eliminar momento',
                              onPressed: () async {
                                if (!await confirmarAccion(
                                      context,
                                      titulo:
                                          '¿Eliminar "${p.title}" del programa?',
                                      mensaje:
                                          'Se quitará del programa del día que ve el cliente.',
                                      confirmar: 'Eliminar',
                                      destructiva: true,
                                    ) ||
                                    !context.mounted) {
                                  return;
                                }
                                await _intentar(
                                  context,
                                  () => ref
                                      .read(gestionProgramaProvider)
                                      .eliminar(eventoId, p.id!),
                                  'No pudimos eliminar el momento.',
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

class _DialogoMomento extends StatefulWidget {
  const _DialogoMomento();

  @override
  State<_DialogoMomento> createState() => _DialogoMomentoState();
}

class _DialogoMomentoState extends State<_DialogoMomento> {
  final _titulo = TextEditingController();
  final _notas = TextEditingController();
  TimeOfDay _hora = const TimeOfDay(hour: 18, minute: 0);

  @override
  void dispose() {
    _titulo.dispose();
    _notas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo momento'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          OutlinedButton.icon(
            onPressed: () async {
              final h = await showTimePicker(
                context: context,
                initialTime: _hora,
              );
              if (h != null) setState(() => _hora = h);
            },
            icon: const Icon(Icons.schedule),
            label: Text(horaDeMinutos(_hora.hour * 60 + _hora.minute)),
          ),
          TextField(
            controller: _titulo,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Qué sucede'),
            onChanged: (_) => setState(() {}),
          ),
          TextField(
            controller: _notas,
            decoration: const InputDecoration(labelText: 'Notas (opcional)'),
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
                  _hora.hour * 60 + _hora.minute,
                  _titulo.text.trim(),
                  _notas.text.trim().isEmpty ? null : _notas.text.trim(),
                )),
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
