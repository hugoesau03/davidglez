import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';
import 'acciones_panel.dart';
import 'etiquetas_evento.dart';
import 'formulario_editor_screen.dart' show GrupoSeleccion;

/// P5 · Qué se cotiza en este evento: arranca con la plantilla de su tipo y
/// el planeador agrega o quita productos del catálogo, decide qué va fijo y
/// puede poner precios especiales solo para este evento.
class ArmadoEventoScreen extends ConsumerWidget {
  const ArmadoEventoScreen({super.key, required this.eventoId});

  final UuidValue eventoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final armado = ref.watch(armadoEventoProvider(eventoId));
    final catalogo = ref.watch(catalogoEventoProvider(eventoId));
    final yo = ref.watch(yoProvider).asData?.value;
    final listo = armado.hasValue && catalogo.hasValue;
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/eventos/${eventoId.uuid}'),
        ),
        title: const Text('Qué se cotiza'),
        actions: const [AccionesPanel()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: (armado.hasError || catalogo.hasError) && !listo
              ? Center(
                  child: EstadoError(
                    mensaje: 'No pudimos cargar la cotización del evento.',
                    alReintentar: () {
                      ref.invalidate(armadoEventoProvider(eventoId));
                      ref.invalidate(catalogoEventoProvider(eventoId));
                    },
                  ),
                )
              : !listo
              ? const ListaEsqueleto(
                  cantidad: 4,
                  alto: 140,
                  lineas: 3,
                  conIcono: false,
                )
              : _Armado(
                  // Al guardar llega lo nuevo: se reinicia el borrador.
                  key: ObjectKey(armado.requireValue),
                  eventoId: eventoId,
                  armado: armado.requireValue,
                  catalogo: catalogo.requireValue,
                  conPrecios: yo.veDinero,
                ),
        ),
      ),
    );
  }
}

class _Armado extends ConsumerStatefulWidget {
  const _Armado({
    super.key,
    required this.eventoId,
    required this.armado,
    required this.catalogo,
    required this.conPrecios,
  });

  final UuidValue eventoId;
  final CotizacionDelEvento armado;
  final List<CategoriaCompleta> catalogo;
  final bool conPrecios;

  @override
  ConsumerState<_Armado> createState() => _ArmadoState();
}

class _ArmadoState extends ConsumerState<_Armado> {
  late final Map<UuidValue, SeleccionCampo> _sel = {
    for (final s in widget.armado.items) s.fieldId: s,
  };
  bool _cambios = false;
  bool _guardando = false;

  void _cambiar(UuidValue campo, SeleccionCampo? nueva) => setState(() {
    if (nueva == null) {
      _sel.remove(campo);
    } else {
      _sel[campo] = nueva;
    }
    _cambios = true;
  });

