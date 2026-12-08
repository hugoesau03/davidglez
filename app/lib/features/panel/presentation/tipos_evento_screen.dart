import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import 'etiquetas_evento.dart';
import '../data/panel_providers.dart';

/// Configuración → Tipos de evento (solo admin): agregar, renombrar, ordenar
/// y desactivar. Desactivar no borra: los eventos que ya lo usan lo conservan.
class TiposEventoScreen extends ConsumerWidget {
  const TiposEventoScreen({super.key});

  Future<void> _hacer(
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
        const SnackBar(content: Text('No pudimos guardar el cambio.')),
      );
    }
  }

  Future<void> _nombre(
    BuildContext context,
    WidgetRef ref, [
    EventType? tipo,
  ]) async {
    final nombre = await showDialog<String>(
      context: context,
      builder: (_) => DialogoNombreTipo(actual: tipo?.name),
    );
    if (nombre == null || !context.mounted) return;
    final gestion = ref.read(gestionTiposEventoProvider);
    await _hacer(
      context,
      () => tipo == null
          ? gestion.crear(nombre)
          : gestion.renombrar(tipo.id!, nombre),
    );
  }

  Future<void> _color(
    BuildContext context,
    WidgetRef ref,
    EventType tipo,
  ) async {
    final elegido = await showDialog<Color>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Color de ${tipo.name}'),
        content: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final color in coloresTiposEvento)
              IconButton(
                tooltip:
                    '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
                onPressed: () => Navigator.pop(ctx, color),
                icon: Icon(Icons.circle, color: color, size: 36),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
    if (elegido == null || !context.mounted) return;
    await _hacer(
      context,
      () => ref
          .read(gestionTiposEventoProvider)
          .cambiarColor(
            tipo.id!,
            '#${elegido.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
          ),
    );
  }

  Future<void> _mover(
    BuildContext context,
    WidgetRef ref,
    List<EventType> tipos,
    int desde,
    int hacia,
  ) {
    final ids = [for (final t in tipos) t.id!];
    final id = ids.removeAt(desde);
    ids.insert(hacia, id);
    return _hacer(
      context,
      () => ref.read(gestionTiposEventoProvider).ordenar(ids),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipos = ref.watch(tiposEventoProvider);
    final tema = Theme.of(context);
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/configuracion'),
        ),
        title: const Text('Tipos de evento'),
        actions: const [AccionesPanel()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _nombre(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo tipo'),
      ),
      body: tipos.when(
        loading: () =>
            const ListaEsqueleto(cantidad: 6, alto: 64, conIcono: false),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar los tipos de evento.',
            alReintentar: () => ref.invalidate(tiposEventoProvider),
          ),
        ),
        data: (lista) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                Text(
                  'Son los que aparecen al registrarse, al dar de alta un '
                  'evento y en los filtros. Desactiva los que no ofreces: '
                  'los eventos que ya los usan no cambian.',
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                for (var i = 0; i < lista.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _Tipo(
                      tipo: lista[i],
                      alSubir: i == 0
                          ? null
                          : () => _mover(context, ref, lista, i, i - 1),
                      alBajar: i == lista.length - 1
                          ? null
                          : () => _mover(context, ref, lista, i, i + 1),
                      alColor: () => _color(context, ref, lista[i]),
                      alRenombrar: () => _nombre(context, ref, lista[i]),
                      alCambiarActivo: (v) => _hacer(
                        context,
                        () => ref
                            .read(gestionTiposEventoProvider)
                            .cambiarActivo(lista[i].id!, v),
                      ),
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

class _Tipo extends StatelessWidget {
  const _Tipo({
    required this.tipo,
    required this.alSubir,
    required this.alBajar,
    required this.alRenombrar,
    required this.alColor,
    required this.alCambiarActivo,
  });

  final EventType tipo;
  final VoidCallback? alSubir;
  final VoidCallback? alBajar;
  final VoidCallback alRenombrar;
  final VoidCallback alColor;
  final ValueChanged<bool> alCambiarActivo;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 4),
        onTap: alRenombrar,
        leading: IconButton(
          tooltip: 'Cambiar color de ${tipo.name}',
          onPressed: alColor,
          icon: Icon(Icons.circle, color: colorTipoEvento(tipo.key)),
        ),
        title: Text(
          tipo.name,
          style: tipo.active
              ? null
              : TextStyle(color: tema.colorScheme.onSurfaceVariant),
        ),
        subtitle: tipo.active ? null : const Text('Inactivo'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(value: tipo.active, onChanged: alCambiarActivo),
            PopupMenuButton<String>(
              tooltip: 'Más opciones',
              onSelected: (v) => switch (v) {
                'subir' => alSubir?.call(),
                'bajar' => alBajar?.call(),
                _ => alRenombrar(),
              },
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: 'renombrar',
                  child: Text('Cambiar nombre'),
                ),
                PopupMenuItem(
                  value: 'subir',
                  enabled: alSubir != null,
                  child: const Text('Subir'),
                ),
                PopupMenuItem(
                  value: 'bajar',
                  enabled: alBajar != null,
                  child: const Text('Bajar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Nombre de un tipo nuevo o el nuevo nombre de uno que ya existe.
class DialogoNombreTipo extends StatefulWidget {
  const DialogoNombreTipo({super.key, this.actual});

  final String? actual;

  @override
  State<DialogoNombreTipo> createState() => _DialogoNombreTipoState();
}

class _DialogoNombreTipoState extends State<DialogoNombreTipo> {
  late final _nombre = TextEditingController(text: widget.actual);
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop(_nombre.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      titulo: Text(
        widget.actual == null ? 'Nuevo tipo de evento' : 'Cambiar nombre',
      ),
      contenido: [
        Form(
          key: _formKey,
          child: TextFormField(
            controller: _nombre,
            autofocus: true,
            maxLength: 40,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              hintText: 'Por ejemplo, Graduación',
            ),
            onFieldSubmitted: (_) => _guardar(),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? 'Escribe el nombre' : null,
          ),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _guardar, child: const Text('Guardar')),
      ],
    );
  }
}
