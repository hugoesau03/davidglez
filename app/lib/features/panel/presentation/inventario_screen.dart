import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import 'volver_inicio.dart';
import '../data/panel_providers.dart';
import 'editor_fotos.dart';
import '../../../shared/widgets/fotos_opcion.dart';

/// Inventario de mobiliario con disponibilidad por fecha; los faltantes
/// (disponible negativo) se resaltan.
class InventarioScreen extends ConsumerStatefulWidget {
  const InventarioScreen({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  ConsumerState<InventarioScreen> createState() => _InventarioScreenState();
}

class _InventarioScreenState extends ConsumerState<InventarioScreen> {
  late DateTime _fecha;

  @override
  void initState() {
    super.initState();
    _fecha = dom.fechaParaServidor(widget.hoy ?? DateTime.now());
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(_fecha.year - 1),
      lastDate: DateTime(_fecha.year + 5),
    );
    if (elegida != null) {
      setState(() => _fecha = dom.fechaParaServidor(elegida));
    }
  }

  Future<void> _editar([InventoryItem? item]) async {
    final datos = await showDialog<_DatosArticulo>(
      context: context,
      builder: (_) => _DialogoArticulo(item: item),
    );
    if (datos == null || !mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(guardarArticuloProvider)(
        item?.id,
        datos.nombre,
        datos.categoria,
        datos.total,
        datos.costo,
        datos.mantenimiento,
        item?.active ?? true,
        datos.foto,
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el artículo.')),
      );
    }
  }

  /// Eventos que ocupan inventario en la fecha elegida.
  List<EventSummary> _eventosDeLaFecha() {
    const valen = {
      EstadoEvento.confirmado,
      EstadoEvento.enPlaneacion,
      EstadoEvento.realizado,
    };
    return [
      for (final e
          in datoSiCargo(ref.read(eventosProvider)) ?? const <EventSummary>[])
        if (valen.contains(e.status) &&
            !_fecha.isBefore(e.date.subtract(const Duration(days: 1))) &&
            !_fecha.isAfter(e.date.add(const Duration(days: 1))))
          e,
    ];
  }

  Future<void> _rentarFuera(DisponibilidadArticulo a) async {
    final eventos = _eventosDeLaFecha();
    if (eventos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay eventos confirmados en esa fecha.'),
        ),
      );
      return;
    }
    final datos = await showDialog<(UuidValue, int, int, String?)>(
      context: context,
      builder: (_) => DialogoRentaExterna(articulo: a, eventos: eventos),
    );
    if (datos == null || !mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(rentarFueraProvider)(
        datos.$1,
        a.item.id!,
        datos.$2,
        datos.$3,
        datos.$4,
      );
      mensajes.showSnackBar(
        const SnackBar(content: Text('Renta externa sumada a los costos')),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos registrar la renta.')),
      );
    }
  }

  void _verCarga(EventSummary e) => showModalBottomSheet<void>(
    context: context,
    builder: (_) => ListaDeCarga(evento: e),
  );

  @override
  Widget build(BuildContext context) {
    final lista = ref.watch(inventarioProvider(_fecha));
    final tema = Theme.of(context);
    final eventosFecha = _eventosDeLaFecha();
    return Scaffold(
      appBar: BarraPanel(
        leading: VolverAInicio.siHaceFalta(context),
        title: const Text('Inventario'),
        fecha: false,
        actions: [
          TextButton.icon(
            onPressed: _elegirFecha,
            icon: const Icon(Icons.calendar_today),
            label: Text(dom.formatoFechaEvento(_fecha)),
          ),
          const AccionesPanel(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _editar,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo artículo'),
      ),
      body: lista.when(
        loading: () => const ListaEsqueleto(),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar el inventario.',
            alReintentar: () => ref.invalidate(inventarioProvider(_fecha)),
          ),
        ),
        data: (articulos) => articulos.isEmpty
            ? ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  EstadoVacio(
                    icono: Icons.inventory_2_outlined,
                    titulo: 'Aún no hay artículos.',
                    mensaje:
                        'Agrega tu mobiliario con "Nuevo artículo" para ver '
                        'la disponibilidad por fecha.',
                  ),
                ],
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  Chip(
                    avatar: Icon(
                      articulos.any((a) => a.available < 0)
                          ? Icons.warning_amber
                          : Icons.check_circle_outline,
                    ),
                    label: Text(
                      articulos.any((a) => a.available < 0)
                          ? 'Falta mobiliario'
                          : 'Todo cubierto',
                    ),
                  ),
                  if (eventosFecha.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Eventos de esa fecha',
                      style: tema.textTheme.titleSmall,
                    ),
                    for (final e in eventosFecha)
                      ListTile(
                        dense: true,
                        leading: const Icon(Icons.event),
                        title: Text(e.clientName),
                        subtitle: const Text('Ver lista de carga y regreso'),
                        onTap: () => _verCarga(e),
                      ),
                    const Divider(),
                  ],
                  for (final a in articulos)
                    Card(
                      // Separadas, como las tarjetas de Agenda.
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        onTap: () => _editar(a.item),
                        // Su foto; al tocarla se ve en grande.
                        leading: MiniaturaFotos.o([
                          ?a.item.photoUrl,
                        ], a.item.name),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(a.item.name),
                            const SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: usoDeArticulo(a),
                              color: a.available < 0
                                  ? tema.colorScheme.error
                                  : null,
                            ),
                            if (a.available < 0)
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () => _rentarFuera(a),
                                  child: const Text('Rentar fuera'),
                                ),
                              ),
                          ],
                        ),
                        subtitle: Text(
                          '${a.item.category == null ? '' : '${a.item.category} · '}'
                          'Total ${a.item.total} · Reservadas ${a.reserved}'
                          '${a.item.inMaintenance > 0 ? ' · Mantenimiento ${a.item.inMaintenance}' : ''}',
                        ),
                        trailing: Text(
                          a.available < 0
                              ? 'Faltan ${-a.available}'
                              : '${a.available} libres',
                          style: tema.textTheme.titleSmall?.copyWith(
                            color: a.available < 0
                                ? tema.colorScheme.error
                                : null,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}

class _DatosArticulo {
  _DatosArticulo(
    this.nombre,
    this.categoria,
    this.total,
    this.costo,
    this.mantenimiento,
    this.foto,
  );

  /// Link de su foto; nulo si no tiene.
  final String? foto;
  final String nombre;
  final String? categoria;
  final int total;
  final int costo;
  final int mantenimiento;
}

class _DialogoArticulo extends StatefulWidget {
  const _DialogoArticulo({this.item});

  final InventoryItem? item;

  @override
  State<_DialogoArticulo> createState() => _DialogoArticuloState();
}

class _DialogoArticuloState extends State<_DialogoArticulo> {
  late final _nombre = TextEditingController(text: widget.item?.name);
  late final _categoria = TextEditingController(text: widget.item?.category);
  late final _total = TextEditingController(
    text: widget.item == null ? '' : '${widget.item!.total}',
  );
  late final _mantenimiento = TextEditingController(
    text: '${widget.item?.inMaintenance ?? 0}',
  );
  late final _costo = TextEditingController(
    text: widget.item == null ? '' : dom.pesosEditables(widget.item!.cost),
  );
  late List<String> _foto = [?widget.item?.photoUrl];

  /// Mientras sube la foto no se guarda, para no perderla.
  bool _subiendo = false;

  @override
  void dispose() {
    _nombre.dispose();
    _categoria.dispose();
    _total.dispose();
    _mantenimiento.dispose();
    _costo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = int.tryParse(_total.text.trim());
    final mant = int.tryParse(_mantenimiento.text.trim());
    final costo = _costo.text.trim().isEmpty
        ? 0
        : dom.centavosDeTexto(_costo.text);
    final valido =
        _nombre.text.trim().isNotEmpty &&
        total != null &&
        total >= 0 &&
        mant != null &&
        mant >= 0 &&
        mant <= total &&
        costo != null &&
        !_subiendo;
    InputDecoration d(String t) => InputDecoration(labelText: t);
    return DialogoAether(
      titulo: Text(widget.item == null ? 'Nuevo artículo' : 'Editar artículo'),
      contenido: [
        TextField(
          controller: _nombre,
          autofocus: true,
          decoration: d('Nombre'),
          onChanged: (_) => setState(() {}),
        ),
        EditorFotos(
          iniciales: _foto,
          maximo: 1,
          deInventario: true,
          alCambiar: (f) => _foto = f,
          alSubir: (s) => setState(() => _subiendo = s),
        ),
        TextField(
          controller: _categoria,
          decoration: d('Categoría (opcional)'),
        ),
        TextField(
          controller: _total,
          keyboardType: TextInputType.number,
          decoration: d('Piezas en total'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _mantenimiento,
          keyboardType: TextInputType.number,
          decoration: d('En mantenimiento'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _costo,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: d('Costo por pieza (MXN)'),
          onChanged: (_) => setState(() {}),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(
                  context,
                  _DatosArticulo(
                    _nombre.text.trim(),
                    _categoria.text.trim().isEmpty
                        ? null
                        : _categoria.text.trim(),
                    total,
                    costo,
                    mant,
                    _foto.firstOrNull,
                  ),
                )
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

/// Fracción usada del inventario disponible (0 a 1) para la barra de uso.
double usoDeArticulo(DisponibilidadArticulo a) {
  final base = a.item.total - a.item.inMaintenance;
  if (base <= 0) return a.reserved > 0 ? 1 : 0;
  return (a.reserved / base).clamp(0.0, 1.0);
}

/// Lista de carga y regreso del evento: qué sale, cuántas piezas y cuándo.
class ListaDeCarga extends ConsumerWidget {
  const ListaDeCarga({super.key, required this.evento});

  final EventSummary evento;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carga = ref.watch(cargaProvider(evento.id));
    return Padding(
      padding: const EdgeInsets.all(16),
      child: carga.when(
        loading: () => const ListaEsqueleto(cantidad: 4, alto: 64),
        error: (_, _) => const Text('No pudimos cargar la lista.'),
        data: (lista) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Carga de ${evento.clientName}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (lista.isEmpty)
              const Text('Este evento no tiene mobiliario apartado.')
            else
              for (final c in lista)
                ListTile(
                  dense: true,
                  title: Text('${c.quantity} × ${c.itemName}'),
                  subtitle: Text(
                    'Sale ${dom.formatoFechaEvento(c.outDate)} · '
                    'regresa ${dom.formatoFechaEvento(c.returnDate)}',
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

/// Pide cuántas piezas se rentan afuera, a qué evento y cuánto cuesta.
class DialogoRentaExterna extends StatefulWidget {
  const DialogoRentaExterna({
    super.key,
    required this.articulo,
    required this.eventos,
  });

  final DisponibilidadArticulo articulo;
  final List<EventSummary> eventos;

  @override
  State<DialogoRentaExterna> createState() => _DialogoRentaExternaState();
}

class _DialogoRentaExternaState extends State<DialogoRentaExterna> {
  late final _piezas = TextEditingController(
    text: '${-widget.articulo.available}',
  );
  final _costo = TextEditingController();
  final _proveedor = TextEditingController();
  late UuidValue _evento = widget.eventos.first.id;

  @override
  void dispose() {
    _piezas.dispose();
    _costo.dispose();
    _proveedor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final piezas = int.tryParse(_piezas.text.trim());
    final centavos = dom.centavosDeTexto(_costo.text);
    final valido =
        piezas != null && piezas > 0 && centavos != null && centavos > 0;
    return DialogoAether(
      titulo: Text('Rentar fuera: ${widget.articulo.item.name}'),
      contenido: [
        if (widget.eventos.length > 1)
          DropdownButtonFormField<UuidValue>(
            initialValue: _evento,
            decoration: const InputDecoration(labelText: 'Evento'),
            items: [
              for (final e in widget.eventos)
                DropdownMenuItem(value: e.id, child: Text(e.clientName)),
            ],
            onChanged: (v) => setState(() => _evento = v ?? _evento),
          ),
        TextField(
          controller: _piezas,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Piezas a rentar'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _costo,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Costo total (MXN, sin IVA)',
          ),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _proveedor,
          decoration: const InputDecoration(labelText: 'Proveedor (opcional)'),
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
                  _evento,
                  piezas,
                  centavos,
                  _proveedor.text.trim().isEmpty
                      ? null
                      : _proveedor.text.trim(),
                ))
              : null,
          child: const Text('Registrar'),
        ),
      ],
    );
  }
}
