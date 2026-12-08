import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' show formatoFechaEvento, formatoMxn;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../../../shared/permisos.dart';
import '../../../shared/exportar_excel.dart';
import '../data/panel_providers.dart';
import 'calendario_eventos.dart';
import 'etiquetas_evento.dart';
import 'filtro_eventos.dart';

class EventosScreen extends ConsumerStatefulWidget {
  const EventosScreen({super.key});

  @override
  ConsumerState<EventosScreen> createState() => _EventosScreenState();
}

class _EventosScreenState extends ConsumerState<EventosScreen> {
  String _busqueda = '';
  FiltroEtapa _filtro = const FiltroEtapa.activos();
  bool _calendario = false;
  String? _tipo;
  UuidValue? _coordinador;

  Future<void> _exportar(List<EventSummary> visibles) async {
    final mensajes = ScaffoldMessenger.of(context);
    final conMontos = ref.read(yoProvider).value.veDinero;
    await compartirExcelDeCsv(
      csv: csvDeEventos(visibles, conMontos: conMontos),
      nombreArchivo: 'eventos',
      hoja: 'Eventos',
    );
    mensajes.showSnackBar(
      SnackBar(content: Text('${visibles.length} eventos exportados a Excel.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final eventos = ref.watch(eventosProvider);
    final hoy = DateTime.now();
    final citas =
        datoSiCargo(
          ref.watch(
            citasProvider((
              desde: DateTime(hoy.year, hoy.month - 1),
              hasta: DateTime(hoy.year, hoy.month + 13),
            )),
          ),
        ) ??
        const <CitaInfo>[];
    return Scaffold(
      appBar: BarraPanel(
        title: const Text('Eventos'),
        actions: [
          IconButton(
            tooltip: 'Exportar a Excel',
            onPressed: () {
              final lista = ref.read(eventosProvider).value;
              if (lista != null) {
                _exportar(
                  filtrarEventos(
                    lista,
                    busqueda: _busqueda,
                    filtro: _filtro,
                    tipo: _tipo,
                    coordinadorId: _coordinador,
                  ),
                );
              }
            },
            icon: const Icon(Icons.file_download_outlined),
          ),
          IconButton(
            tooltip: _calendario ? 'Ver lista' : 'Ver calendario',
            onPressed: () => setState(() => _calendario = !_calendario),
            icon: Icon(_calendario ? Icons.view_list : Icons.calendar_month),
          ),
          const AccionesPanel(),
        ],
      ),
      floatingActionButton: ref.watch(yoProvider).value.puedeEditarEventos
          ? FloatingActionButton.extended(
              onPressed: () => context.go('/panel/eventos/nuevo'),
              icon: const Icon(Icons.add),
              label: const Text('Nuevo evento'),
            )
          : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: eventos.when(
            loading: () => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (var i = 0; i < 4; i++)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: TarjetaEsqueleto(alto: 68),
                  ),
              ],
            ),
            error: (_, _) => Center(
              child: EstadoError(
                mensaje: 'No pudimos cargar los eventos.',
                alReintentar: () => ref.invalidate(eventosProvider),
              ),
            ),
            data: (lista) {
              final visibles = filtrarEventos(
                lista,
                busqueda: _busqueda,
                filtro: _filtro,
                tipo: _tipo,
                coordinadorId: _coordinador,
              );
              final admin = ref.watch(yoProvider).value.veDinero;
              final tipos = {for (final e in lista) e.type}.toList()..sort();
              final coordinadores = {
                for (final e in lista)
                  if (e.coordinatorId != null)
                    e.coordinatorId!: e.coordinatorName ?? '',
              };
              return Column(
                children: [
                  _Filtros(
                    filtro: _filtro,
                    alBuscar: (t) => setState(() => _busqueda = t),
                    alFiltrar: (f) => setState(() => _filtro = f),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        DropdownButton<String?>(
                          value: _tipo,
                          hint: const Text('Tipo'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('Todos los tipos'),
                            ),
                            for (final t in tipos)
                              DropdownMenuItem(
                                value: t,
                                child: Text(etiquetaTipoEvento(t)),
                              ),
                          ],
                          onChanged: (v) => setState(() => _tipo = v),
                        ),
                        if (coordinadores.isNotEmpty)
                          DropdownButton<UuidValue?>(
                            value: _coordinador,
                            hint: const Text('Coordinador'),
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('Todos los coordinadores'),
                              ),
                              for (final c in coordinadores.entries)
                                DropdownMenuItem(
                                  value: c.key,
                                  child: Text(c.value),
                                ),
                            ],
                            onChanged: (v) => setState(() => _coordinador = v),
                          ),
                        Text(
                          '${visibles.length} eventos'
                          '${admin ? ' · ${formatoMxn(totalCotizado(visibles))} cotizado' : ''}',
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _calendario
                        ? CalendarioEventos(
                            eventos: visibles,
                            citas: citas,
                            alAbrirEvento: (e) =>
                                context.go('/panel/eventos/${e.id}'),
                            alTocarDia: (d) => context.go(
                              '/panel/eventos/nuevo?fecha=${d.toIso8601String().substring(0, 10)}',
                            ),
                          )
                        : visibles.isEmpty
                        ? ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              lista.isEmpty
                                  ? const EstadoVacio(
                                      icono: Icons.event_outlined,
                                      titulo: 'Aún no hay eventos.',
                                      mensaje:
                                          'Registra uno con "Nuevo evento" o '
                                          'comparte tu link de registro con '
                                          'tus prospectos.',
                                    )
                                  : const EstadoVacio(
                                      icono: Icons.filter_alt_off_outlined,
                                      titulo:
                                          'Ningún evento coincide con el filtro.',
                                      mensaje:
                                          'Prueba con otra búsqueda o quita '
                                          'los filtros.',
                                    ),
                            ],
                          )
                        : RefreshIndicator(
                            onRefresh: () =>
                                ref.refresh(eventosProvider.future),
                            child: ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: visibles.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (_, i) =>
                                  _TarjetaEvento(evento: visibles[i]),
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Filtros extends StatelessWidget {
  const _Filtros({
    required this.filtro,
    required this.alBuscar,
    required this.alFiltrar,
  });

  final FiltroEtapa filtro;
  final ValueChanged<String> alBuscar;
  final ValueChanged<FiltroEtapa> alFiltrar;

  @override
  Widget build(BuildContext context) {
    final opciones = <(String, FiltroEtapa)>[
      ('Activos', const FiltroEtapa.activos()),
      ('Todos', const FiltroEtapa.todos()),
      for (final e in EstadoEvento.values)
        (etiquetaEstadoEvento(e), FiltroEtapa.etapa(e)),
    ];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            onChanged: alBuscar,
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
              hintText: 'Cliente, lugar o teléfono',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              for (final (texto, f) in opciones)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(texto),
                    selected: filtro == f,
                    onSelected: (_) => alFiltrar(f),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TarjetaEvento extends StatelessWidget {
  const _TarjetaEvento({required this.evento});

  final EventSummary evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colorEstado = colorEstadoEvento(evento.status, tema.colorScheme);
    final detalle = [
      formatoFechaEvento(evento.date),
      if (evento.place != null) evento.place!,
    ].join(' · ');

    return Card(
      child: ListTile(
        onTap: () => context.go('/panel/eventos/${evento.id}'),
        title: Text(
          '${etiquetaTipoEvento(evento.type)} · ${evento.clientName}',
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(detalle),
            if (evento.quotedTotal != null) ...[
              const SizedBox(height: 4),
              Text(
                '${formatoMxn(evento.quotedTotal!)} · pagado '
                '${formatoMxn(evento.paidAmount ?? 0)}',
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(value: fraccionPagada(evento)),
            ],
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: colorEstado),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            etiquetaEstadoEvento(evento.status),
            style: tema.textTheme.labelMedium?.copyWith(color: colorEstado),
          ),
        ),
      ),
    );
  }
}
