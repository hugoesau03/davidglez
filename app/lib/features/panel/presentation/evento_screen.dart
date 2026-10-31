import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';
import 'aviso_cambios.dart';
import 'dialogo_editar_evento.dart';
import 'dialogo_link_portal.dart';
import 'etiquetas_evento.dart';
import 'seccion_avisos.dart';
import 'seccion_costos.dart';
import 'seccion_cotizaciones.dart';
import 'seccion_historial.dart';
import 'seccion_invitados.dart';
import 'seccion_modulos.dart';
import 'seccion_pagos.dart';
import 'seccion_pendientes.dart';
import 'seccion_programa.dart';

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
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: detalle.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Esqueleto(alto: 160, radio: 16),
            ),
            error: (_, _) => Center(
              child: EstadoError(
                mensaje: 'No pudimos cargar el evento.',
                alReintentar: () =>
                    ref.invalidate(eventoDetalleProvider(eventoId)),
              ),
            ),
            data: (e) => _Contenido(evento: e, hoy: hoy ?? DateTime.now()),
          ),
        ),
      ),
    );
  }
}

class _Contenido extends ConsumerStatefulWidget {
  const _Contenido({required this.evento, required this.hoy});

  final EventDetail evento;
  final DateTime hoy;

  @override
  ConsumerState<_Contenido> createState() => _ContenidoState();
}

class _ContenidoState extends ConsumerState<_Contenido> {
  EventDetail get evento => widget.evento;
  DateTime get hoy => widget.hoy;

  /// Una llave por sección para saltar a ella desde los accesos rápidos.
  final _llaves = {
    for (final s in [
      'Cotización',
      'Pagos',
      'Costos',
      'Módulos',
      'Invitados',
      'Programa',
      'Pendientes',
      'Avisos',
      'Historial',
    ])
      s: GlobalKey(),
  };

  void _irA(String seccion) {
    final c = _llaves[seccion]?.currentContext;
    if (c != null) {
      Scrollable.ensureVisible(
        c,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Widget _seccion(String nombre, Widget hijo) => Padding(
    key: _llaves[nombre],
    padding: const EdgeInsets.only(top: 16),
    child: hijo,
  );

  Future<void> _editar(BuildContext context) async {
    final datos = await showDialog<DatosEvento>(
      context: context,
      builder: (_) => DialogoEditarEvento(
        evento: evento,
        equipo: [
          for (final u
              in datoSiCargo(ref.read(equipoProvider)) ?? const <AppUser>[])
            if (u.active) u,
        ],
      ),
    );
    if (datos == null || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(actualizarEventoProvider)(
        evento.id,
        datos.lugar,
        datos.invitados,
        datos.notas,
        datos.coordinadorId,
        datos.clienteNombre,
        datos.clienteTelefono,
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar los cambios.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final esAdmin = ref.watch(yoProvider).value?.role == Role.adminPlaneador;
    final siguiente = dom.siguienteEtapa(
      dom.EstadoEvento.values.byName(evento.status.name),
    );
    final puedePerder = dom.puedeCambiarEvento(
      dom.EstadoEvento.values.byName(evento.status.name),
      dom.EstadoEvento.perdido,
    );
    final color = colorEstadoEvento(evento.status, tema.colorScheme);
    final contacto = [
      if (evento.clientPhone != null && evento.clientPhone!.isNotEmpty)
        evento.clientPhone!,
      ?evento.clientEmail,
    ].join(' · ');

    // Todo construido (no perezoso) para poder saltar a cualquier sección.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AvisoCambios(eventoId: evento.id),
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
                dom.textoDiasParaEvento(dom.diasParaEvento(evento.date, hoy)),
                style: tema.textTheme.labelLarge,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (siguiente != null)
                FilledButton(
                  onPressed: () async {
                    final hacia = EstadoEvento.values.byName(siguiente.name);
                    final seguro = await confirmarAccion(
                      context,
                      titulo: '¿Mover a ${etiquetaEstadoEvento(hacia)}?',
                      mensaje: hacia == EstadoEvento.confirmado
                          ? 'Se apartará el inventario de la cotización '
                                'aceptada para la fecha del evento.'
                          : 'El cambio queda en el historial del evento.',
                      confirmar: 'Mover',
                    );
                    if (seguro && context.mounted) {
                      await _cambiar(context, ref, hacia);
                    }
                  },
                  child: Text(
                    'Mover a ${etiquetaEstadoEvento(EstadoEvento.values.byName(siguiente.name))}',
                  ),
                ),
              if (puedePerder)
                OutlinedButton(
                  onPressed: () => _marcarPerdido(context, ref),
                  child: const Text('Marcar como Perdido'),
                ),
              if (evento.status == EstadoEvento.perdido)
                OutlinedButton(
                  onPressed: () =>
                      _cambiar(context, ref, EstadoEvento.prospecto),
                  child: const Text('Reabrir'),
                ),
              OutlinedButton.icon(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => DialogoLinkPortal(evento: evento),
                ),
                icon: const Icon(Icons.link),
                label: const Text('Link del portal'),
              ),
              if (esAdmin)
                OutlinedButton.icon(
                  onPressed: () => _editar(context),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Editar datos'),
                ),
              OutlinedButton.icon(
                onPressed: () => context.go('/checkin/${evento.id.uuid}'),
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Check-in'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: LayoutBuilder(
                builder: (context, medidas) {
                  // Dos columnas cuando caben (desde 300 px de ancho útil).
                  final mitad = medidas.maxWidth >= 300
                      ? (medidas.maxWidth - 16) / 2
                      : medidas.maxWidth;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      for (final (etiqueta, valor, ancho) in [
                        ('Fecha', dom.formatoFechaEvento(evento.date), mitad),
                        (
                          'Invitados',
                          evento.guests == null ? null : '${evento.guests}',
                          mitad,
                        ),
                        ('Lugar', evento.place, mitad),
                        ('Coordinador', evento.coordinatorName, mitad),
                        ('Cliente', contacto, medidas.maxWidth),
                        (
                          'Formulario de cotización',
                          evento.quoteFormName,
                          medidas.maxWidth,
                        ),
                        if (evento.notes != null && evento.notes!.isNotEmpty)
                          (
                            'Comentarios del cliente',
                            evento.notes,
                            medidas.maxWidth,
                          ),
                      ])
                        SizedBox(width: ancho, child: _Dato(etiqueta, valor)),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final s in _llaves.keys)
                  if (esAdmin || (s != 'Pagos' && s != 'Costos'))
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(s),
                        onPressed: () => _irA(s),
                      ),
                    ),
              ],
            ),
          ),
          _seccion('Cotización', SeccionCotizaciones(eventoId: evento.id)),
          if (esAdmin) ...[
            _seccion('Pagos', SeccionPagos(eventoId: evento.id)),
            _seccion('Costos', SeccionCostos(eventoId: evento.id)),
          ],
          _seccion('Módulos', SeccionModulos(eventoId: evento.id)),
          _seccion('Invitados', SeccionInvitados(eventoId: evento.id)),
          _seccion('Programa', SeccionPrograma(eventoId: evento.id)),
          _seccion('Pendientes', SeccionPendientes(eventoId: evento.id)),
          _seccion('Avisos', SeccionAvisos(eventoId: evento.id)),
          _seccion('Historial', SeccionHistorial(eventoId: evento.id)),
        ],
      ),
    );
  }
}

