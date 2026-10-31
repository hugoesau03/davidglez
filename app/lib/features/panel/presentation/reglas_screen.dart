import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';

String etiquetaTipoRegla(TipoPricingRule t) => switch (t) {
  TipoPricingRule.recargoPorcentaje => 'Recargo %',
  TipoPricingRule.descuentoPorcentaje => 'Descuento %',
  TipoPricingRule.descuentoFijo => 'Descuento fijo',
  TipoPricingRule.minimoCompra => 'Mínimo de compra',
};

const _dias = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

String resumenRegla(PricingRule r) {
  final valor = switch (r.type) {
    TipoPricingRule.recargoPorcentaje || TipoPricingRule.descuentoPorcentaje =>
      '${((r.percentageValue ?? 0) * 100).round()} %',
    TipoPricingRule.descuentoFijo ||
    TipoPricingRule.minimoCompra => dom.formatoMxn(r.fixedValue ?? 0),
  };
  final dias = r.weekdays;
  final cuando = dias == null || dias.isEmpty
      ? 'cualquier día'
      : dias.map((d) => _dias[d - 1]).join(' ');
  return '${etiquetaTipoRegla(r.type)} $valor · $cuando'
      '${r.active ? '' : ' · Inactiva'}';
}

/// Reglas de precio del planeador (recargos, descuentos y mínimos), aplicadas
/// en orden sobre el subtotal de cada cotización.
class ReglasScreen extends ConsumerWidget {
  const ReglasScreen({super.key});

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref, [
    PricingRule? regla,
  ]) async {
    final resultado = await showDialog<PricingRule>(
      context: context,
      builder: (_) => DialogoRegla(regla: regla),
    );
    if (resultado == null || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(guardarReglaProvider)(resultado);
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar la regla.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reglas = ref.watch(reglasProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Reglas de precio')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Nueva regla'),
      ),
      body: reglas.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar las reglas.',
            alReintentar: () => ref.invalidate(reglasProvider),
          ),
        ),
        data: (lista) => lista.isEmpty
            ? const Center(child: Text('Aún no hay reglas de precio.'))
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  for (final r in lista)
                    Card(
                      child: ListTile(
                        onTap: () => _editar(context, ref, r),
                        title: Text(r.name),
                        subtitle: Text(resumenRegla(r)),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}

class DialogoRegla extends StatefulWidget {
  const DialogoRegla({super.key, this.regla});

  final PricingRule? regla;

  @override
  State<DialogoRegla> createState() => _DialogoReglaState();
}

class _DialogoReglaState extends State<DialogoRegla> {
  late final _nombre = TextEditingController(text: widget.regla?.name);
  late final _valor = TextEditingController(text: _valorInicial());
  late TipoPricingRule _tipo =
      widget.regla?.type ?? TipoPricingRule.recargoPorcentaje;
  late final Set<int> _diasSel = {...?widget.regla?.weekdays};
  late bool _activa = widget.regla?.active ?? true;

  String _valorInicial() {
    final r = widget.regla;
    if (r == null) return '';
    if (r.percentageValue != null) {
      return '${(r.percentageValue! * 100).round()}';
    }
    return r.fixedValue == null ? '' : dom.pesosEditables(r.fixedValue!);
  }

  bool get _esPorcentaje =>
      _tipo == TipoPricingRule.recargoPorcentaje ||
      _tipo == TipoPricingRule.descuentoPorcentaje;

  @override
  void dispose() {
    _nombre.dispose();
    _valor.dispose();
    super.dispose();
  }

  double? get _porcentaje {
    final v = double.tryParse(_valor.text.trim().replaceAll(',', '.'));
    return v == null || v <= 0 || v > 100 ? null : v / 100;
  }

  int? get _monto {
    final c = dom.centavosDeTexto(_valor.text);
    return c == null || c <= 0 ? null : c;
  }

  @override
  Widget build(BuildContext context) {
    final valido =
        _nombre.text.trim().isNotEmpty &&
        (_esPorcentaje ? _porcentaje != null : _monto != null);
    return AlertDialog(
      title: Text(widget.regla == null ? 'Nueva regla' : 'Editar regla'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nombre,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Nombre'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TipoPricingRule>(
              initialValue: _tipo,
              decoration: const InputDecoration(labelText: 'Tipo'),
              items: [
                for (final t in TipoPricingRule.values)
                  DropdownMenuItem(value: t, child: Text(etiquetaTipoRegla(t))),
              ],
              onChanged: (v) => setState(() => _tipo = v ?? _tipo),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _valor,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: _esPorcentaje
                    ? 'Porcentaje (1 a 100)'
                    : 'Monto (MXN)',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Días (vacío = todos)'),
            ),
            Wrap(
              spacing: 4,
              children: [
                for (var d = 1; d <= 7; d++)
                  FilterChip(
                    label: Text(_dias[d - 1]),
                    selected: _diasSel.contains(d),
                    onSelected: (v) => setState(() {
                      if (v) {
                        _diasSel.add(d);
                      } else {
                        _diasSel.remove(d);
                      }
                    }),
                  ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Activa'),
              value: _activa,
              onChanged: (v) => setState(() => _activa = v),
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
              ? () {
                  final base =
                      widget.regla ??
                      PricingRule(
                        tenantId: UuidValue.fromString(
                          '00000000-0000-0000-0000-000000000000',
                        ),
                        name: '',
                        type: _tipo,
                      );
                  Navigator.pop(
                    context,
                    base.copyWith(
                      name: _nombre.text.trim(),
                      type: _tipo,
                      percentageValue: _esPorcentaje ? _porcentaje : null,
                      fixedValue: _esPorcentaje ? null : _monto,
                      weekdays: _diasSel.isEmpty
                          ? null
                          : (_diasSel.toList()..sort()),
                      active: _activa,
                    ),
                  );
                }
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
