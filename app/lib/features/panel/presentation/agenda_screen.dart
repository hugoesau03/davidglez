import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/panel_providers.dart';
import 'calendario_eventos.dart' show celdasDelMes, mesesDelAnio;
import 'etiquetas_evento.dart';

String etiquetaTipoCita(TipoCita t) => switch (t) {
  TipoCita.visita => 'Visita',
  TipoCita.degustacion => 'Degustación',
  TipoCita.prueba => 'Prueba',
  TipoCita.junta => 'Junta',
};

String etiquetaEstadoCita(EstadoCita e) => switch (e) {
  EstadoCita.pendiente => 'Pendiente',
  EstadoCita.confirmada => 'Confirmada',
  EstadoCita.realizada => 'Realizada',
  EstadoCita.cancelada => 'Cancelada',
};

String etiquetaConfirmacion(ConfirmacionCita c) => switch (c) {
  ConfirmacionCita.sinConfirmar => 'WhatsApp: sin confirmar',
  ConfirmacionCita.enviada => 'WhatsApp: enviada',
  ConfirmacionCita.recordatorioEnviado => 'WhatsApp: recordatorio enviado',
  ConfirmacionCita.confirmada => 'WhatsApp: confirmada',
  ConfirmacionCita.reagendar => 'WhatsApp: pidió reagendar',
};

