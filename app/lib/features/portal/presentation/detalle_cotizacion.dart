import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

/// Diferencia (centavos) entre el total nuevo y el de la cotización actual;
/// nula si no hay cotización con qué comparar.
int? diferenciaContraActual(int totalNuevo, int? totalActual) =>
    totalActual == null ? null : totalNuevo - totalActual;

/// "+$1,500.00", "−$300.00" o "Sin cambio".
String textoDeDiferencia(int dif) {
  if (dif == 0) return 'Sin cambio';
  return '${dif > 0 ? '+' : '−'}${dom.formatoMxn(dif.abs())}';
}

/// Resumen detallado del cotizador (C2): líneas agrupadas por categoría con su
/// subtotal, recargos o descuentos, IVA, total, número de mesas y la
/// diferencia contra la cotización actual.
class DetalleCotizacion extends StatelessWidget {
  const DetalleCotizacion({
    super.key,
    required this.resultado,
    this.totalActual,
  });

  final QuoteResult resultado;
  final int? totalActual;

  @override
  Widget build(BuildContext context) {
    final r = resultado;
    final tema = Theme.of(context);
    final dif = diferenciaContraActual(r.total, totalActual);

    Widget fila(String izq, String der, {TextStyle? estilo}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(izq, style: estilo)),
          Text(der, style: estilo),
        ],
      ),
    );

    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(16),
      children: [
        Text('Resumen de tu cotización', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        if (r.lines.isEmpty)
          const Text('Aún no eliges nada.')
        else
          for (final g in r.groups) ...[
            fila(
              g.name,
              dom.formatoMxn(g.subtotal),
              estilo: tema.textTheme.titleSmall,
            ),
            for (final l in r.lines.where((l) => l.categoryId == g.categoryId))
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: fila(
                  l.quantity > 1
                      ? '${l.optionName} × ${l.quantity}'
                      : l.optionName,
                  l.acceptsBudget ? 'Por cotizar' : dom.formatoMxn(l.amount),
                  estilo: tema.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 6),
          ],
        const Divider(),
        fila('Subtotal', dom.formatoMxn(r.subtotal)),
        for (final a in r.adjustments) fila(a.name, dom.formatoMxn(a.amount)),
        fila('IVA', dom.formatoMxn(r.iva)),
        fila(
          'Total',
          dom.formatoMxn(r.total),
          estilo: tema.textTheme.titleMedium,
        ),
        if (r.tables > 0) ...[
          const SizedBox(height: 4),
          Text(
            '${r.tables} mesas de ${r.tableCapacity} personas',
            style: tema.textTheme.bodySmall,
          ),
        ],
        if (dif != null) ...[
          const SizedBox(height: 8),
          Text(
            'Contra tu cotización actual (${dom.formatoMxn(totalActual!)}): '
            '${textoDeDiferencia(dif)}',
            style: tema.textTheme.bodyMedium?.copyWith(
              color: dif > 0 ? tema.colorScheme.error : null,
            ),
          ),
        ],
      ],
    );
  }
}
