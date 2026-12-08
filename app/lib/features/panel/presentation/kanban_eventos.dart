import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

/// Columnas del kanban, en orden de avance.
const etapasKanban = [
  EstadoEvento.prospecto,
  EstadoEvento.cotizado,
  EstadoEvento.confirmado,
  EstadoEvento.enPlaneacion,
  EstadoEvento.realizado,
];

/// Eventos agrupados por etapa para el kanban; los perdidos no se muestran.
Map<EstadoEvento, List<EventSummary>> agruparPorEtapa(
  List<EventSummary> eventos,
) {
  final grupos = {for (final e in etapasKanban) e: <EventSummary>[]};
  for (final ev in eventos) {
    grupos[ev.status]?.add(ev);
  }
  for (final lista in grupos.values) {
    lista.sort((a, b) => a.date.compareTo(b.date));
  }
  return grupos;
}

/// Kanban por etapa del tablero (P1). Arrastra una tarjeta a otra columna
/// para cambiar la etapa; pasar a Confirmado pide confirmación.
class KanbanEventos extends ConsumerWidget {
  const KanbanEventos({super.key, required this.eventos, this.alMover});

  final List<EventSummary> eventos;

  /// Solo para pruebas: reemplaza el cambio real de etapa.
  final Future<void> Function(EventSummary, EstadoEvento)? alMover;

  Future<void> _mover(
    BuildContext context,
    WidgetRef ref,
    EventSummary e,
    EstadoEvento hacia,
  ) async {
    if (e.status == hacia) return;
    final mensajes = ScaffoldMessenger.of(context);
    if (!dom.puedeCambiarEvento(
      dom.EstadoEvento.values.byName(e.status.name),
      dom.EstadoEvento.values.byName(hacia.name),
    )) {
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            'Un evento ${etiquetaEstadoEvento(e.status).toLowerCase()} no '
            'puede pasar a ${etiquetaEstadoEvento(hacia).toLowerCase()}.',
          ),
        ),
      );
      return;
    }
    if (hacia == EstadoEvento.confirmado) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('¿Confirmar el evento?'),
          content: Text(
            'Se aparta la fecha y se reserva el inventario de '
            '${e.clientName}.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Confirmar'),
            ),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
    }
    try {
      if (alMover != null) {
        await alMover!(e, hacia);
      } else {
        await ref.read(cambiarEtapaProvider)(e.id, hacia, null);
      }
    } on AetherException catch (ex) {
      mensajes.showSnackBar(SnackBar(content: Text(ex.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos cambiar la etapa.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final grupos = agruparPorEtapa(eventos);
    final admin = ref.watch(yoProvider).value.veDinero;
    final tema = Theme.of(context);
    return SizedBox(
      height: 320,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final etapa in etapasKanban)
            DragTarget<EventSummary>(
              onWillAcceptWithDetails: (d) => d.data.status != etapa,
              onAcceptWithDetails: (d) => _mover(context, ref, d.data, etapa),
              builder: (context, candidatos, _) => Container(
                key: ValueKey('columna-${etapa.name}'),
                width: 220,
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: candidatos.isEmpty
                      ? tema.colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.4,
                        )
                      : tema.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${etiquetaEstadoEvento(etapa)} (${grupos[etapa]!.length})',
                      style: tema.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView(
                        children: [
                          for (final e in grupos[etapa]!)
                            LongPressDraggable<EventSummary>(
                              data: e,
                              feedback: Material(
                                color: Colors.transparent,
                                child: SizedBox(
                                  width: 200,
                                  child: _Tarjeta(evento: e, admin: admin),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.4,
                                child: _Tarjeta(evento: e, admin: admin),
                              ),
                              child: InkWell(
                                onTap: () =>
                                    context.go('/panel/eventos/${e.id.uuid}'),
                                child: _Tarjeta(evento: e, admin: admin),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Tarjeta extends StatelessWidget {
  const _Tarjeta({required this.evento, required this.admin});

  final EventSummary evento;
  final bool admin;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        // Holgura para que el texto no toque las esquinas redondeadas.
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              etiquetaTipoEvento(evento.type),
              style: tema.textTheme.labelSmall,
            ),
            const SizedBox(height: 2),
            Text(
              evento.clientName,
              style: tema.textTheme.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '${dom.formatoFechaEvento(evento.date)}'
              '${evento.guests == null ? '' : ' · ${evento.guests} inv.'}',
              style: tema.textTheme.bodySmall,
            ),
            if (admin && evento.quotedTotal != null)
              Text(
                dom.formatoMxn(evento.quotedTotal!),
                style: tema.textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}
