import 'dart:convert';

import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';

/// Frase en español de un movimiento del historial.
String describirMovimiento(MovimientoHistorial m) {
  Map<String, dynamic> datos(String? json) =>
      json == null ? const {} : (jsonDecode(json) as Map<String, dynamic>);
  final despues = datos(m.after);
  return switch ((m.entity, m.action)) {
    ('event', 'status_change') => 'Etapa: ${despues['status']}',
    ('event', 'create') => 'Evento creado',
    ('quote', 'send_and_freeze') => 'Cotización enviada y congelada',
    ('quote', 'status_change') => 'Cotización ${despues['status']}',
    ('quote', 'create') => 'Cotización creada',
    ('event_payment', 'create') => 'Pago agregado al plan',
    ('event_payment', 'paid') => 'Pago registrado',
    ('event_payment', 'delete') => 'Pago eliminado del plan',
    ('event_cost', _) => 'Costo ${m.action}',
    ('quote_change_request', 'create') => 'El cliente propuso una cotización',
    ('quote_change_request', 'approve') => 'Propuesta aprobada',
    ('quote_change_request', 'reject') => 'Propuesta rechazada',
    ('guest', 'create') => 'Invitados agregados',
    ('guest', 'rsvp') => 'Invitado respondió: ${despues['rsvp']}',
    ('guest', 'checkin') => 'Entrada registrada',
    ('guest', 'invite_queued') => 'Invitaciones en la cola de WhatsApp',
    _ => '${m.entity} · ${m.action}',
  };
}

String quienHizo(MovimientoHistorial m) => switch (m.actor) {
  'team' => m.actorName ?? 'Equipo',
  'client' => 'Cliente',
  'system' => 'Sistema',
  'aether' => 'Aether',
  _ => m.actor,
};

String _fechaHora(DateTime t) {
  final l = t.toLocal();
  String d2(int n) => n.toString().padLeft(2, '0');
  return '${d2(l.day)}/${d2(l.month)}/${l.year} ${d2(l.hour)}:${d2(l.minute)}';
}

/// Línea de tiempo de todo lo que pasó en el evento (P12).
class SeccionHistorial extends ConsumerWidget {
  const SeccionHistorial({super.key, required this.eventoId});

  final UuidValue eventoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historial = ref.watch(historialProvider(eventoId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Historial',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            historial.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar el historial.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(historialProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const ListTile(title: Text('Aún no hay movimientos.'))
                  : Column(
                      children: [
                        for (final m in lista)
                          ListTile(
                            dense: true,
                            leading: const Icon(Icons.history, size: 20),
                            title: Text(describirMovimiento(m)),
                            subtitle: Text(
                              '${quienHizo(m)} · ${_fechaHora(m.createdAt)}',
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
