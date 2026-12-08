import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/acciones_panel.dart';
import '../../panel/data/panel_providers.dart';
import '../../panel/presentation/etiquetas_evento.dart';

/// Eventos en los que tiene sentido abrir la puerta: confirmados, en
/// planeación o ya realizados, los más próximos primero (K1).
List<EventSummary> eventosParaCheckin(List<EventSummary> todos) {
  const validos = {
    EstadoEvento.confirmado,
    EstadoEvento.enPlaneacion,
    EstadoEvento.realizado,
  };
  final lista = [
    for (final e in todos)
      if (validos.contains(e.status)) e,
  ];
  lista.sort((a, b) => a.date.compareTo(b.date));
  return lista;
}

/// K1 · Elegir evento: el equipo escoge a qué evento le toma la entrada.
class ElegirEventoScreen extends ConsumerWidget {
  const ElegirEventoScreen({super.key, this.alElegir});

  /// Solo para pruebas: reemplaza la navegación.
  final void Function(BuildContext, EventSummary)? alElegir;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventos = ref.watch(eventosProvider);
    // Fuera del marco del panel: carga los nombres de los tipos aquí.
    ref.watch(tiposEventoProvider);
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(onPressed: () => context.go('/panel')),
        title: const Text('Check-in · Elige el evento'),
        actions: const [AccionesPanel()],
      ),
      body: eventos.when(
        loading: () => const ListaEsqueleto(),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar los eventos.',
            alReintentar: () => ref.invalidate(eventosProvider),
          ),
        ),
        data: (todos) {
          final lista = eventosParaCheckin(todos);
          if (lista.isEmpty) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                EstadoVacio(
                  icono: Icons.qr_code_scanner,
                  titulo: 'No hay eventos confirmados para el check-in.',
                  mensaje:
                      'Aparecerán aquí cuando un evento pase a Confirmado.',
                ),
              ],
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final e in lista)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.qr_code_scanner),
                    title: Text(
                      '${e.clientName} · ${etiquetaTipoEvento(e.type)}',
                    ),
                    subtitle: Text(
                      '${dom.formatoFechaEvento(e.date)}'
                      '${e.place == null ? '' : ' · ${e.place}'}',
                    ),
                    onTap: () => (alElegir ?? _abrir)(context, e),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  static void _abrir(BuildContext context, EventSummary e) =>
      context.go('/checkin/${e.id.uuid}');
}
