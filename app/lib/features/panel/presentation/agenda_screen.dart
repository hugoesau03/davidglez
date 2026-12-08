import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';
import 'agenda_cierre.dart';
import 'calendario_eventos.dart'
    show celdasDelMes, citasDelMes, eventosDelMes, mesesDelAnio;
import 'etiquetas_evento.dart';

String etiquetaTipoCita(TipoCita t) => switch (t) {
  TipoCita.visita => 'Visita',
  TipoCita.degustacion => 'Degustación',
  TipoCita.prueba => 'Prueba',
  TipoCita.junta => 'Junta',
};

IconData iconoTipoCita(TipoCita t) => switch (t) {
  TipoCita.visita => Icons.storefront_outlined,
  TipoCita.degustacion => Icons.restaurant_outlined,
  TipoCita.prueba => Icons.checkroom_outlined,
  TipoCita.junta => Icons.groups_outlined,
};

/// Un color por tipo de cita. No es marca: solo distingue los tipos, y
/// siempre va junto a su ícono y su nombre.
Color colorTipoCita(TipoCita t) => switch (t) {
  TipoCita.visita => const Color(0xFF3B82F6),
  TipoCita.degustacion => const Color(0xFFE07B39),
  TipoCita.prueba => const Color(0xFF8B5CF6),
  TipoCita.junta => const Color(0xFF14A098),
};

const _verde = Color(0xFF2E9E5B);
const _ambar = Color(0xFFC98A0B);

String etiquetaEstadoCita(EstadoCita e) => switch (e) {
  EstadoCita.pendiente => 'Pendiente',
  EstadoCita.confirmada => 'Confirmada',
  EstadoCita.realizada => 'Realizada',
  EstadoCita.cancelada => 'Cancelada',
};

String etiquetaConfirmacion(ConfirmacionCita c) => switch (c) {
  ConfirmacionCita.sinConfirmar => 'WhatsApp sin enviar',
  ConfirmacionCita.enviada => 'WhatsApp enviado',
  ConfirmacionCita.recordatorioEnviado => 'Recordatorio enviado',
  ConfirmacionCita.confirmada => 'Cliente confirmó',
  ConfirmacionCita.reagendar => 'Pidió reagendar',
};

