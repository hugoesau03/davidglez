import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import 'volver_inicio.dart';
import '../../../shared/exportar_excel.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

String porcentajeTexto(double p) => '${p.toStringAsFixed(1)} %';

enum PeriodoRentabilidad { todo, anio, trimestre, mes }

String etiquetaPeriodo(PeriodoRentabilidad p) => switch (p) {
  PeriodoRentabilidad.todo => 'Todo',
  PeriodoRentabilidad.anio => 'Este año',
  PeriodoRentabilidad.trimestre => 'Este trimestre',
  PeriodoRentabilidad.mes => 'Este mes',
};

/// Eventos cuya fecha cae en el [periodo] respecto de [hoy].
List<RentabilidadEvento> filtrarPorPeriodo(
  List<RentabilidadEvento> filas,
  PeriodoRentabilidad periodo,
  DateTime hoy,
) {
  if (periodo == PeriodoRentabilidad.todo) return filas;
  final inicio = switch (periodo) {
    PeriodoRentabilidad.anio => DateTime.utc(hoy.year),
    PeriodoRentabilidad.trimestre => DateTime.utc(
      hoy.year,
      ((hoy.month - 1) ~/ 3) * 3 + 1,
    ),
    _ => DateTime.utc(hoy.year, hoy.month),
  };
  final fin = switch (periodo) {
    PeriodoRentabilidad.anio => DateTime.utc(hoy.year + 1),
    PeriodoRentabilidad.trimestre => DateTime.utc(
      inicio.year,
      inicio.month + 3,
    ),
    _ => DateTime.utc(hoy.year, hoy.month + 1),
  };
  return [
    for (final f in filas)
      if (!f.date.toUtc().isBefore(inicio) && f.date.toUtc().isBefore(fin)) f,
  ];
}

/// Ingreso, costo y utilidad sumados por tipo de evento, la mayor utilidad
/// primero.
List<({String tipo, int ingreso, int costo, int utilidad})> resumenPorTipo(
  List<RentabilidadEvento> filas,
) {
  final porTipo = <String, ({int ingreso, int costo})>{};
  for (final f in filas) {
    final a = porTipo[f.type] ?? (ingreso: 0, costo: 0);
    porTipo[f.type] = (ingreso: a.ingreso + f.income, costo: a.costo + f.cost);
  }
  final lista = [
    for (final e in porTipo.entries)
      (
        tipo: e.key,
        ingreso: e.value.ingreso,
        costo: e.value.costo,
        utilidad: e.value.ingreso - e.value.costo,
      ),
  ]..sort((a, b) => b.utilidad.compareTo(a.utilidad));
  return lista;
}

/// El reporte como CSV (pesos), para pegar en Excel.
String csvDeRentabilidad(List<RentabilidadEvento> filas) {
  String celda(String v) =>
      v.contains(RegExp(r'[",\n]')) ? '"${v.replaceAll('"', '""')}"' : v;
  String pesos(int c) => (c / 100).toStringAsFixed(2);
  return [
    'Cliente,Tipo,Fecha,Ingreso,Costo,Origen del costo,Utilidad,Margen %',
    for (final f in filas)
      [
        celda(f.clientName),
        f.type,
        f.date.toIso8601String().substring(0, 10),
        pesos(f.income),
        pesos(f.cost),
        f.costIsReal ? 'real' : 'estimado',
        pesos(f.margin),
        f.marginPercent.toStringAsFixed(1),
      ].join(','),
  ].join('\n');
}

