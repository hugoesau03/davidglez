import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../data/notificaciones_providers.dart';

IconData _icono(String tipo) => switch (tipo) {
  'nuevo_prospecto' => Icons.person_add_alt_1_outlined,
  'cambio_cliente' => Icons.edit_note,
  'cotizacion_aceptada' => Icons.check_circle_outline,
  'cotizacion_rechazada' => Icons.cancel_outlined,
  'cita_confirmada' => Icons.event_available_outlined,
  'cita_reagendar' => Icons.event_repeat_outlined,
  'invitado_rsvp' => Icons.how_to_reg_outlined,
  'pago_vencido' => Icons.payments_outlined,
  _ => Icons.notifications_none,
};

/// "hace 5 min", "hace 2 h", "hace 3 días" o la fecha.
String haceCuanto(DateTime cuando, DateTime ahora) {
  final d = ahora.difference(cuando.toLocal());
  if (d.inMinutes < 1) return 'ahora';
  if (d.inMinutes < 60) return 'hace ${d.inMinutes} min';
  if (d.inHours < 24) return 'hace ${d.inHours} h';
  if (d.inDays < 7) return d.inDays == 1 ? 'ayer' : 'hace ${d.inDays} días';
  final f = cuando.toLocal();
  return '${f.day}/${f.month}/${f.year}';
}

/// Campana con el número de avisos sin leer; abre la lista.
class CampanaNotificaciones extends ConsumerWidget {
  const CampanaNotificaciones({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.watch(noLeidasProvider).asData?.value ?? 0;
    return IconButton(
      tooltip: n == 0 ? 'Notificaciones' : 'Notificaciones, $n sin leer',
      onPressed: () => context.go('/panel/notificaciones'),
      icon: Badge(
        isLabelVisible: n > 0,
        label: Text(n > 99 ? '99+' : '$n'),
        child: Icon(n > 0 ? Icons.notifications : Icons.notifications_none),
      ),
    );
  }
}

/// Lista de avisos: lo nuevo resaltado; tocar uno lo marca leído y abre su
/// evento.
class NotificacionesScreen extends ConsumerWidget {
  const NotificacionesScreen({super.key, this.ahora});

  /// Solo para pruebas.
  final DateTime? ahora;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lista = ref.watch(notificacionesProvider);
    final gestion = ref.read(gestionNotificacionesProvider);
    final hayNuevas = lista.asData?.value.any((n) => n.readAt == null) ?? false;
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(onPressed: () => context.go('/panel')),
        title: const Text('Notificaciones'),
        actions: [
          if (hayNuevas)
            TextButton(
              onPressed: gestion.marcarTodas,
              child: const Text('Marcar todo leído'),
            ),
          const AccionesPanel(),
        ],
      ),
      body: lista.when(
        loading: () => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (var i = 0; i < 4; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: TarjetaEsqueleto(alto: 72),
              ),
          ],
        ),
        error: (_, _) => EstadoError(
          mensaje: 'No pudimos cargar tus notificaciones.',
          alReintentar: () => ref.invalidate(notificacionesProvider),
        ),
        data: (avisos) => avisos.isEmpty
            ? ListView(
                padding: const EdgeInsets.all(24),
                children: const [
                  EstadoVacio(
                    icono: Icons.notifications_none,
                    titulo: 'Sin notificaciones',
                    mensaje:
                        'Aquí te avisaremos de prospectos nuevos, cambios y '
                        'respuestas de tus clientes, y de pagos vencidos.',
                  ),
                ],
              )
            : RefreshIndicator(
                onRefresh: () => ref.refresh(notificacionesProvider.future),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: avisos.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) => _Aviso(
                        aviso: avisos[i],
                        ahora: ahora ?? DateTime.now(),
                        alTocar: () async {
                          final a = avisos[i];
                          if (a.readAt == null) {
                            await gestion.marcarLeida(a.id!);
                          }
                          if (a.eventId != null && context.mounted) {
                            context.go('/panel/eventos/${a.eventId}');
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  const _Aviso({
    required this.aviso,
    required this.ahora,
    required this.alTocar,
  });

  final Notificacion aviso;
  final DateTime ahora;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final nueva = aviso.readAt == null;
    return Card(
      color: nueva ? tema.colorScheme.primaryContainer : null,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        onTap: alTocar,
        leading: Icon(_icono(aviso.kind), color: tema.colorScheme.primary),
        title: Text(
          aviso.title,
          style: nueva ? const TextStyle(fontWeight: FontWeight.w700) : null,
        ),
        subtitle: Text(
          [
            if (aviso.body.isNotEmpty) aviso.body,
            haceCuanto(aviso.createdAt, ahora),
          ].join('\n'),
        ),
        isThreeLine: aviso.body.isNotEmpty,
        trailing: nueva
            ? Icon(
                Icons.circle,
                size: 10,
                color: tema.colorScheme.primary,
                semanticLabel: 'Sin leer',
              )
            : null,
      ),
    );
  }
}
