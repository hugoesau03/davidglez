import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

/// P13 · Lista de formularios de cotización (solo admin).
class FormulariosScreen extends ConsumerWidget {
  const FormulariosScreen({super.key});

  Future<void> _crear(BuildContext context, WidgetRef ref) async {
    final datos = await showDialog<(String, List<String>)>(
      context: context,
      builder: (_) => const _DialogoNuevoFormulario(),
    );
    if (datos == null || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    try {
      final form = await ref.read(crearFormularioProvider)(datos.$1, datos.$2);
      router.go('/panel/formularios/${form.id}');
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos crear el formulario.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formularios = ref.watch(formulariosProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Formularios')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _crear(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo formulario'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: formularios.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: EstadoError(
                mensaje: 'No pudimos cargar los formularios.',
                alReintentar: () => ref.invalidate(formulariosProvider),
              ),
            ),
            data: (lista) => lista.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: const [
                      EstadoVacio(
                        icono: Icons.request_quote_outlined,
                        titulo: 'Aún no tienes formularios.',
                        mensaje:
                            'Crea uno con "Nuevo formulario" para que tus '
                            'clientes puedan cotizar.',
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final f in lista)
                        Card(
                          child: ListTile(
                            onTap: () =>
                                context.go('/panel/formularios/${f.id}'),
                            title: Text(f.name),
                            subtitle: Text(
                              (f.eventTypes ?? const [])
                                  .map(etiquetaTipoEvento)
                                  .join(', '),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _DialogoNuevoFormulario extends StatefulWidget {
  const _DialogoNuevoFormulario();

  @override
  State<_DialogoNuevoFormulario> createState() =>
      _DialogoNuevoFormularioState();
}

class _DialogoNuevoFormularioState extends State<_DialogoNuevoFormulario> {
  final _nombre = TextEditingController();
  final _tipos = <String>{};

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo formulario'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nombre,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Nombre'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            const Text('Tipos de evento'),
            Wrap(
              spacing: 8,
              children: [
                for (final t in tiposDeEvento)
                  FilterChip(
                    label: Text(etiquetaTipoEvento(t)),
                    selected: _tipos.contains(t),
                    onSelected: (v) =>
                        setState(() => v ? _tipos.add(t) : _tipos.remove(t)),
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _nombre.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  _nombre.text.trim(),
                  _tipos.toList(),
                )),
          child: const Text('Crear'),
        ),
      ],
    );
  }
}