  Future<void> _hacer(Future<void> Function() accion, String exito) async {
    setState(() => _guardando = true);
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
      mensajes.showSnackBar(SnackBar(content: Text(exito)));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el cambio.')),
      );
    }
    if (mounted) setState(() => _guardando = false);
  }

  Future<void> _guardar() => _hacer(
    () => ref.read(gestionArmadoProvider).guardar(widget.eventoId, [
      for (final c in widget.catalogo)
        for (final f in c.fields) ?_sel[f.field.id],
    ]),
    'Guardado. La próxima versión y el portal del cliente ya lo usan.',
  );

  Future<void> _plantilla() async {
    if (!await confirmarAccion(
          context,
          titulo: '¿Volver a la plantilla?',
          mensaje:
              'Se descarta lo que cambiaste para este evento, incluidos sus '
              'precios especiales. Las cotizaciones ya enviadas no cambian.',
          confirmar: 'Volver a la plantilla',
        ) ||
        !mounted) {
      return;
    }
    await _hacer(
      () => ref.read(gestionArmadoProvider).usarPlantilla(widget.eventoId),
      'El evento vuelve a usar su plantilla.',
    );
  }

  /// Rango de invitados dentro del que el cliente elige.
  Future<void> _rango() async {
    final r = await showDialog<(int, int)>(
      context: context,
      builder: (_) => _DialogoRango(
        minimo: widget.armado.guestsMin,
        maximo: widget.armado.guestsMax,
      ),
    );
    if (r == null || !mounted) return;
    await _hacer(
      () => ref
          .read(gestionArmadoProvider)
          .guardarInvitados(widget.eventoId, r.$1, r.$2),
      'Rango de invitados guardado.',
    );
  }

  /// Copia una plantilla al evento; reemplaza lo que ya había.
  Future<void> _importar() async {
    final form = await showDialog<QuoteForm>(
      context: context,
      builder: (_) => _DialogoPlantillas(eventoId: widget.eventoId),
    );
    if (form == null || !mounted) return;
    if (widget.armado.items.isNotEmpty &&
        (!await confirmarAccion(
              context,
              titulo: '¿Importar «${form.name}»?',
              mensaje:
                  'Reemplaza lo que hay en este evento, incluidos sus precios '
                  'especiales. Después lo puedes cambiar sin tocar la '
                  'plantilla.',
              confirmar: 'Importar',
            ) ||
            !mounted)) {
      return;
    }
    await _hacer(
      () => ref.read(gestionArmadoProvider).importar(widget.eventoId, form.id!),
      'Se importó «${form.name}».',
    );
  }

  Future<int?> _precioEspecial(QuoteOption o, int? actual) => showDialog<int>(
    context: context,
    builder: (_) => _DialogoPrecio(opcion: o, actual: actual),
  );

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final categorias = [
      for (final c in widget.catalogo)
        if (c.fields.isNotEmpty) c,
    ];
    final conPlantilla = widget.armado.formId != null;
    final vacio = widget.armado.items.isEmpty;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Card(
          color: tema.colorScheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 4, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: Icon(
                    vacio
                        ? Icons.playlist_add
                        : widget.armado.usesTemplate
                        ? Icons.content_copy_outlined
                        : Icons.tune,
                  ),
                  title: Text(
                    vacio
                        ? 'Aún no hay productos en este evento'
                        : widget.armado.usesTemplate
                        ? 'Usa la plantilla de su tipo de evento'
                        : 'Armado para este evento',
                  ),
                  subtitle: Text(
                    vacio
                        ? 'Márcalos abajo desde tu catálogo o importa una '
                              'plantilla para empezar más rápido.'
                        : widget.armado.usesTemplate
                        ? 'Cualquier cambio aquí aplica solo a este evento.'
                        : 'Lo que cambies aquí no toca ninguna plantilla.',
                  ),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: _guardando ? null : _importar,
                      icon: const Icon(Icons.download_outlined),
                      label: const Text('Importar plantilla'),
                    ),
                    if (conPlantilla && !widget.armado.usesTemplate)
                      TextButton(
                        onPressed: _guardando ? null : _plantilla,
                        child: const Text('Volver a la plantilla'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.groups_outlined),
            title: const Text('Invitados'),
            subtitle: Text(
              'De ${widget.armado.guestsMin} a ${widget.armado.guestsMax}'
              '${widget.armado.customGuests
                  ? ' · para este evento'
                  : conPlantilla
                  ? ' · de la plantilla'
                  : ''}',
            ),
            trailing: const Icon(Icons.edit_outlined),
            onTap: _guardando ? null : _rango,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Lo fijo lo decides tú y siempre se cotiza; en lo demás el cliente '
          'elige en su portal.',
          style: tema.textTheme.bodyMedium?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        if (categorias.isEmpty)
          const EstadoVacio(
            icono: Icons.category_outlined,
            titulo: 'El catálogo está vacío.',
            mensaje: 'Agrega productos en Catálogo para cotizarlos.',
          ),
        for (final c in categorias)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: Text(
                      c.category.name,
                      style: tema.textTheme.titleMedium,
                    ),
                  ),
                  for (final f in c.fields)
                    if (f.options.isNotEmpty)
                      GrupoSeleccion(
                        campo: f,
                        seleccion: _sel[f.field.id],
                        alCambiar: (s) => _cambiar(f.field.id!, s),
                        conPrecios: widget.conPrecios,
                        alPrecioEspecial: widget.conPrecios
                            ? _precioEspecial
                            : null,
                      ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _cambios && !_guardando ? _guardar : null,
          icon: _guardando
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.save_outlined),
          label: const Text('Guardar'),
        ),
      ],
    );
  }
}

