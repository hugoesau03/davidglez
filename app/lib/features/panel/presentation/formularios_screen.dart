import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';
import 'formulario_editor_screen.dart'
    show CatalogoEditor, editarCategoriaCatalogo;
import 'volver_inicio.dart';

/// P13 · Catálogo (solo con la sección): los productos del planeador, que se
/// capturan una sola vez, y las plantillas de cotización por tipo de evento,
/// que eligen de ahí.
class CatalogoScreen extends ConsumerStatefulWidget {
  const CatalogoScreen({super.key, this.pestanaInicial = 0});

  /// 0 = Productos, 1 = Plantillas.
  final int pestanaInicial;

  @override
  ConsumerState<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends ConsumerState<CatalogoScreen>
    with SingleTickerProviderStateMixin {
  late final _pestanas = TabController(
    length: 2,
    vsync: this,
    initialIndex: widget.pestanaInicial,
  )..addListener(() => setState(() {}));

  @override
  void dispose() {
    _pestanas.dispose();
    super.dispose();
  }

  Future<void> _nuevaPlantilla() async {
    final datos = await showDialog<(String, List<String>)>(
      context: context,
      builder: (_) => const _DialogoNuevaPlantilla(),
    );
    if (datos == null || !mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    try {
      final form = await ref.read(crearFormularioProvider)(datos.$1, datos.$2);
      router.go('/panel/catalogo/${form.id}');
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos crear la plantilla.')),
      );
    }
  }

  Future<void> _nuevaCategoria() async {
    final catalogo = ref.read(catalogoProvider).asData?.value;
    final yo = ref.read(yoProvider).asData?.value;
    final tenantId = yo?.tenantId;
    if (catalogo == null || tenantId == null) return;
    await editarCategoriaCatalogo(context, ref, catalogo, tenantId);
  }

  @override
  Widget build(BuildContext context) {
    final enProductos = _pestanas.index == 0;
    return Scaffold(
      appBar: BarraPanel(
        leading: VolverAInicio.siHaceFalta(context),
        title: const Text('Catálogo'),
        actions: const [AccionesPanel()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: enProductos ? _nuevaCategoria : _nuevaPlantilla,
        icon: const Icon(Icons.add),
        label: Text(enProductos ? 'Nueva categoría' : 'Nueva plantilla'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              TabBar(
                controller: _pestanas,
                tabs: const [
                  Tab(text: 'Productos'),
                  Tab(text: 'Plantillas'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _pestanas,
                  children: const [CatalogoEditor(), _Plantillas()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Plantillas de cotización por tipo de evento.
class _Plantillas extends ConsumerWidget {
  const _Plantillas();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formularios = ref.watch(formulariosProvider);
    return formularios.when(
      loading: () =>
          const ListaEsqueleto(cantidad: 3, alto: 72, conIcono: false),
      error: (_, _) => Center(
        child: EstadoError(
          mensaje: 'No pudimos cargar las plantillas.',
          alReintentar: () => ref.invalidate(formulariosProvider),
        ),
      ),
      data: (lista) => lista.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                EstadoVacio(
                  icono: Icons.request_quote_outlined,
                  titulo: 'Aún no tienes plantillas.',
                  mensaje:
                      'Crea una por tipo de evento con "Nueva plantilla" y '
                      'elige de tu catálogo lo que incluye.',
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                for (final f in lista)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () => context.go('/panel/catalogo/${f.id}'),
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
    );
  }
}

class _DialogoNuevaPlantilla extends StatefulWidget {
  const _DialogoNuevaPlantilla();

  @override
  State<_DialogoNuevaPlantilla> createState() => _DialogoNuevaPlantillaState();
}

class _DialogoNuevaPlantillaState extends State<_DialogoNuevaPlantilla> {
  final _nombre = TextEditingController();
  final _tipos = <String>{};

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      titulo: const Text('Nueva plantilla'),
      contenido: [
        TextField(
          controller: _nombre,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nombre'),
          onChanged: (_) => setState(() {}),
        ),
        const Text('Tipos de evento'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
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
      acciones: [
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