String horaTexto(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

enum VistaAgenda { dia, semana, lista, calendario }

/// Rango [desde, hasta) de la vista en torno a [ancla] (hora local). La
/// semana empieza en lunes y la lista cubre el mes.
RangoAgenda rangoDeAgenda(VistaAgenda vista, DateTime ancla) {
  final dia = DateTime(ancla.year, ancla.month, ancla.day);
  return switch (vista) {
    VistaAgenda.dia => (
      desde: dia,
      hasta: DateTime(dia.year, dia.month, dia.day + 1),
    ),
    VistaAgenda.semana => () {
      final lunes = DateTime(dia.year, dia.month, dia.day - (dia.weekday - 1));
      return (
        desde: lunes,
        hasta: DateTime(lunes.year, lunes.month, lunes.day + 7),
      );
    }(),
    VistaAgenda.lista || VistaAgenda.calendario => (
      desde: DateTime(dia.year, dia.month),
      hasta: DateTime(dia.year, dia.month + 1),
    ),
  };
}

DateTime moverAncla(VistaAgenda vista, DateTime ancla, int pasos) =>
    switch (vista) {
      VistaAgenda.dia => DateTime(ancla.year, ancla.month, ancla.day + pasos),
      VistaAgenda.semana => DateTime(
        ancla.year,
        ancla.month,
        ancla.day + 7 * pasos,
      ),
      VistaAgenda.lista ||
      VistaAgenda.calendario => DateTime(ancla.year, ancla.month + pasos),
    };

String tituloDeRango(VistaAgenda vista, RangoAgenda r) => switch (vista) {
  VistaAgenda.dia =>
    '${r.desde.day} ${mesesDelAnio[r.desde.month - 1]} ${r.desde.year}',
  VistaAgenda.semana =>
    '${r.desde.day} ${mesesDelAnio[r.desde.month - 1]} – '
        '${r.hasta.subtract(const Duration(days: 1)).day} '
        '${mesesDelAnio[r.hasta.subtract(const Duration(days: 1)).month - 1]}',
  VistaAgenda.lista || VistaAgenda.calendario =>
    '${mesesDelAnio[r.desde.month - 1]} ${r.desde.year}',
};

/// Agenda de citas: visitas, degustaciones, pruebas y juntas, en vista de
/// día, semana o lista (P17).
class AgendaScreen extends ConsumerStatefulWidget {
  const AgendaScreen({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  ConsumerState<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends ConsumerState<AgendaScreen> {
  late DateTime _ancla = widget.hoy ?? DateTime.now();
  VistaAgenda _vista = VistaAgenda.lista;

  Future<void> _intentar(Future<void> Function() accion, String falla) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
  }

  Future<void> _nueva() async {
    final admin = ref.read(yoProvider).value?.role == Role.adminPlaneador;
    final datos = await showDialog<DatosCita>(
      context: context,
      builder: (_) => DialogoCita(
        base: _ancla,
        eventos: ref.read(eventosProvider).value ?? const [],
        equipo: admin ? (ref.read(equipoProvider).value ?? const []) : const [],
      ),
    );
    if (datos == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionCitasProvider)
          .crear(
            datos.tipo!,
            datos.titulo,
            datos.inicio,
            datos.minutos,
            datos.lugar,
            eventoId: datos.eventoId,
            responsableId: datos.responsableId,
          ),
      'No pudimos agendar la cita.',
    );
  }

  Future<void> _mover(Appointment c) async {
    final datos = await showDialog<DatosCita>(
      context: context,
      builder: (_) => DialogoCita(base: c.startsAt.toLocal(), existente: c),
    );
    if (datos == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionCitasProvider)
          .reagendar(c.id!, datos.inicio, datos.minutos, datos.lugar),
      'No pudimos mover la cita.',
    );
  }

  Widget _tarjeta(CitaInfo info) {
    final c = info.appointment;
    final gestion = ref.read(gestionCitasProvider);
    final cancelada = c.status == EstadoCita.cancelada;
    final quien = [
      if (info.clientName != null) info.clientName!,
      if (info.responsibleName != null) 'con ${info.responsibleName}',
    ].join(' · ');
    return Card(
      child: ListTile(
        leading: Text(
          '${c.startsAt.toLocal().day}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        title: Text(
          '${etiquetaTipoCita(c.type)} · ${c.title}',
          style: cancelada
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        isThreeLine: true,
        subtitle: Text(
          '${horaTexto(c.startsAt.toLocal())} · ${c.durationMinutes} min'
          '${c.place == null ? '' : ' · ${c.place}'} · '
          '${etiquetaEstadoCita(c.status)}\n'
          '${quien.isEmpty ? '' : '$quien\n'}'
          '${etiquetaConfirmacion(c.confirmation)}',
        ),
        trailing: PopupMenuButton<Object>(
          tooltip: 'Acciones de la cita',
          onSelected: (v) async {
            if (v == 'eliminar') {
              if (!await confirmarAccion(
                    context,
                    titulo: '¿Eliminar esta cita?',
                    mensaje:
                        'Se quitará de la agenda. Si ya avisaste al cliente, avísale que se canceló.',
                    confirmar: 'Eliminar',
                    destructiva: true,
                  ) ||
                  !context.mounted) {
                return;
              }
            }
            await _intentar(() async {
              if (v is EstadoCita) {
                await gestion.cambiarEstado(c.id!, v);
              } else if (v == 'mover') {
                await _mover(c);
              } else if (v == 'reenviar') {
                await gestion.reenviarConfirmacion(c.id!);
              } else {
                await gestion.eliminar(c.id!);
              }
            }, 'No pudimos actualizar la cita.');
          },
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'mover', child: Text('Mover')),
            if (info.clientName != null)
              const PopupMenuItem(
                value: 'reenviar',
                child: Text('Reenviar confirmación'),
              ),
            for (final e in EstadoCita.values)
              if (e != c.status)
                PopupMenuItem(
                  value: e,
                  child: Text(
                    e == EstadoCita.cancelada
                        ? 'Cancelar cita'
                        : 'Marcar ${etiquetaEstadoCita(e)}',
                  ),
                ),
            const PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rango = rangoDeAgenda(_vista, _ancla);
    final citas = ref.watch(citasProvider(rango));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        actions: [
          IconButton(
            tooltip: 'Anterior',
            onPressed: () =>
                setState(() => _ancla = moverAncla(_vista, _ancla, -1)),
            icon: const Icon(Icons.chevron_left),
          ),
          Center(child: Text(tituloDeRango(_vista, rango))),
          IconButton(
            tooltip: 'Siguiente',
            onPressed: () =>
                setState(() => _ancla = moverAncla(_vista, _ancla, 1)),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nueva,
        icon: const Icon(Icons.add),
        label: const Text('Nueva cita'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: SegmentedButton<VistaAgenda>(
              showSelectedIcon: false,
              expandedInsets: EdgeInsets.zero,
              segments: const [
                ButtonSegment(value: VistaAgenda.dia, label: Text('Día')),
                ButtonSegment(value: VistaAgenda.semana, label: Text('Semana')),
                ButtonSegment(value: VistaAgenda.lista, label: Text('Lista')),
                ButtonSegment(
                  value: VistaAgenda.calendario,
                  label: FittedBox(child: Text('Calendario')),
                ),
              ],
              selected: {_vista},
              onSelectionChanged: (v) => setState(() => _vista = v.first),
            ),
          ),
          Expanded(
            child: citas.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(
                child: EstadoError(
                  mensaje: 'No pudimos cargar la agenda.',
                  alReintentar: () => ref.invalidate(citasProvider(rango)),
                ),
              ),
              data: (lista) => _vista == VistaAgenda.calendario
                  ? _CalendarioCitas(
                      mes: rango.desde,
                      citas: lista,
                      tarjeta: _tarjeta,
                      diaInicial: _ancla,
                      alElegirDia: (d) => setState(() => _ancla = d),
                    )
                  : lista.isEmpty
                  ? ListView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                      children: [
                        EstadoVacio(
                          icono: Icons.event_available_outlined,
                          titulo: _vista == VistaAgenda.lista
                              ? 'No hay citas este mes.'
                              : 'No hay citas en este periodo.',
                          mensaje:
                              'Agenda visitas, degustaciones o juntas con '
                              '"Nueva cita".',
                        ),
                      ],
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                      children: [for (final c in lista) _tarjeta(c)],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class DatosCita {
  DatosCita({
    required this.tipo,
    required this.titulo,
    required this.inicio,
    required this.minutos,
    required this.lugar,
    this.eventoId,
    this.responsableId,
  });

  final TipoCita? tipo;
  final String titulo;
  final DateTime inicio;
  final int minutos;
  final String? lugar;
  final UuidValue? eventoId;
  final UuidValue? responsableId;
}

/// Alta de una cita o, con [existente], para moverla (solo fecha, hora,
/// duración y lugar).
class DialogoCita extends StatefulWidget {
  const DialogoCita({
    super.key,
    required this.base,
    this.existente,
    this.eventos = const [],
    this.equipo = const [],
  });

  final DateTime base;
  final Appointment? existente;
  final List<EventSummary> eventos;
  final List<AppUser> equipo;

  @override
  State<DialogoCita> createState() => _DialogoCitaState();
}

class _DialogoCitaState extends State<DialogoCita> {
  late final _titulo = TextEditingController(text: widget.existente?.title);
  late final _lugar = TextEditingController(text: widget.existente?.place);
  late TipoCita _tipo = widget.existente?.type ?? TipoCita.visita;
  // Ya abre en el día que se está viendo: un paso menos.
  late DateTime? _fecha = widget.existente?.startsAt.toLocal() ?? widget.base;
  late TimeOfDay _hora = widget.existente == null
      ? const TimeOfDay(hour: 12, minute: 0)
      : TimeOfDay.fromDateTime(widget.existente!.startsAt.toLocal());
  late int _minutos = widget.existente?.durationMinutes ?? 60;
  UuidValue? _evento;
  UuidValue? _responsable;

  @override
  void dispose() {
    _titulo.dispose();
    _lugar.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha ?? widget.base,
      firstDate: DateTime(widget.base.year - 1),
      lastDate: DateTime(widget.base.year + 5),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _elegirHora() async {
    final elegida = await showTimePicker(context: context, initialTime: _hora);
    if (elegida != null) setState(() => _hora = elegida);
  }

  @override
  Widget build(BuildContext context) {
    final mover = widget.existente != null;
    final valido = _titulo.text.trim().isNotEmpty && _fecha != null;
    return AlertDialog(
      title: Text(mover ? 'Mover cita' : 'Nueva cita'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!mover) ...[
                DropdownButtonFormField<TipoCita>(
                  initialValue: _tipo,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: [
                    for (final t in TipoCita.values)
                      DropdownMenuItem(
                        value: t,
                        child: Text(etiquetaTipoCita(t)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _tipo = v ?? _tipo),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _titulo,
                  decoration: const InputDecoration(labelText: 'Motivo'),
                  onChanged: (_) => setState(() {}),
                ),
                if (widget.eventos.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<UuidValue?>(
                    initialValue: _evento,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Cliente / evento (opcional)',
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('Ninguno'),
                      ),
                      for (final e in widget.eventos)
                        DropdownMenuItem(
                          value: e.id,
                          child: Text(
                            '${e.clientName} · ${etiquetaTipoEvento(e.type)}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (v) => setState(() => _evento = v),
                  ),
                ],
                if (widget.equipo.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<UuidValue?>(
                    initialValue: _responsable,
                    decoration: const InputDecoration(labelText: 'Responsable'),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Yo')),
                      for (final u in widget.equipo)
                        DropdownMenuItem(value: u.id, child: Text(u.name)),
                    ],
                    onChanged: (v) => setState(() => _responsable = v),
                  ),
                ],
              ] else
                TextField(
                  controller: _titulo,
                  enabled: false,
                  decoration: const InputDecoration(labelText: 'Motivo'),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: _lugar,
                decoration: const InputDecoration(
                  labelText: 'Lugar (opcional)',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _elegirFecha,
                      icon: const Icon(Icons.calendar_today),
                      label: Text(
                        _fecha == null
                            ? 'Fecha'
                            : dom.formatoFechaEvento(
                                dom.fechaParaServidor(_fecha!),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _elegirHora,
                      icon: const Icon(Icons.schedule),
                      label: Text(_hora.format(context)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _minutos,
                decoration: const InputDecoration(labelText: 'Duración'),
                items: const [
                  DropdownMenuItem(value: 30, child: Text('30 min')),
                  DropdownMenuItem(value: 60, child: Text('1 hora')),
                  DropdownMenuItem(value: 90, child: Text('1 h 30 min')),
                  DropdownMenuItem(value: 120, child: Text('2 horas')),
                  DropdownMenuItem(value: 180, child: Text('3 horas')),
                ],
                onChanged: (v) => setState(() => _minutos = v ?? _minutos),
              ),
              // Dice qué falta en vez de solo apagar el botón.
              if (!valido) ...[
                const SizedBox(height: 12),
                Text(
                  _titulo.text.trim().isEmpty
                      ? 'Escribe el motivo para poder agendar.'
                      : 'Elige la fecha para poder agendar.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(
                  context,
                  DatosCita(
                    tipo: _tipo,
                    titulo: _titulo.text.trim(),
                    inicio: DateTime(
                      _fecha!.year,
                      _fecha!.month,
                      _fecha!.day,
                      _hora.hour,
                      _hora.minute,
                    ),
                    minutos: _minutos,
                    lugar: _lugar.text.trim().isEmpty
                        ? null
                        : _lugar.text.trim(),
                    eventoId: _evento,
                    responsableId: _responsable,
                  ),
                )
              : null,
          child: Text(mover ? 'Mover' : 'Agendar'),
        ),
      ],
    );
  }
}

/// Citas del mes agrupadas por día del mes (hora local); sin canceladas.
Map<int, List<CitaInfo>> citasPorDia(List<CitaInfo> citas, DateTime mes) {
  final porDia = <int, List<CitaInfo>>{};
  for (final c in citas) {
    if (c.appointment.status == EstadoCita.cancelada) continue;
    final f = c.appointment.startsAt.toLocal();
    if (f.year == mes.year && f.month == mes.month) {
      porDia.putIfAbsent(f.day, () => []).add(c);
    }
  }
  return porDia;
}

/// Vista de calendario mensual: cada día con sus citas; al tocar un día se
/// listan abajo con sus acciones.
class _CalendarioCitas extends StatelessWidget {
  const _CalendarioCitas({
    required this.mes,
    required this.citas,
    required this.tarjeta,
    required this.diaInicial,
    required this.alElegirDia,
  });

  final DateTime mes;
  final List<CitaInfo> citas;
  final Widget Function(CitaInfo) tarjeta;
  final DateTime diaInicial;
  final ValueChanged<DateTime> alElegirDia;

  @override
  Widget build(BuildContext context) {
    final porDia = citasPorDia(citas, mes);
    final celdas = celdasDelMes(mes.year, mes.month);
    while (celdas.length % 7 != 0) {
      celdas.add(null);
    }
    final tema = Theme.of(context);
    final seleccionado =
        diaInicial.year == mes.year && diaInicial.month == mes.month
        ? diaInicial.day
        : null;
    final delDia = seleccionado == null
        ? const <CitaInfo>[]
        : (porDia[seleccionado] ?? const <CitaInfo>[]);
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 96),
      children: [
        Row(
          children: [
            for (final d in const ['L', 'M', 'M', 'J', 'V', 'S', 'D'])
              Expanded(child: Center(child: Text(d))),
          ],
        ),
        for (var f = 0; f < celdas.length ~/ 7; f++)
          Row(
            children: [
              for (var c = 0; c < 7; c++)
                Expanded(
                  child: _CeldaDia(
                    dia: celdas[f * 7 + c]?.day,
                    citas: porDia[celdas[f * 7 + c]?.day] ?? const [],
                    seleccionada: celdas[f * 7 + c]?.day == seleccionado,
                    alTocar: celdas[f * 7 + c] == null
                        ? null
                        : () => alElegirDia(
                            DateTime(
                              mes.year,
                              mes.month,
                              celdas[f * 7 + c]!.day,
                            ),
                          ),
                  ),
                ),
            ],
          ),
        const SizedBox(height: 12),
        if (seleccionado != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '$seleccionado de ${mesesDelAnio[mes.month - 1].toLowerCase()}',
              style: tema.textTheme.titleSmall,
            ),
          ),
        if (seleccionado != null && delDia.isEmpty)
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text('No hay citas este día.'),
          ),
        for (final c in delDia) tarjeta(c),
      ],
    );
  }
}

class _CeldaDia extends StatelessWidget {
  const _CeldaDia({
    required this.dia,
    required this.citas,
    required this.seleccionada,
    required this.alTocar,
  });

  final int? dia;
  final List<CitaInfo> citas;
  final bool seleccionada;
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    if (dia == null) return const SizedBox(height: 64);
    final tema = Theme.of(context);
    final etiqueta = citas.isEmpty
        ? '$dia'
        : '$dia, ${citas.length == 1 ? '1 cita' : '${citas.length} citas'}';
    return Semantics(
      label: etiqueta,
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: alTocar,
        child: Container(
          height: 64,
          margin: const EdgeInsets.all(1),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: seleccionada ? tema.colorScheme.primaryContainer : null,
            border: Border.all(color: tema.colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$dia', style: tema.textTheme.labelSmall),
              if (citas.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: tema.colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${citas.length}',
                    style: tema.textTheme.labelSmall?.copyWith(
                      color: tema.colorScheme.onPrimary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