/// Precio especial de un producto para este evento. Devuelve centavos, o -1
/// para volver al precio del catálogo.
class _DialogoPrecio extends StatefulWidget {
  const _DialogoPrecio({required this.opcion, this.actual});

  final QuoteOption opcion;
  final int? actual;

  @override
  State<_DialogoPrecio> createState() => _DialogoPrecioState();
}

class _DialogoPrecioState extends State<_DialogoPrecio> {
  late final _precio = TextEditingController(
    text: widget.actual == null ? '' : dom.pesosEditables(widget.actual!),
  );

  @override
  void dispose() {
    _precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final centavos = dom.centavosDeTexto(_precio.text);
    return DialogoAether(
      titulo: Text('Precio especial: ${widget.opcion.name}'),
      contenido: [
        Text(
          'Solo para este evento. En el catálogo cuesta '
          '${dom.formatoMxn(widget.opcion.price)}.',
        ),
        TextField(
          controller: _precio,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Precio (MXN, sin IVA)',
            prefixText: r'$ ',
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
      acciones: [
        if (widget.actual != null)
          TextButton(
            onPressed: () => Navigator.pop(context, -1),
            child: const Text('Usar el del catálogo'),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: centavos == null || centavos < 0
              ? null
              : () => Navigator.pop(context, centavos),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

/// Elige la plantilla que se importa al evento.
class _DialogoPlantillas extends ConsumerWidget {
  const _DialogoPlantillas({required this.eventoId});

  final UuidValue eventoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantillas = ref.watch(plantillasEventoProvider(eventoId));
    return DialogoAether(
      titulo: const Text('Importar plantilla'),
      contenido: [
        plantillas.when(
          loading: () => const LinearProgressIndicator(),
          error: (_, _) => const Text('No pudimos cargar las plantillas.'),
          data: (lista) => lista.isEmpty
              ? const Text(
                  'Aún no tienes plantillas. Créalas en Catálogo → '
                  'Plantillas.',
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final f in lista)
                      ListTile(
                        title: Text(f.name),
                        subtitle: Text(
                          (f.eventTypes ?? const [])
                              .map(etiquetaTipoEvento)
                              .join(', '),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pop(context, f),
                      ),
                  ],
                ),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
      ],
    );
  }
}

/// Mínimo y máximo de invitados de la cotización del evento.
class _DialogoRango extends StatefulWidget {
  const _DialogoRango({required this.minimo, required this.maximo});

  final int minimo;
  final int maximo;

  @override
  State<_DialogoRango> createState() => _DialogoRangoState();
}

class _DialogoRangoState extends State<_DialogoRango> {
  late final _min = TextEditingController(text: '${widget.minimo}');
  late final _max = TextEditingController(text: '${widget.maximo}');

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final min = int.tryParse(_min.text.trim());
    final max = int.tryParse(_max.text.trim());
    final valido =
        min != null && max != null && min >= 1 && max >= min && max <= 5000;
    return DialogoAether(
      titulo: const Text('Invitados del evento'),
      contenido: [
        const Text(
          'El cliente elige cuántos invitados dentro de este rango. Solo '
          'aplica a este evento.',
        ),
        TextField(
          controller: _min,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Mínimo'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _max,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Máximo',
            errorText: min != null && max != null && max < min
                ? 'No puede ser menor que el mínimo'
                : max != null && max > 5000
                ? 'Hasta 5000'
                : null,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido ? () => Navigator.pop(context, (min, max)) : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