extension on _ContenidoState {
  Future<void> _cambiar(
    BuildContext context,
    WidgetRef ref,
    EstadoEvento hacia, [
    String? motivo,
  ]) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(cambiarEtapaProvider)(evento.id, hacia, motivo);
      mensajes.showSnackBar(
        SnackBar(content: Text('Evento en ${etiquetaEstadoEvento(hacia)}')),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos cambiar la etapa.')),
      );
    }
  }

  Future<void> _marcarPerdido(BuildContext context, WidgetRef ref) async {
    final motivo = await showDialog<String>(
      context: context,
      builder: (_) => const _DialogoMotivo(),
    );
    if (motivo == null || !context.mounted) return;
    await _cambiar(context, ref, EstadoEvento.perdido, motivo);
  }
}

class _DialogoMotivo extends StatefulWidget {
  const _DialogoMotivo();

  @override
  State<_DialogoMotivo> createState() => _DialogoMotivoState();
}

class _DialogoMotivoState extends State<_DialogoMotivo> {
  final _motivo = TextEditingController();

  @override
  void dispose() {
    _motivo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¿Por qué se perdió?'),
      content: TextField(
        controller: _motivo,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          labelText: 'Motivo',
          hintText: 'Ej. Eligió otra fecha o presupuesto',
          helperText: 'Lo verás en el historial; puedes reabrirlo después.',
        ),
        onChanged: (_) => setState(() {}),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
            foregroundColor: Theme.of(context).colorScheme.onError,
            side: BorderSide.none,
          ),
          onPressed: _motivo.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, _motivo.text.trim()),
          child: const Text('Marcar como Perdido'),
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
    final tema = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta,
          style: tema.textTheme.labelMedium?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          vacio ? 'Sin definir' : valor!,
          style: tema.textTheme.bodyLarge?.copyWith(
            color: vacio ? tema.colorScheme.onSurfaceVariant : null,
          ),
        ),
      ],
    );
  }
}