String horaTexto(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

/// "5 pm" o "5:30 pm", para las celdas del calendario.
String _horaCorta(DateTime t) =>
    dom.formatoHora(t.hour, t.minute).replaceFirst(':00', '');

const _diasSemana = [
  'lunes',
  'martes',
  'miércoles',
  'jueves',
  'viernes',
  'sábado',
  'domingo',
];

/// "Hoy · viernes 6 de noviembre", "Mañana · …" o "sábado 14 de noviembre".
String tituloDia(DateTime dia, DateTime hoy) {
  final base =
      '${_diasSemana[dia.weekday - 1]} ${dia.day} de '
      '${mesesDelAnio[dia.month - 1].toLowerCase()}';
  return switch (dom.diasParaEvento(
    DateTime.utc(dia.year, dia.month, dia.day),
    hoy,
  )) {
    0 => 'Hoy · $base',
    1 => 'Mañana · $base',
    _ => base,
  };
}

bool _viva(Appointment c) =>
    c.status == EstadoCita.pendiente || c.status == EstadoCita.confirmada;

/// El cliente aún no confirma por WhatsApp ni el equipo la marcó confirmada.
bool esperaConfirmacion(CitaInfo c) =>
    c.clientName != null &&
    c.appointment.status == EstadoCita.pendiente &&
    c.appointment.confirmation != ConfirmacionCita.confirmada &&
    c.appointment.confirmation != ConfirmacionCita.reagendar;

bool pidioReagendar(CitaInfo c) =>
    _viva(c.appointment) &&
    c.appointment.confirmation == ConfirmacionCita.reagendar;

enum FiltroAgenda { todas, sinConfirmar, reagendar }

bool _cumpleFiltro(CitaInfo cita, FiltroAgenda filtro) => switch (filtro) {
  FiltroAgenda.todas => true,
  FiltroAgenda.sinConfirmar => esperaConfirmacion(cita),
  FiltroAgenda.reagendar => pidioReagendar(cita),
};

enum _ContenidoAgenda {
  todo('Todo'),
  citas('Citas'),
  eventos('Eventos'),
  bloqueos('Fechas bloqueadas');

  const _ContenidoAgenda(this.etiqueta);
  final String etiqueta;
}

/// Un día de la lista con sus eventos y citas (ordenadas por hora).
class DiaAgenda {
  DiaAgenda(this.fecha, this.eventos, this.citas);

  final DateTime fecha;
  final List<EventSummary> eventos;
  final List<CitaInfo> citas;
}

/// Días a listar. Con [dia], solo ese día (aunque esté vacío, e incluye las
/// canceladas). Sin él, los del [mes] que tienen algo: desde [hoy] si es el
/// mes en curso y sin canceladas; el [filtro] deja solo esas citas.
List<DiaAgenda> diasDeLaLista({
  required List<CitaInfo> citas,
  required List<EventSummary> eventos,
  required DateTime mes,
  required DateTime hoy,
  DateTime? dia,
  FiltroAgenda filtro = FiltroAgenda.todas,
  Iterable<DateTime> bloqueos = const [],
}) {
  final hoyDia = DateTime(hoy.year, hoy.month, hoy.day);
  final desde = mes.year == hoy.year && mes.month == hoy.month
      ? hoyDia
      : DateTime(mes.year, mes.month);
  bool entra(DateTime f) => dia != null
      ? dom.esMismaFecha(f, dia)
      : f.year == mes.year && f.month == mes.month && !f.isBefore(desde);

  final porDia = <DateTime, DiaAgenda>{};
  DiaAgenda de(DateTime f) => porDia.putIfAbsent(
    DateTime(f.year, f.month, f.day),
    () => DiaAgenda(DateTime(f.year, f.month, f.day), [], []),
  );

  if (dia != null) de(dia);
  for (final fecha in bloqueos) {
    final f = fecha.toUtc();
    final local = DateTime(f.year, f.month, f.day);
    if (entra(local)) de(local);
  }
  if (dia != null || filtro == FiltroAgenda.todas) {
    for (final e in eventos) {
      final f = e.date.toUtc();
      final local = DateTime(f.year, f.month, f.day);
      if (e.status != EstadoEvento.perdido && entra(local)) {
        de(local).eventos.add(e);
      }
    }
  }
  for (final c in citas) {
    final f = c.appointment.startsAt.toLocal();
    if (!entra(f)) continue;
    if (dia == null) {
      if (c.appointment.status == EstadoCita.cancelada) continue;
      if (!_cumpleFiltro(c, filtro)) continue;
    }
    de(f).citas.add(c);
  }
  for (final d in porDia.values) {
    d.citas.sort(
      (a, b) => a.appointment.startsAt.compareTo(b.appointment.startsAt),
    );
  }
  return porDia.values.toList()..sort((a, b) => a.fecha.compareTo(b.fecha));
}

/// Agenda de citas (P17): calendario del mes siempre a la vista, con citas y
/// eventos, y al lado (o abajo en celular) las próximas o las del día elegido.
class AgendaScreen extends ConsumerStatefulWidget {
  const AgendaScreen({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  ConsumerState<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends ConsumerState<AgendaScreen> {
  late final DateTime _hoy = widget.hoy ?? DateTime.now();
  late DateTime _mes = DateTime(_hoy.year, _hoy.month);
  DateTime? _dia;
  FiltroAgenda _filtro = FiltroAgenda.todas;
  _ContenidoAgenda _contenido = _ContenidoAgenda.todo;
  String? _tipoEvento;

  bool get _verCitas =>
      _contenido == _ContenidoAgenda.todo ||
      _contenido == _ContenidoAgenda.citas;
  bool get _verEventos =>
      _contenido == _ContenidoAgenda.todo ||
      _contenido == _ContenidoAgenda.eventos;
  bool get _verBloqueos =>
      _contenido == _ContenidoAgenda.todo ||
      _contenido == _ContenidoAgenda.bloqueos;
  bool get _filtrada =>
      _contenido != _ContenidoAgenda.todo ||
      _filtro != FiltroAgenda.todas ||
      _tipoEvento != null;

  void _irAMes(int pasos) => setState(() {
    _mes = DateTime(_mes.year, _mes.month + pasos);
    _dia = null;
  });

  void _irAHoy() => setState(() {
    _mes = DateTime(_hoy.year, _hoy.month);
    _dia = DateTime(_hoy.year, _hoy.month, _hoy.day);
  });

  // Tocar otra vez el día elegido regresa a las próximas.
  void _elegirDia(DateTime d) => setState(
    () => _dia = _dia != null && dom.esMismaFecha(_dia!, d) ? null : d,
  );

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

  Future<void> _nueva([DateTime? fecha]) async {
    final admin = ref.read(yoProvider).value?.role == Role.adminPlaneador;
    final enCurso = _mes.year == _hoy.year && _mes.month == _hoy.month;
    final datos = await showDialog<DatosCita>(
      context: context,
      builder: (_) => DialogoCita(
        base: fecha ?? _dia ?? (enCurso ? _hoy : _mes),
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

  Future<void> _mover(CitaInfo info) async {
    final c = info.appointment;
    final datos = await showDialog<DatosCita>(
      context: context,
      builder: (_) => DialogoCita(
        base: c.startsAt.toLocal(),
        existente: c,
        eventos: ref.read(eventosProvider).value ?? const [],
      ),
    );
    if (datos == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionCitasProvider)
          .reagendar(c.id!, datos.inicio, datos.minutos, datos.lugar),
      'No pudimos mover la cita.',
    );
  }

  Future<void> _cerrarDia(DateTime dia) async {
    final nota = await showDialog<String>(
      context: context,
      builder: (_) => DialogoCerrarDia(titulo: tituloDia(dia, _hoy)),
    );
    if (nota == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionDiasCerradosProvider)
          .cerrar(dia, nota.isEmpty ? null : nota),
      'No pudimos cerrar el día.',
    );
  }

  Future<void> _abrirDia(DateTime dia) => _intentar(
    () => ref.read(gestionDiasCerradosProvider).abrir(dia),
    'No pudimos abrir el día.',
  );

  Future<void> _accion(CitaInfo info, Object v) async {
    final c = info.appointment;
    final gestion = ref.read(gestionCitasProvider);
    if (v == 'mover') return _mover(info);
    if (v == 'eliminar' &&
        !await confirmarAccion(
          context,
          titulo: '¿Eliminar esta cita?',
          mensaje:
              'Se quitará de la agenda. Si ya avisaste al cliente, avísale que se canceló.',
          confirmar: 'Eliminar',
          destructiva: true,
        )) {
      return;
    }
    if (!mounted) return;
    await _intentar(() async {
      if (v is EstadoCita) {
        await gestion.cambiarEstado(c.id!, v);
      } else if (v == 'reenviar') {
        await gestion.reenviarConfirmacion(c.id!);
      } else {
        await gestion.eliminar(c.id!);
      }
    }, 'No pudimos actualizar la cita.');
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(tiposEventoProvider);
    final rango = (desde: _mes, hasta: DateTime(_mes.year, _mes.month + 1));
    final citas = ref.watch(citasProvider(rango));
    final eventos = ref.watch(eventosProvider).value ?? const <EventSummary>[];
    final delMes = citas.value ?? const <CitaInfo>[];
    final tipos = {
      ...tiposDeEvento,
      for (final e in eventos) e.type,
      for (final c in delMes)
        ?c.eventType,
      ?_tipoEvento,
    };
    final citasDelTipo = _tipoEvento == null
        ? delMes
        : delMes.where((c) => c.eventType == _tipoEvento).toList();
    final cerrados = {
      for (final c
          in ref.watch(diasCerradosProvider(_mes)).value ?? const <ClosedDay>[])
        c.date.toUtc().day: c,
    };
    final citasVisibles = _verCitas
        ? citasDelTipo.where((c) => _cumpleFiltro(c, _filtro)).toList()
        : const <CitaInfo>[];
    final eventosVisibles = _verEventos && _filtro == FiltroAgenda.todas
        ? eventos
              .where((e) => _tipoEvento == null || e.type == _tipoEvento)
              .toList()
        : const <EventSummary>[];
    final bloqueosVisibles =
        _verBloqueos &&
        _filtro == FiltroAgenda.todas &&
        (_tipoEvento == null || _contenido == _ContenidoAgenda.bloqueos);

    final calendario = _Calendario(
      mes: _mes,
      hoy: _hoy,
      seleccionado: _dia,
      citas: citasDelMes(citasVisibles, _mes.year, _mes.month),
      eventos: eventosDelMes(
        eventosVisibles.where((e) => e.status != EstadoEvento.perdido).toList(),
        _mes.year,
        _mes.month,
      ),
      cerrados: bloqueosVisibles ? cerrados.keys.toSet() : const {},
      alTocar: _elegirDia,
    );
    final barra = _BarraMes(
      titulo: '${mesesDelAnio[_mes.month - 1]} ${_mes.year}',
      alAnterior: () => _irAMes(-1),
      alSiguiente: () => _irAMes(1),
      alHoy: _irAHoy,
    );
    final lista = citas.when(
      loading: () => [
        for (var i = 0; i < 3; i++)
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: TarjetaEsqueleto(alto: 120),
          ),
      ],
      error: (_, _) => [
        EstadoError(
          mensaje: 'No pudimos cargar la agenda.',
          alReintentar: () => ref.invalidate(citasProvider(rango)),
        ),
      ],
      data: (_) => _contenidoLista(
        citasVisibles,
        eventosVisibles,
        cerrados,
        citasDelTipo,
        bloqueosVisibles,
      ),
    );
    final filtros = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final contenido in _ContenidoAgenda.values)
            ChoiceChip(
              label: Text(contenido.etiqueta),
              selected: _contenido == contenido,
              onSelected: (_) => setState(() {
                _contenido = contenido;
                _filtro = FiltroAgenda.todas;
              }),
            ),
          if (_contenido != _ContenidoAgenda.bloqueos)
            PopupMenuButton<String>(
              tooltip: 'Filtrar por tipo de evento',
              initialValue: _tipoEvento ?? '',
              onSelected: (tipo) => setState(() {
                _tipoEvento = tipo.isEmpty ? null : tipo;
              }),
              itemBuilder: (_) => [
                const PopupMenuItem(value: '', child: Text('Todos los tipos')),
                for (final tipo in tipos)
                  PopupMenuItem(
                    value: tipo,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.circle,
                          size: 12,
                          color: colorTipoEvento(tipo),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            etiquetaTipoEvento(tipo),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              child: Chip(
                label: Text(
                  _tipoEvento == null
                      ? 'Tipo de evento'
                      : etiquetaTipoEvento(_tipoEvento!),
                ),
                avatar: const Icon(Icons.filter_alt_outlined, size: 18),
              ),
            ),
        ],
      ),
    );

    return Scaffold(
      appBar: BarraPanel(
        title: const Text('Agenda'),
        actions: const [AccionesPanel()],
      ),
      floatingActionButton: ref.watch(yoProvider).value.puedeAgendarCitas
          ? FloatingActionButton.extended(
              onPressed: _nueva,
              icon: const Icon(Icons.add),
              label: const Text('Nueva cita'),
            )
          : null,
      body: LayoutBuilder(
        builder: (context, medidas) {
          if (medidas.maxWidth >= 900) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        barra,
                        filtros,
                        Expanded(
                          child: LayoutBuilder(
                            builder: (context, c) => SingleChildScrollView(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: calendario.conFilas(
                                detallado: true,
                                alto: c.maxHeight - 40,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  SizedBox(
                    width: 400,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 96),
                      children: lista,
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
            children: [
              barra,
              filtros,
              calendario.conFilas(detallado: medidas.maxWidth >= 600),
              const SizedBox(height: 20),
              ...lista,
            ],
          );
        },
      ),
    );
  }

  List<Widget> _contenidoLista(
    List<CitaInfo> citas,
    List<EventSummary> eventos,
    Map<int, ClosedDay> cerrados,
    List<CitaInfo> citasDelPeriodo,
    bool bloqueosVisibles,
  ) {
    final tema = Theme.of(context);
    final admin = ref.watch(yoProvider).value?.role == Role.adminPlaneador;
    final cierre = _dia == null ? null : cerrados[_dia!.day];
    final enCurso = _mes.year == _hoy.year && _mes.month == _hoy.month;
    final proximas = diasDeLaLista(
      citas: citasDelPeriodo,
      eventos: const [],
      mes: _mes,
      hoy: _hoy,
      dia: _dia,
    );
    final todasProximas = [for (final d in proximas) ...d.citas];
    final sinConfirmar = todasProximas.where(esperaConfirmacion).length;
    final reagendar = todasProximas.where(pidioReagendar).length;
    final dias = diasDeLaLista(
      citas: citas,
      eventos: eventos,
      mes: _mes,
      hoy: _hoy,
      dia: _dia,
      bloqueos: bloqueosVisibles
          ? cerrados.values.map((c) => c.date)
          : const [],
    );

    Widget tarjetas(DiaAgenda d) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_dia == null && bloqueosVisibles && cerrados[d.fecha.day] != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AvisoCierreDia(
              cierre: cerrados[d.fecha.day],
              puedeCambiar: false,
              alCerrar: () => _cerrarDia(d.fecha),
              alAbrir: () => _abrirDia(d.fecha),
            ),
          ),
        // Separadas entre sí para que no se vean encimadas.
        for (final c in d.citas)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TarjetaCita(info: c, alAccion: (v) => _accion(c, v)),
          ),
        for (final e in d.eventos)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TarjetaEvento(evento: e),
          ),
      ],
    );

    return [
      Row(
        children: [
          Expanded(
            child: Text(
              _dia != null
                  ? tituloDia(_dia!, _hoy)
                  : enCurso
                  ? 'Próximas'
                  : 'Todo ${mesesDelAnio[_mes.month - 1].toLowerCase()}',
              style: tema.textTheme.titleLarge,
            ),
          ),
          if (_dia != null)
            TextButton(
              onPressed: () => setState(() => _dia = null),
              child: const Text('Ver próximas'),
            ),
        ],
      ),
      const SizedBox(height: 8),
      if (_verCitas &&
          (_filtro != FiltroAgenda.todas ||
              sinConfirmar > 0 ||
              reagendar > 0)) ...[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (sinConfirmar > 0 || _filtro == FiltroAgenda.sinConfirmar)
              FilterChip(
                avatar: const Icon(Icons.schedule_send_outlined, size: 18),
                label: Text('Sin confirmar ($sinConfirmar)'),
                selected: _filtro == FiltroAgenda.sinConfirmar,
                onSelected: (s) => setState(
                  () => _filtro = s
                      ? FiltroAgenda.sinConfirmar
                      : FiltroAgenda.todas,
                ),
              ),
            if (reagendar > 0 || _filtro == FiltroAgenda.reagendar)
              FilterChip(
                avatar: const Icon(Icons.event_repeat_outlined, size: 18),
                label: Text('Pidieron reagendar ($reagendar)'),
                selected: _filtro == FiltroAgenda.reagendar,
                onSelected: (s) => setState(
                  () =>
                      _filtro = s ? FiltroAgenda.reagendar : FiltroAgenda.todas,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
      ],
      if (_dia != null) ...[
        if (bloqueosVisibles) ...[
          AvisoCierreDia(
            cierre: cierre,
            puedeCambiar: admin,
            alCerrar: () => _cerrarDia(_dia!),
            alAbrir: () => _abrirDia(_dia!),
          ),
          const SizedBox(height: 12),
        ],
        if (dias.single.citas.isEmpty &&
            dias.single.eventos.isEmpty &&
            !(bloqueosVisibles && cierre != null))
          EstadoVacio(
            icono: Icons.event_available_outlined,
            titulo: _filtrada ? 'Sin resultados' : 'Día libre',
            mensaje: _filtrada
                ? 'Prueba con otro filtro.'
                : 'No hay citas ni eventos este día.',
            accion: FilledButton.icon(
              onPressed: () => _nueva(_dia),
              icon: const Icon(Icons.add),
              label: const Text('Agendar cita este día'),
            ),
          )
        else
          tarjetas(dias.single),
      ] else if (dias.isEmpty)
        EstadoVacio(
          icono: Icons.event_available_outlined,
          titulo: _filtrada
              ? 'Sin resultados'
              : enCurso
              ? 'No hay citas próximas este mes.'
              : 'No hay citas este mes.',
          mensaje: _filtrada
              ? 'Prueba con otro filtro o cambia de mes.'
              : 'Elige un día en el calendario o agenda una con "Nueva cita".',
        )
      else
        for (final d in dias) ...[
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 6),
            child: Text(
              tituloDia(d.fecha, _hoy),
              style: tema.textTheme.titleSmall?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          tarjetas(d),
        ],
    ];
  }
}

class _BarraMes extends StatelessWidget {
  const _BarraMes({
    required this.titulo,
    required this.alAnterior,
    required this.alSiguiente,
    required this.alHoy,
  });

  final String titulo;
  final VoidCallback alAnterior;
  final VoidCallback alSiguiente;
  final VoidCallback alHoy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titulo,
              style: Theme.of(context).textTheme.titleLarge,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          OutlinedButton(onPressed: alHoy, child: const Text('Hoy')),
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Mes anterior',
            onPressed: alAnterior,
            icon: const Icon(Icons.chevron_left),
          ),
          IconButton(
            tooltip: 'Mes siguiente',
            onPressed: alSiguiente,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

/// Calendario del mes. Detallado (pantallas anchas): cada día con sus
/// eventos y citas escritos. Compacto (celular): número y puntos.
class _Calendario {
  const _Calendario({
    required this.mes,
    required this.hoy,
    required this.seleccionado,
    required this.citas,
    required this.eventos,
    required this.cerrados,
    required this.alTocar,
  });

  final DateTime mes;
  final DateTime hoy;
  final DateTime? seleccionado;
  final Map<int, List<CitaInfo>> citas;
  final Map<int, List<EventSummary>> eventos;

  /// Días del mes que el planeador cerró.
  final Set<int> cerrados;
  final ValueChanged<DateTime> alTocar;

  /// [alto] reparte el espacio entre las semanas en la vista detallada.
  Widget conFilas({required bool detallado, double? alto}) {
    final celdas = celdasDelMes(mes.year, mes.month);
    while (celdas.length % 7 != 0) {
      celdas.add(null);
    }
    final filas = celdas.length ~/ 7;
    final altoFila = !detallado
        ? 52.0
        : alto == null
        ? 96.0
        : (alto / filas).clamp(96.0, 160.0);
    return Builder(
      builder: (context) {
        final tema = Theme.of(context);
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  for (final d in const ['L', 'M', 'M', 'J', 'V', 'S', 'D'])
                    Expanded(
                      child: Center(
                        child: Text(
                          d,
                          style: tema.textTheme.labelMedium?.copyWith(
                            color: tema.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            for (var f = 0; f < filas; f++)
              SizedBox(
                height: altoFila,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var c = 0; c < 7; c++)
                      Expanded(child: _celda(celdas[f * 7 + c], detallado)),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _celda(DateTime? fecha, bool detallado) {
    if (fecha == null) return const SizedBox.shrink();
    final dia = DateTime(fecha.year, fecha.month, fecha.day);
    return _CeldaDia(
      dia: dia.day,
      esHoy: dom.esMismaFecha(dia, hoy),
      seleccionada:
          seleccionado != null && dom.esMismaFecha(dia, seleccionado!),
      citas: citas[dia.day] ?? const [],
      eventos: eventos[dia.day] ?? const [],
      cerrado: cerrados.contains(dia.day),
      detallado: detallado,
      alTocar: () => alTocar(dia),
    );
  }
}

class _CeldaDia extends StatelessWidget {
  const _CeldaDia({
    required this.dia,
    required this.esHoy,
    required this.seleccionada,
    required this.citas,
    required this.eventos,
    required this.cerrado,
    required this.detallado,
    required this.alTocar,
  });

  final int dia;
  final bool esHoy;
  final bool seleccionada;
  final List<CitaInfo> citas;
  final List<EventSummary> eventos;
  final bool cerrado;
  final bool detallado;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final texto = tema.textTheme.labelSmall;
    final etiqueta = [
      '$dia',
      if (cerrado) 'cerrado',
      if (eventos.isNotEmpty)
        eventos.length == 1 ? '1 evento' : '${eventos.length} eventos',
      if (citas.isNotEmpty)
        citas.length == 1 ? '1 cita' : '${citas.length} citas',
    ].join(', ');

    final circulo = Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: esHoy
          ? BoxDecoration(color: colores.primary, shape: BoxShape.circle)
          : null,
      child: Text(
        '$dia',
        style: tema.textTheme.labelMedium?.copyWith(
          color: esHoy ? colores.onPrimary : null,
          fontWeight: esHoy || seleccionada ? FontWeight.w700 : null,
        ),
      ),
    );
    final numero = cerrado
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              circulo,
              Icon(Icons.lock, size: 13, color: colores.error),
            ],
          )
        : circulo;

    final Widget contenido;
    if (detallado) {
      final renglones = <Widget>[
        for (final e in eventos)
          Container(
            margin: const EdgeInsets.only(top: 2),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: colorTipoEvento(e.type).withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '${etiquetaTipoEvento(e.type)} · ${e.clientName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: texto?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        for (final c in citas)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              children: [
                Icon(
                  Icons.circle,
                  size: 7,
                  color: colorTipoCita(c.appointment.type),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '${_horaCorta(c.appointment.startsAt.toLocal())} '
                    '${etiquetaTipoCita(c.appointment.type)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: texto,
                  ),
                ),
              ],
            ),
          ),
      ];
      contenido = LayoutBuilder(
        builder: (context, c) {
          // Lo que no cabe se resume en "+N más".
          final caben = ((c.maxHeight - 30) / 19).floor().clamp(0, 99);
          final visibles = renglones.length <= caben
              ? renglones
              : renglones.take((caben - 1).clamp(0, 99)).toList();
          final resto = renglones.length - visibles.length;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              numero,
              ...visibles,
              if (resto > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 2, left: 2),
                  child: Text('+$resto más', style: texto),
                ),
            ],
          );
        },
      );
    } else {
      contenido = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          numero,
          const SizedBox(height: 3),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (eventos.isNotEmpty)
                _Punto(colorTipoEvento(eventos.first.type)),
              if (citas.isNotEmpty)
                _Punto(colorTipoCita(citas.first.appointment.type)),
            ],
          ),
        ],
      );
    }

    return Semantics(
      label: etiqueta,
      button: true,
      selected: seleccionada,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Material(
          color: seleccionada
              ? colores.primaryContainer
              : cerrado
              ? colores.errorContainer.withValues(alpha: 0.45)
              : detallado
              ? colores.surfaceContainerLow
              : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: seleccionada
                  ? colores.secondary
                  : detallado
                  ? colores.outlineVariant
                  : Colors.transparent,
              width: seleccionada ? 1.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: alTocar,
            child: Padding(padding: const EdgeInsets.all(4), child: contenido),
          ),
        ),
      ),
    );
  }
}

