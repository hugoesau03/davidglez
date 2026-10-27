import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';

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
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el artículo.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final lista = ref.watch(inventarioProvider(_fecha));
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
        actions: [
          TextButton.icon(
            onPressed: _elegirFecha,
            icon: const Icon(Icons.calendar_today),
            label: Text(dom.formatoFechaEvento(_fecha)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _editar,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo artículo'),
      ),
      body: lista.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(inventarioProvider(_fecha)),
            child: const Text('No pudimos cargar el inventario. Reintentar'),
          ),
        ),
        data: (articulos) => articulos.isEmpty
            ? const Center(child: Text('Aún no hay artículos.'))
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  for (final a in articulos)
                    Card(
                      child: ListTile(
                        onTap: () => _editar(a.item),
                        title: Text(a.item.name),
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
  );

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
        costo != null;
    InputDecoration d(String t) => InputDecoration(labelText: t);
    return AlertDialog(
      title: Text(widget.item == null ? 'Nuevo artículo' : 'Editar artículo'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nombre,
              autofocus: true,
              decoration: d('Nombre'),
              onChanged: (_) => setState(() {}),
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
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: d('Costo por pieza (MXN)'),
              onChanged: (_) => setState(() {}),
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
                  ),
                )
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
