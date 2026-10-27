import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart'
    show diasParaEvento, formatoFechaEvento, textoDiasParaEvento;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

/// Expediente de un evento (P5 · Resumen). Las demás pestañas se agregan
/// conforme existan sus módulos.
class EventoScreen extends ConsumerWidget {
  const EventoScreen({super.key, required this.eventoId, this.hoy});

  final UuidValue eventoId;

  /// Solo para pruebas: fecha de "hoy".
  final DateTime? hoy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detalle = ref.watch(eventoDetalleProvider(eventoId));
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/panel/eventos')),
        title: const Text('Evento'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: detalle.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Esqueleto(alto: 160, radio: 16),
            ),
            error: (_, _) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('No pudimos cargar el evento.'),
                TextButton(
                  onPressed: () =>
                      ref.invalidate(eventoDetalleProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
            data: (e) => _Contenido(evento: e, hoy: hoy ?? DateTime.now()),
          ),
        ),
      ),
    );
  }
}

class _Contenido extends StatelessWidget {
  const _Contenido({required this.evento, required this.hoy});

  final EventDetail evento;
  final DateTime hoy;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final color = colorEstadoEvento(evento.status, tema.colorScheme);
    final contacto = [
      if (evento.clientPhone != null && evento.clientPhone!.isNotEmpty)
        evento.clientPhone!,
      ?evento.clientEmail,
    ].join(' · ');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(evento.clientName, style: tema.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Chip(
              label: Text(etiquetaEstadoEvento(evento.status)),
              side: BorderSide(color: color),
            ),
            Text(etiquetaTipoEvento(evento.type)),
            Text(
              textoDiasParaEvento(diasParaEvento(evento.date, hoy)),
              style: tema.textTheme.labelLarge,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _Dato('Fecha', formatoFechaEvento(evento.date)),
              _Dato('Lugar', evento.place),
              _Dato('Cliente', contacto),
              _Dato('Coordinador', evento.coordinatorName),
              _Dato('Formulario de cotización', evento.quoteFormName),
            ],
          ),
        ),
      ],
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato(this.etiqueta, this.valor);

  final String etiqueta;
  final String? valor;

  @override
  Widget build(BuildContext context) {
    final vacio = valor == null || valor!.isEmpty;
    return ListTile(
      title: Text(etiqueta, style: Theme.of(context).textTheme.labelMedium),
      subtitle: Text(
        vacio ? 'Sin definir' : valor!,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
