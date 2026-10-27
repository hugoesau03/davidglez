import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' show formatoFechaEvento;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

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

  @override
  Widget build(BuildContext context) {
    final eventos = ref.watch(eventosProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eventos'),
        actions: [
          IconButton(
            tooltip: _calendario ? 'Ver lista' : 'Ver calendario',
            onPressed: () => setState(() => _calendario = !_calendario),
            icon: Icon(_calendario ? Icons.view_list : Icons.calendar_month),
          ),
        ],
      ),
      floatingActionButton:
          ref.watch(yoProvider).value?.role == Role.adminPlaneador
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
                    child: Esqueleto(alto: 68, radio: 16),
                  ),
              ],
            ),
            error: (_, _) => _Mensaje(
              texto: 'No pudimos cargar los eventos.',
              accion: TextButton(
                onPressed: () => ref.invalidate(eventosProvider),
                child: const Text('Reintentar'),
              ),
            ),
            data: (lista) {
              final visibles = filtrarEventos(
                lista,
                busqueda: _busqueda,
                filtro: _filtro,
              );
              return Column(
                children: [
                  _Filtros(
                    filtro: _filtro,
                    alBuscar: (t) => setState(() => _busqueda = t),
                    alFiltrar: (f) => setState(() => _filtro = f),
                  ),
                  Expanded(
                    child: _calendario
                        ? CalendarioEventos(
                            eventos: visibles,
                            alAbrirEvento: (e) =>
                                context.go('/panel/eventos/${e.id}'),
                            alTocarDia: (d) => context.go(
                              '/panel/eventos/nuevo?fecha=${d.toIso8601String().substring(0, 10)}',
                            ),
                          )
                        : visibles.isEmpty
                        ? _Mensaje(
                            texto: lista.isEmpty
                                ? 'Aún no hay eventos.'
                                : 'Ningún evento coincide con el filtro.',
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
              hintText: 'Cliente o lugar',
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
        subtitle: Text(detalle),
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

class _Mensaje extends StatelessWidget {
  const _Mensaje({required this.texto, this.accion});

  final String texto;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text(texto), ?accion],
      ),
    );
  }
}
