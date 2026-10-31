import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';
import 'rentabilidad_screen.dart' show porcentajeTexto;

/// Costos reales del evento y su margen (solo admin).
class SeccionCostos extends ConsumerWidget {
  const SeccionCostos({super.key, required this.eventoId});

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
    final datos = await showDialog<(String?, String, int)>(
      context: context,
      builder: (_) => const _DialogoCosto(),
    );
    if (datos == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref
          .read(gestionCostosProvider)
          .agregar(eventoId, datos.$1, datos.$2, null, datos.$3),
      'No pudimos agregar el costo.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final costos = ref.watch(costosProvider(eventoId));
    final gestion = ref.read(gestionCostosProvider);
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text('Costos y margen', style: tema.textTheme.titleMedium),
              trailing: TextButton.icon(
                onPressed: () => _agregar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Agregar costo'),
              ),
            ),
            costos.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los costos.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(costosProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (r) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      r.income == 0
                          ? 'Aún no hay cotización aceptada.'
                          : 'Ingreso ${dom.formatoMxn(r.income)} · '
                                'Costo ${dom.formatoMxn(r.cost)} '
                                '(${r.costIsReal ? 'real' : 'estimado'}) · '
                                'Margen ${dom.formatoMxn(r.margin)} '
                                '(${porcentajeTexto(r.marginPercent)})',
                    ),
                  ),
                  for (final c in r.costs)
                    ListTile(
                      leading: Checkbox(
                        value: c.paid,
                        onChanged: (v) => _intentar(
                          context,
                          () =>
                              gestion.marcarPagado(eventoId, c.id!, v ?? false),
                          'No pudimos actualizar el costo.',
                        ),
                      ),
                      title: Text('${c.concept} · ${dom.formatoMxn(c.amount)}'),
                      subtitle: Text(
                        '${c.vendorName ?? 'Sin proveedor'} · '
                        '${c.paid ? 'Pagado' : 'Por pagar'}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Eliminar costo',
                        onPressed: () async {
                          if (!await confirmarAccion(
                                context,
                                titulo: '¿Eliminar "${c.concept}"?',
                                mensaje:
                                    'Se quitará de los costos y de la rentabilidad del evento.',
                                confirmar: 'Eliminar',
                                destructiva: true,
                              ) ||
                              !context.mounted) {
                            return;
                          }
                          await _intentar(
                            context,
                            () => gestion.eliminar(eventoId, c.id!),
                            'No pudimos eliminar el costo.',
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

class _DialogoCosto extends StatefulWidget {
  const _DialogoCosto();

  @override
  State<_DialogoCosto> createState() => _DialogoCostoState();
}

class _DialogoCostoState extends State<_DialogoCosto> {
  final _concepto = TextEditingController();
  final _proveedor = TextEditingController();
  final _monto = TextEditingController();

  @override
  void dispose() {
    _concepto.dispose();
    _proveedor.dispose();
    _monto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final centavos = dom.centavosDeTexto(_monto.text);
    final valido =
        _concepto.text.trim().isNotEmpty && centavos != null && centavos > 0;
    return AlertDialog(
      title: const Text('Nuevo costo'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _concepto,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Concepto'),
            onChanged: (_) => setState(() {}),
          ),
          TextField(
            controller: _proveedor,
            decoration: const InputDecoration(
              labelText: 'Proveedor (opcional)',
            ),
          ),
          TextField(
            controller: _monto,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Monto sin IVA (MXN)'),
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
          onPressed: valido
              ? () => Navigator.pop(context, (
                  _proveedor.text.trim().isEmpty
                      ? null
                      : _proveedor.text.trim(),
                  _concepto.text.trim(),
                  centavos,
                ))
              : null,
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
