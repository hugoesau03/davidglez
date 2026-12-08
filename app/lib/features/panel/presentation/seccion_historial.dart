import 'dart:convert';

import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';
import 'seccion_cotizaciones.dart' show etiquetaEstadoCotizacion;

/// Frase en español de un movimiento del historial.
String describirMovimiento(MovimientoHistorial m) {
  Map<String, dynamic> datos(String? json) {
    if (json == null) return const {};
    try {
      final d = jsonDecode(json);
      return d is Map<String, dynamic> ? d : const {};
    } on FormatException {
      return const {};
    }
  }

  final despues = datos(m.after);
  String? texto(String clave) => despues[clave]?.toString();
  final etapa = _etapa(texto('status'));
  final estadoCotizacion = _estadoCotizacion(texto('status'));
  return switch ((m.entity, m.action)) {
    // Evento.
    ('event', 'create') => 'Evento creado',
    ('event', 'update') => 'Datos del evento actualizados',
    ('event', 'status_change') => 'Etapa: $etapa',
    ('event', 'module_change') => 'Módulos del portal actualizados',
    ('event', 'portal_link_generated') => 'Link del portal generado',
    ('event', 'portal_link_requested') => 'El cliente pidió su link del portal',
    ('event', 'quote_items') => 'Qué se cotiza: actualizado',
    ('event', 'quote_items_reset') => 'Qué se cotiza: volvió a la plantilla',
    ('event', 'quote_import_template') => 'Plantilla importada a la cotización',
    ('event', 'quote_guests') => 'Rango de invitados de la cotización',
    ('event', 'invitation_customized') => 'Invitación digital personalizada',
    // Cotización.
    ('quote', 'create') => 'Cotización creada',
    ('quote', 'send_and_freeze') => 'Cotización enviada y congelada',
    ('quote', 'status_change') => 'Cotización $estadoCotizacion',
    ('quote', 'whatsapp_queued') => 'Cotización enviada por WhatsApp',
    ('quote_change_request', 'create') => 'El cliente propuso una cotización',
    ('quote_change_request', 'approve') => 'Propuesta del cliente aprobada',
    ('quote_change_request', 'reject') => 'Propuesta del cliente rechazada',
    // Pagos y costos.
    ('event_payment', 'create') => 'Pago agregado al plan',
    ('event_payment', 'paid') => 'Pago registrado',
    ('event_payment', 'update') => 'Pago actualizado',
    ('event_payment', 'delete') => 'Pago eliminado del plan',
    ('event_cost', 'create') => 'Costo agregado',
    ('event_cost', 'update') => 'Costo actualizado',
    ('event_cost', 'delete') => 'Costo eliminado',
    // Invitados.
    ('guest', 'create') => 'Invitados agregados',
    ('guest', 'update') => 'Invitado actualizado',
    ('guest', 'delete') => 'Invitado eliminado',
    ('guest', 'rsvp') =>
      'Invitado respondió: ${_rsvp(texto('rsvp'))}'
          '${texto('seats') == null || texto('seats') == '0' ? '' : ' (${texto('seats')})'}',
    ('guest', 'checkin') => 'Entrada registrada',
    ('guest', 'invite_queued') => 'Invitaciones en la cola de WhatsApp',
    ('guest', 'reminder_queued') => 'Recordatorios en la cola de WhatsApp',
    // Citas, avisos, pendientes y programa.
    ('appointment', 'create') => 'Cita agendada',
    ('appointment', 'update') => 'Cita actualizada',
    ('appointment', 'reschedule') => 'Cita movida',
    ('appointment', 'delete') => 'Cita eliminada',
    ('appointment', 'status_change') => 'Estado de la cita actualizado',
    ('appointment', 'resend_confirmation') => 'Confirmación de cita reenviada',
    ('appointment', 'client_confirmed') => 'El cliente confirmó su cita',
    ('appointment', 'client_asked_reschedule') =>
      'El cliente pidió reagendar su cita',
    ('announcement', 'create') => 'Aviso publicado',
    ('announcement', 'update') => 'Aviso actualizado',
    ('announcement', 'delete') => 'Aviso eliminado',
    ('event_task', 'create') => 'Pendiente agregado',
    ('event_task', 'complete') => 'Pendiente terminado',
    ('event_task', 'reopen') => 'Pendiente reabierto',
    ('event_task', 'delete') => 'Pendiente eliminado',
    ('program_item', 'create') => 'Programa: actividad agregada',
    ('program_item', 'update') => 'Programa: actividad actualizada',
    ('program_item', 'delete') => 'Programa: actividad eliminada',
    // Lo demás: entidad y acción en español.
    _ => '${_entidad(m.entity)}: ${_accion(m.action)}',
  };
}

String _etapa(String? nombre) {
  for (final e in EstadoEvento.values) {
    if (e.name == nombre) return etiquetaEstadoEvento(e);
  }
  return nombre ?? '';
}

String _estadoCotizacion(String? nombre) {
  for (final e in EstadoCotizacion.values) {
    if (e.name == nombre) return etiquetaEstadoCotizacion(e).toLowerCase();
  }
  return nombre ?? '';
}

String _rsvp(String? nombre) => switch (nombre) {
  'confirmado' => 'asistirá',
  'noAsistira' => 'no asistirá',
  'pendiente' => 'pendiente',
  'enviado' => 'invitación enviada',
  'sinRespuesta' => 'sin respuesta',
  _ => nombre ?? '',
};

String _entidad(String e) => switch (e) {
  'event' => 'Evento',
  'quote' => 'Cotización',
  'quote_change_request' => 'Propuesta del cliente',
  'event_payment' => 'Pago',
  'event_cost' => 'Costo',
  'guest' => 'Invitado',
  'appointment' => 'Cita',
  'announcement' => 'Aviso',
  'event_task' => 'Pendiente',
  'program_item' => 'Programa',
  'closed_day' => 'Día cerrado',
  'inventory_item' => 'Artículo de inventario',
  'client' => 'Cliente',
  'tenant' => 'Planeador',
  'app_user' => 'Usuario',
  'event_type' => 'Tipo de evento',
  'pricing_rule' => 'Regla de precio',
  'quote_form' => 'Plantilla',
  'quote_category' => 'Categoría del catálogo',
  'quote_field' => 'Grupo del catálogo',
  'quote_option' => 'Producto del catálogo',
  _ => e,
};

String _accion(String a) => switch (a) {
  'create' => 'creado',
  'update' => 'actualizado',
  'delete' => 'eliminado',
  'activate' || 'reactivate' => 'activado',
  'deactivate' => 'desactivado',
  'rename' => 'nombre cambiado',
  'reorder' => 'orden cambiado',
  'template' => 'qué incluye actualizado',
  'close' => 'cerrado',
  'open' => 'abierto',
  'invite' => 'invitado',
  'change_role' => 'rol cambiado',
  'change_permissions' => 'permisos cambiados',
  'branding_update' => 'marca actualizada',
  'settings_update' => 'ajustes actualizados',
  'status_change' => 'estado cambiado',
  _ => a.replaceAll('_', ' '),
};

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
