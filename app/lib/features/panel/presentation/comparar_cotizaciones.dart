import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

/// Una diferencia entre dos versiones de una cotización.
class DiferenciaCotizacion {
  const DiferenciaCotizacion(this.concepto, this.antes, this.despues);

  final String concepto;

  /// Importe en la versión anterior; nulo si la línea no existía.
  final int? antes;

  /// Importe en la versión nueva; nulo si la línea desapareció.
  final int? despues;

  int get cambio => (despues ?? 0) - (antes ?? 0);
}

String _concepto(QuoteLine l) =>
    l.quantity > 1 ? '${l.optionName} × ${l.quantity}' : l.optionName;

/// Líneas que cambiaron entre [a] (anterior) y [b] (nueva): agregadas,
/// quitadas o con otro importe; más una fila de total si cambió.
List<DiferenciaCotizacion> compararVersiones(QuoteDetail a, QuoteDetail b) {
  final viejas = {
    for (final l in a.lines) '${l.categoryName}|${l.optionId}': l,
  };
  final nuevas = {
    for (final l in b.lines) '${l.categoryName}|${l.optionId}': l,
  };
  final dif = <DiferenciaCotizacion>[];
  for (final e in nuevas.entries) {
    final v = viejas[e.key];
    if (v == null) {
      dif.add(DiferenciaCotizacion(_concepto(e.value), null, e.value.amount));
    } else if (v.amount != e.value.amount || v.quantity != e.value.quantity) {
      dif.add(
        DiferenciaCotizacion(_concepto(e.value), v.amount, e.value.amount),
      );
    }
  }
  for (final e in viejas.entries) {
    if (!nuevas.containsKey(e.key)) {
      dif.add(DiferenciaCotizacion(_concepto(e.value), e.value.amount, null));
    }
  }
  if (a.quote.total != b.quote.total) {
    dif.add(DiferenciaCotizacion('Total', a.quote.total, b.quote.total));
  }
  return dif;
}

/// Elige dos versiones y muestra qué cambió entre ellas.
class DialogoComparar extends StatefulWidget {
  const DialogoComparar({super.key, required this.versiones});

  /// Versiones de la más reciente a la más antigua.
  final List<QuoteDetail> versiones;

  @override
  State<DialogoComparar> createState() => _DialogoCompararState();
}

class _DialogoCompararState extends State<DialogoComparar> {
  int _nueva = 0;
  int _vieja = 1;

  @override
  Widget build(BuildContext context) {
    final v = widget.versiones;
    final dif = compararVersiones(v[_vieja], v[_nueva]);
    DropdownButton<int> selector(int valor, ValueChanged<int?> alCambiar) =>
        DropdownButton<int>(
          value: valor,
          items: [
            for (var i = 0; i < v.length; i++)
              DropdownMenuItem(
                value: i,
                child: Text('Versión ${v[i].quote.version}'),
              ),
          ],
          onChanged: alCambiar,
        );
    return AlertDialog(
      title: const Text('Comparar versiones'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                selector(_vieja, (i) => setState(() => _vieja = i ?? _vieja)),
                const Text('→'),
                selector(_nueva, (i) => setState(() => _nueva = i ?? _nueva)),
              ],
            ),
            const SizedBox(height: 12),
            if (dif.isEmpty)
              const Text('Las dos versiones son iguales.')
            else
              for (final d in dif)
                ListTile(
                  dense: true,
                  title: Text(d.concepto),
                  subtitle: Text(
                    '${d.antes == null ? 'Nueva' : dom.formatoMxn(d.antes!)}'
                    ' → ${d.despues == null ? 'Quitada' : dom.formatoMxn(d.despues!)}',
                  ),
                  trailing: Text(
                    '${d.cambio >= 0 ? '+' : '−'}${dom.formatoMxn(d.cambio.abs())}',
                  ),
                ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cerrar'),
        ),
      ],
    );
  }
}
