import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

String porcentajeTexto(double p) => '${p.toStringAsFixed(1)} %';

/// Ingreso sin IVA contra costos por evento, real o estimado, y margen.
class RentabilidadScreen extends ConsumerWidget {
  const RentabilidadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reporte = ref.watch(rentabilidadProvider);
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Rentabilidad')),
      body: reporte.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(rentabilidadProvider),
            child: const Text('No pudimos cargar el reporte. Reintentar'),
          ),
        ),
        data: (filas) {
          if (filas.isEmpty) {
            return const Center(
              child: Text('Aún no hay cotizaciones aceptadas.'),
            );
          }
          final ingreso = filas.fold<int>(0, (s, f) => s + f.income);
          final margen = filas.fold<int>(0, (s, f) => s + f.margin);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  title: Text('Ingreso ${dom.formatoMxn(ingreso)}'),
                  subtitle: Text(
                    'Margen ${dom.formatoMxn(margen)} · '
                    '${porcentajeTexto(ingreso == 0 ? 0 : margen * 100 / ingreso)}',
                  ),
                ),
              ),
              for (final f in filas)
                Card(
                  child: ListTile(
                    onTap: () => context.go('/panel/eventos/${f.eventId.uuid}'),
                    title: Text(
                      '${f.clientName} · ${etiquetaTipoEvento(f.type)}',
                    ),
                    subtitle: Text(
                      '${dom.formatoFechaEvento(f.date)} · '
                      'Costo ${dom.formatoMxn(f.cost)} '
                      '(${f.costIsReal ? 'real' : 'estimado'})',
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          dom.formatoMxn(f.margin),
                          style: tema.textTheme.titleSmall?.copyWith(
                            color: f.margin < 0 ? tema.colorScheme.error : null,
                          ),
                        ),
                        Text(porcentajeTexto(f.marginPercent)),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