class _Punto extends StatelessWidget {
  const _Punto(this.color);

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 6,
    height: 6,
    margin: const EdgeInsets.symmetric(horizontal: 1.5),
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

/// Etiqueta corta con ícono y color de estado; el texto pasa WCAG AA sobre
/// la tarjeta.
class _Pastilla extends StatelessWidget {
  const _Pastilla(this.texto, this.icono, this.color);

  final String texto;
  final IconData icono;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final frente = legibleSobre(color, tema.colorScheme.surfaceContainerLow);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 14, color: frente),
          const SizedBox(width: 4),
          Text(
            texto,
            style: tema.textTheme.labelSmall?.copyWith(
              color: frente,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TarjetaCita extends StatelessWidget {
  const _TarjetaCita({required this.info, required this.alAccion});

  final CitaInfo info;

  /// 'mover', 'reenviar', 'eliminar' o el [EstadoCita] nuevo.
  final ValueChanged<Object> alAccion;

  @override
  Widget build(BuildContext context) {
    final c = info.appointment;
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final suave = colores.onSurfaceVariant;
    final inicio = c.startsAt.toLocal();
    final hora = dom.formatoHora(inicio.hour, inicio.minute).split(' ');
    final cancelada = c.status == EstadoCita.cancelada;
    final viva = _viva(c);
    final colorTipo = legibleSobre(
      colorTipoCita(c.type),
      colores.surfaceContainerLow,
      minimo: 3,
    );
    final quien = [
      if (info.clientName != null) info.clientName!,
      if (info.eventType != null) etiquetaTipoEvento(info.eventType!),
      if (info.responsibleName != null) 'con ${info.responsibleName}',
    ].join(' · ');
    final (estado, iconoEstado, colorEstado) = switch (c.status) {
      EstadoCita.pendiente => ('Pendiente', Icons.hourglass_empty, suave),
      EstadoCita.confirmada => (
        'Confirmada',
        Icons.check_circle_outline,
        _verde,
      ),
      EstadoCita.realizada => ('Realizada', Icons.done_all, suave),
      EstadoCita.cancelada => (
        'Cancelada',
        Icons.cancel_outlined,
        colores.error,
      ),
    };
    final colorWhatsapp = switch (c.confirmation) {
      ConfirmacionCita.confirmada => _verde,
      ConfirmacionCita.reagendar => colores.error,
      _ => _ambar,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Opacity(
        opacity: viva ? 1 : 0.7,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 5, color: colorTipo),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 4, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 64,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hora.first,
                                  style: tema.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    height: 1.1,
                                  ),
                                ),
                                Text(
                                  hora.last,
                                  style: tema.textTheme.labelMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  dom.formatoDuracion(c.durationMinutes),
                                  style: tema.textTheme.labelSmall?.copyWith(
                                    color: suave,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      iconoTipoCita(c.type),
                                      size: 16,
                                      color: colorTipo,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      etiquetaTipoCita(c.type),
                                      style: tema.textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorTipo,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  c.title,
                                  style: tema.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    decoration: cancelada
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                                if (quien.isNotEmpty)
                                  Text(
                                    quien,
                                    style: tema.textTheme.bodySmall?.copyWith(
                                      color: suave,
                                    ),
                                  ),
                                if (c.place != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.place_outlined,
                                          size: 14,
                                          color: suave,
                                        ),
                                        const SizedBox(width: 2),
                                        Expanded(
                                          child: Text(
                                            c.place!,
                                            style: tema.textTheme.bodySmall
                                                ?.copyWith(color: suave),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: [
                                    _Pastilla(estado, iconoEstado, colorEstado),
                                    if (info.clientName != null && viva)
                                      Semantics(
                                        label: 'WhatsApp',
                                        child: _Pastilla(
                                          etiquetaConfirmacion(c.confirmation),
                                          Icons.chat_bubble_outline,
                                          colorWhatsapp,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<Object>(
                            tooltip: 'Acciones de la cita',
                            onSelected: alAccion,
                            itemBuilder: (_) => [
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
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'eliminar',
                                child: Text(
                                  'Eliminar',
                                  style: TextStyle(color: colores.error),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      if (viva)
                        Padding(
                          padding: const EdgeInsets.only(left: 64, top: 4),
                          child: Wrap(
                            spacing: 4,
                            runSpacing: 8,
                            children: [
                              TextButton.icon(
                                onPressed: () => alAccion('mover'),
                                icon: const Icon(Icons.edit_calendar_outlined),
                                label: const Text('Mover'),
                              ),
                              if (info.clientName != null)
                                TextButton.icon(
                                  onPressed: () => alAccion('reenviar'),
                                  icon: const Icon(Icons.send_outlined),
                                  label: const Text('Reenviar confirmación'),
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
        ),
      ),
    );
  }
}

/// Un evento del día en la lista: da contexto para no agendar encima.
class _TarjetaEvento extends StatelessWidget {
  const _TarjetaEvento({required this.evento});

  final EventSummary evento;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        onTap: () => context.go('/panel/eventos/${evento.id}'),
        leading: Icon(
          Icons.celebration_outlined,
          color: legibleSobre(
            colorTipoEvento(evento.type),
            colores.surfaceContainerLow,
            minimo: 3,
          ),
        ),
        title: Text(
          '${etiquetaTipoEvento(evento.type)} · ${evento.clientName}',
        ),
        subtitle: Text(
          [
            'Evento',
            etiquetaEstadoEvento(evento.status),
            if (evento.place != null) evento.place!,
          ].join(' · '),
        ),
        trailing: const Icon(Icons.chevron_right),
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

/// Lo que ya hay a esa hora o ese día: eventos del día y citas que se
/// traslapan. Solo avisa; el servidor bloquea el choque del mismo responsable.
List<String> avisosDeChoque({
  required DateTime inicio,
  required int minutos,
  required List<EventSummary> eventos,
  required List<CitaInfo> citas,
  UuidValue? sinContar,
}) {
  final fin = inicio.add(Duration(minutes: minutos));
  return [
    for (final e in eventos)
      if (e.status != EstadoEvento.perdido &&
          dom.esMismaFecha(e.date.toUtc(), inicio))
        'Ese día tienes ${etiquetaTipoEvento(e.type).toLowerCase()} '
            'de ${e.clientName}.',
    for (final c in citas)
      if (c.appointment.id != sinContar &&
          c.appointment.status != EstadoCita.cancelada &&
          c.appointment.startsAt.toLocal().isBefore(fin) &&
          c.appointment.startsAt
              .toLocal()
              .add(Duration(minutes: c.appointment.durationMinutes))
              .isAfter(inicio))
        'A esa hora ya hay ${etiquetaTipoCita(c.appointment.type).toLowerCase()} '
            '(${dom.formatoHora(c.appointment.startsAt.toLocal().hour, c.appointment.startsAt.toLocal().minute)}'
            '${c.responsibleName == null ? '' : ', con ${c.responsibleName}'}).',
  ];
}

const _duraciones = [30, 60, 90, 120, 180];

/// Agenda una cita desde el expediente de un evento o el perfil de un
/// cliente: el diálogo de "Nueva cita" con su evento ya elegido.
Future<void> agendarCitaPara(
  BuildContext context,
  WidgetRef ref, {
  required List<EventSummary> eventos,
  UuidValue? eventoId,
}) async {
  final admin = ref.read(yoProvider).asData?.value.role == Role.adminPlaneador;
  final hoy = DateTime.now();
  final datos = await showDialog<DatosCita>(
    context: context,
    builder: (_) => DialogoCita(
      base: DateTime(hoy.year, hoy.month, hoy.day),
      eventos: eventos,
      eventoInicial: eventoId,
      // Si el equipo no carga, se agenda sin elegir responsable.
      equipo: admin
          ? (ref.read(equipoProvider).asData?.value ?? const [])
          : const [],
    ),
  );
  if (datos == null || !context.mounted) return;
  final mensajes = ScaffoldMessenger.of(context);
  try {
    await ref
        .read(gestionCitasProvider)
        .crear(
          datos.tipo!,
          datos.titulo,
          datos.inicio,
          datos.minutos,
          datos.lugar,
          eventoId: datos.eventoId,
          responsableId: datos.responsableId,
        );
    mensajes.showSnackBar(
      const SnackBar(content: Text('Cita agendada. Ya está en tu Agenda.')),
    );
  } on AetherException catch (e) {
    mensajes.showSnackBar(SnackBar(content: Text(e.message)));
  } on Object {
    mensajes.showSnackBar(
      const SnackBar(content: Text('No pudimos agendar la cita.')),
    );
  }
}

/// Alta de una cita o, con [existente], para moverla (solo fecha, hora,
/// duración y lugar).
class DialogoCita extends ConsumerStatefulWidget {
  const DialogoCita({
    super.key,
    required this.base,
    this.existente,
    this.eventos = const [],
    this.equipo = const [],
    this.eventoInicial,
  });

  final DateTime base;
  final Appointment? existente;
  final List<EventSummary> eventos;
  final List<AppUser> equipo;

  /// Evento (y su cliente) ya elegido, al agendar desde su expediente o el
  /// perfil del cliente.
  final UuidValue? eventoInicial;

  @override
  ConsumerState<DialogoCita> createState() => _DialogoCitaState();
}

class _DialogoCitaState extends ConsumerState<DialogoCita> {
  late final _titulo = TextEditingController(text: widget.existente?.title);
  late final _lugar = TextEditingController(text: widget.existente?.place);
  // Al borrar la búsqueda, la cita queda sin cliente.
  late final TextEditingController _cliente = TextEditingController()
    ..addListener(() {
      if (_cliente.text.isEmpty) _evento = null;
    });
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
  void initState() {
    super.initState();
    final e = widget.eventos
        .where((e) => e.id == widget.eventoInicial)
        .firstOrNull;
    if (e != null) {
      _cliente.text =
          '${e.clientName} · ${etiquetaTipoEvento(e.type)}'
          ' · ${dom.formatoFechaEvento(e.date)}';
      _evento = e.id;
      if (e.place != null) _lugar.text = e.place!;
    }
  }

  @override
  void dispose() {
    _titulo.dispose();
    _lugar.dispose();
    _cliente.dispose();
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
    final elegida = await showTimePicker(
      context: context,
      initialTime: _hora,
      builder: (context, hijo) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
        child: hijo!,
      ),
    );
    if (elegida != null) setState(() => _hora = elegida);
  }

  void _elegirEvento(UuidValue? id) {
    setState(() => _evento = id);
    // El lugar del evento como sugerencia, sin pisar lo que ya se escribió.
    final lugar = widget.eventos.where((e) => e.id == id).firstOrNull?.place;
    if (lugar != null && _lugar.text.trim().isEmpty) _lugar.text = lugar;
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final mover = widget.existente != null;
    final valido = _titulo.text.trim().isNotEmpty && _fecha != null;
    final inicio = _fecha == null
        ? null
        : DateTime(
            _fecha!.year,
            _fecha!.month,
            _fecha!.day,
            _hora.hour,
            _hora.minute,
          );
    final avisos = inicio == null
        ? const <String>[]
        : avisosDeChoque(
            inicio: inicio,
            minutos: _minutos,
            eventos: widget.eventos,
            citas:
                ref
                    .watch(
                      citasProvider((
                        desde: DateTime(inicio.year, inicio.month, inicio.day),
                        hasta: DateTime(
                          inicio.year,
                          inicio.month,
                          inicio.day + 1,
                        ),
                      )),
                    )
                    .value ??
                const [],
            sinContar: widget.existente?.id,
          );

    return DialogoAether(
      titulo: Text(mover ? 'Mover cita' : 'Nueva cita'),
      contenido: [
        if (!mover) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in TipoCita.values)
                ChoiceChip(
                  avatar: Icon(iconoTipoCita(t), size: 18),
                  showCheckmark: false,
                  label: Text(etiquetaTipoCita(t)),
                  selected: _tipo == t,
                  onSelected: (_) => setState(() => _tipo = t),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titulo,
            decoration: InputDecoration(
              labelText: 'Motivo',
              hintText: switch (_tipo) {
                TipoCita.visita => 'Ej. Recorrido por el salón',
                TipoCita.degustacion => 'Ej. Menú de tres tiempos',
                TipoCita.prueba => 'Ej. Prueba de vestido',
                TipoCita.junta => 'Ej. Revisión del programa',
              },
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (widget.eventos.isNotEmpty) ...[
            const SizedBox(height: 12),
            DropdownMenu<UuidValue?>(
              expandedInsets: EdgeInsets.zero,
              enableFilter: true,
              requestFocusOnTap: true,
              controller: _cliente,
              label: const Text('Cliente / evento (opcional)'),
              hintText: 'Escribe para buscar',
              leadingIcon: const Icon(Icons.search),
              onSelected: _elegirEvento,
              dropdownMenuEntries: [
                for (final e in widget.eventos)
                  if (e.status != EstadoEvento.perdido)
                    DropdownMenuEntry(
                      value: e.id,
                      label:
                          '${e.clientName} · ${etiquetaTipoEvento(e.type)}'
                          ' · ${dom.formatoFechaEvento(e.date)}',
                    ),
              ],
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
          Row(
            children: [
              Icon(iconoTipoCita(_tipo), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${etiquetaTipoCita(_tipo)} · ${_titulo.text}',
                  style: tema.textTheme.titleMedium,
                ),
              ),
            ],
          ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _elegirFecha,
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _fecha == null
                      ? 'Fecha'
                      : dom.formatoFechaEvento(dom.fechaParaServidor(_fecha!)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _elegirHora,
                icon: const Icon(Icons.schedule),
                label: Text(dom.formatoHora(_hora.hour, _hora.minute)),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Duración', style: tema.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in {..._duraciones, _minutos}.toList()..sort())
                  ChoiceChip(
                    label: Text(dom.formatoDuracion(m)),
                    selected: _minutos == m,
                    onSelected: (_) => setState(() => _minutos = m),
                  ),
              ],
            ),
          ],
        ),
        TextField(
          controller: _lugar,
          decoration: const InputDecoration(
            labelText: 'Lugar (opcional)',
            prefixIcon: Icon(Icons.place_outlined),
          ),
        ),
        if (avisos.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _ambar.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: legibleSobre(_ambar, tema.colorScheme.surface),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    avisos.join('\n'),
                    style: tema.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ], // Dice qué falta en vez de solo apagar el botón.
        if (!valido) ...[
          const SizedBox(height: 12),
          Text(
            _titulo.text.trim().isEmpty
                ? 'Escribe el motivo para poder agendar.'
                : 'Elige la fecha para poder agendar.',
            style: tema.textTheme.bodySmall,
          ),
        ],
      ],
      acciones: [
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
                    inicio: inicio!,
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
