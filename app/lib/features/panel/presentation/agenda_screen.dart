import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';
import 'calendario_eventos.dart' show mesesDelAnio;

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

String horaTexto(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

/// Agenda mensual de citas: visitas, degustaciones, pruebas y juntas.
class AgendaScreen extends ConsumerStatefulWidget {
  const AgendaScreen({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  ConsumerState<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends ConsumerState<AgendaScreen> {
  late DateTime _mes;

  @override
  void initState() {
    super.initState();
    final hoy = widget.hoy ?? DateTime.now();
    _mes = DateTime(hoy.year, hoy.month);
  }

  void _mover(int meses) =>
      setState(() => _mes = DateTime(_mes.year, _mes.month + meses));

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
    final datos = await showDialog<_DatosCita>(
      context: context,
      builder: (_) => _DialogoCita(mes: _mes),
    );
    if (datos == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionCitasProvider)
          .crear(
            datos.tipo,
            datos.titulo,
            datos.inicio,
            datos.minutos,
            datos.lugar,
          ),
      'No pudimos agendar la cita.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final citas = ref.watch(citasProvider(_mes));
    final gestion = ref.read(gestionCitasProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        actions: [
          IconButton(
            tooltip: 'Mes anterior',
            onPressed: () => _mover(-1),
            icon: const Icon(Icons.chevron_left),
          ),
          Center(child: Text('${mesesDelAnio[_mes.month - 1]} ${_mes.year}')),
          IconButton(
            tooltip: 'Mes siguiente',
            onPressed: () => _mover(1),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nueva,
        icon: const Icon(Icons.add),
        label: const Text('Nueva cita'),
      ),
      body: citas.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(citasProvider(_mes)),
            child: const Text('No pudimos cargar la agenda. Reintentar'),
          ),
        ),
        data: (lista) {
          if (lista.isEmpty) {
            return const Center(child: Text('No hay citas este mes.'));
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              for (final c in lista)
                Card(
                  child: ListTile(
                    leading: Text(
                      '${c.startsAt.toLocal().day}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    title: Text(
                      '${etiquetaTipoCita(c.type)} · ${c.title}',
                      style: c.status == EstadoCita.cancelada
                          ? const TextStyle(
                              decoration: TextDecoration.lineThrough,
                            )
                          : null,
                    ),
                    subtitle: Text(
                      '${horaTexto(c.startsAt.toLocal())} · '
                      '${c.durationMinutes} min'
                      '${c.place == null ? '' : ' · ${c.place}'} · '
                      '${etiquetaEstadoCita(c.status)}',
                    ),
                    trailing: PopupMenuButton<Object>(
                      tooltip: 'Acciones de la cita',
                      onSelected: (v) => _intentar(
                        () => v is EstadoCita
                            ? gestion.cambiarEstado(c.id!, v)
                            : gestion.eliminar(c.id!),
                        'No pudimos actualizar la cita.',
                      ),
                      itemBuilder: (_) => [
                        for (final e in EstadoCita.values)
                          if (e != c.status)
                            PopupMenuItem(
                              value: e,
                              child: Text('Marcar ${etiquetaEstadoCita(e)}'),
                            ),
                        const PopupMenuItem(
                          value: 'eliminar',
                          child: Text('Eliminar'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _DatosCita {
  _DatosCita(this.tipo, this.titulo, this.inicio, this.minutos, this.lugar);

  final TipoCita tipo;
  final String titulo;
  final DateTime inicio;
  final int minutos;
  final String? lugar;
}

class _DialogoCita extends StatefulWidget {
  const _DialogoCita({required this.mes});

  final DateTime mes;

  @override
  State<_DialogoCita> createState() => _DialogoCitaState();
}

class _DialogoCitaState extends State<_DialogoCita> {
  final _titulo = TextEditingController();
  final _lugar = TextEditingController();
  TipoCita _tipo = TipoCita.visita;
  DateTime? _fecha;
  TimeOfDay _hora = const TimeOfDay(hour: 12, minute: 0);
  int _minutos = 60;

  @override
  void dispose() {
    _titulo.dispose();
    _lugar.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha ?? widget.mes,
      firstDate: DateTime(widget.mes.year - 1),
      lastDate: DateTime(widget.mes.year + 5),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _elegirHora() async {
    final elegida = await showTimePicker(context: context, initialTime: _hora);
    if (elegida != null) setState(() => _hora = elegida);
  }

  @override
  Widget build(BuildContext context) {
    final valido = _titulo.text.trim().isNotEmpty && _fecha != null;
    return AlertDialog(
      title: const Text('Nueva cita'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<TipoCita>(
              initialValue: _tipo,
              decoration: const InputDecoration(labelText: 'Tipo'),
              items: [
                for (final t in TipoCita.values)
                  DropdownMenuItem(value: t, child: Text(etiquetaTipoCita(t))),
              ],
              onChanged: (v) => setState(() => _tipo = v ?? _tipo),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titulo,
              decoration: const InputDecoration(labelText: 'Motivo'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _lugar,
              decoration: const InputDecoration(labelText: 'Lugar (opcional)'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton.icon(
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
                OutlinedButton.icon(
                  onPressed: _elegirHora,
                  icon: const Icon(Icons.schedule),
                  label: Text(_hora.format(context)),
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
          ],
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
                  _DatosCita(
                    _tipo,
                    _titulo.text.trim(),
                    DateTime(
                      _fecha!.year,
                      _fecha!.month,
                      _fecha!.day,
                      _hora.hour,
                      _hora.minute,
                    ),
                    _minutos,
                    _lugar.text.trim().isEmpty ? null : _lugar.text.trim(),
                  ),
                )
              : null,
          child: const Text('Agendar'),
        ),
      ],
    );
  }
}