/// Ingreso sin IVA contra costos por evento, real o estimado, y margen, con
/// filtro de periodo, resumen por tipo y por categoría (P19).
class RentabilidadScreen extends ConsumerStatefulWidget {
  const RentabilidadScreen({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  ConsumerState<RentabilidadScreen> createState() => _RentabilidadScreenState();
}

class _RentabilidadScreenState extends ConsumerState<RentabilidadScreen> {
  PeriodoRentabilidad _periodo = PeriodoRentabilidad.todo;

  @override
  Widget build(BuildContext context) {
    final reporte = ref.watch(rentabilidadProvider);
    final categorias = datoSiCargo(ref.watch(rentabilidadCategoriasProvider));
    final tema = Theme.of(context);
    return Scaffold(
      appBar: BarraPanel(
        leading: VolverAInicio.siHaceFalta(context),
        title: const Text('Rentabilidad'),
        actions: [
          IconButton(
            tooltip: 'Exportar a Excel',
            onPressed: () async {
              final filas = datoSiCargo(reporte);
              if (filas == null) return;
              final mensajes = ScaffoldMessenger.of(context);
              await compartirExcelDeCsv(
                csv: csvDeRentabilidad(
                  filtrarPorPeriodo(
                    filas,
                    _periodo,
                    widget.hoy ?? DateTime.now(),
                  ),
                ),
                nombreArchivo: 'rentabilidad',
                hoja: 'Rentabilidad',
              );
              mensajes.showSnackBar(
                const SnackBar(content: Text('Reporte exportado a Excel.')),
              );
            },
            icon: const Icon(Icons.file_download_outlined),
          ),
          const AccionesPanel(),
        ],
      ),
      body: reporte.when(
        loading: () => const ListaEsqueleto(alto: 96),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar el reporte.',
            alReintentar: () => ref.invalidate(rentabilidadProvider),
          ),
        ),
        data: (todas) {
          if (todas.isEmpty) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                EstadoVacio(
                  icono: Icons.insights_outlined,
                  titulo: 'Aún no hay cotizaciones aceptadas.',
                  mensaje:
                      'El margen de cada evento aparece aquí cuando el '
                      'cliente acepta su cotización.',
                ),
              ],
            );
          }
          final filas = filtrarPorPeriodo(
            todas,
            _periodo,
            widget.hoy ?? DateTime.now(),
          );
          final ingreso = filas.fold<int>(0, (s, f) => s + f.income);
          final costo = filas.fold<int>(0, (s, f) => s + f.cost);
          final margen = ingreso - costo;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final p in PeriodoRentabilidad.values)
                    ChoiceChip(
                      label: Text(etiquetaPeriodo(p)),
                      selected: _periodo == p,
                      onSelected: (_) => setState(() => _periodo = p),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  title: Text('Ingreso ${dom.formatoMxn(ingreso)}'),
                  subtitle: Text(
                    'Costos ${dom.formatoMxn(costo)} · '
                    'Utilidad ${dom.formatoMxn(margen)} · '
                    'Margen ${porcentajeTexto(ingreso == 0 ? 0 : margen * 100 / ingreso)}',
                  ),
                ),
              ),
              if (filas.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('No hay eventos en este periodo.')),
                ),
              for (final f in filas)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () => context.go('/panel/eventos/${f.eventId.uuid}'),
                    title: Text(
                      '${f.clientName} · ${etiquetaTipoEvento(f.type)}',
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${dom.formatoFechaEvento(f.date)} · '
                          'Costo ${dom.formatoMxn(f.cost)} '
                          '(${f.costIsReal ? 'real' : 'estimado'})',
                        ),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: (f.marginPercent / 100).clamp(0.0, 1.0),
                          color: f.margin < 0 ? tema.colorScheme.error : null,
                        ),
                      ],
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
              if (filas.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Utilidad por tipo', style: tema.textTheme.titleMedium),
                for (final t in resumenPorTipo(filas))
                  ListTile(
                    dense: true,
                    title: Text(etiquetaTipoEvento(t.tipo)),
                    trailing: Text(dom.formatoMxn(t.utilidad)),
                  ),
              ],
              if (categorias != null && categorias.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Utilidad estimada por categoría',
                  style: tema.textTheme.titleMedium,
                ),
                for (final c in categorias)
                  ListTile(
                    dense: true,
                    title: Text(c.name),
                    subtitle: Text(
                      'Ingreso ${dom.formatoMxn(c.income)} · '
                      'Costo ${dom.formatoMxn(c.cost)}',
                    ),
                    trailing: Text(dom.formatoMxn(c.income - c.cost)),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
