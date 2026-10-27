import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

import 'etiquetas_evento.dart';

const mesesDelAnio = [
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
];

const _diasSemana = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

/// Celdas del mes empezando en lunes; las de relleno son nulas.
List<DateTime?> celdasDelMes(int anio, int mes) {
  final primero = DateTime.utc(anio, mes);
  final dias = DateTime.utc(anio, mes + 1, 0).day;
  return [
    for (var i = 1; i < primero.weekday; i++) null,
    for (var d = 1; d <= dias; d++) DateTime.utc(anio, mes, d),
  ];
}

/// Eventos del mes agrupados por día del mes.
Map<int, List<EventSummary>> eventosDelMes(
  List<EventSummary> eventos,
  int anio,
  int mes,
) {
  final porDia = <int, List<EventSummary>>{};
  for (final e in eventos) {
    final f = e.date.toUtc();
    if (f.year == anio && f.month == mes) {
      porDia.putIfAbsent(f.day, () => []).add(e);
    }
  }
  return porDia;
}

/// Citas del mes agrupadas por día del mes (hora local); sin canceladas.
Map<int, List<CitaInfo>> citasDelMes(List<CitaInfo> citas, int anio, int mes) {
  final porDia = <int, List<CitaInfo>>{};
  for (final c in citas) {
    if (c.appointment.status == EstadoCita.cancelada) continue;
    final f = c.appointment.startsAt.toLocal();
    if (f.year == anio && f.month == mes) {
      porDia.putIfAbsent(f.day, () => []).add(c);
    }
  }
  return porDia;
}

/// P3 · Eventos en calendario mensual. En celular se muestra como lista
/// por día.
class CalendarioEventos extends StatefulWidget {
  const CalendarioEventos({
    super.key,
    required this.eventos,
    required this.alAbrirEvento,
    required this.alTocarDia,
    this.mesInicial,
    this.citas = const [],
  });

  final List<EventSummary> eventos;
  final List<CitaInfo> citas;
  final ValueChanged<EventSummary> alAbrirEvento;
  final ValueChanged<DateTime> alTocarDia;
  final DateTime? mesInicial;

  @override
  State<CalendarioEventos> createState() => _CalendarioEventosState();
}

class _CalendarioEventosState extends State<CalendarioEventos> {
  late DateTime _mes;

  @override
  void initState() {
    super.initState();
    final base = widget.mesInicial ?? DateTime.now();
    _mes = DateTime.utc(base.year, base.month);
  }

  void _mover(int meses) =>
      setState(() => _mes = DateTime.utc(_mes.year, _mes.month + meses));

  @override
  Widget build(BuildContext context) {
    final porDia = eventosDelMes(widget.eventos, _mes.year, _mes.month);
    final citasDia = citasDelMes(widget.citas, _mes.year, _mes.month);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              tooltip: 'Mes anterior',
              onPressed: () => _mover(-1),
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              '${mesesDelAnio[_mes.month - 1]} ${_mes.year}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            IconButton(
              tooltip: 'Mes siguiente',
              onPressed: () => _mover(1),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        const _Leyenda(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) => c.maxWidth >= 600
                ? _Cuadricula(
                    mes: _mes,
                    porDia: porDia,
                    citasDia: citasDia,
                    alAbrirEvento: widget.alAbrirEvento,
                    alTocarDia: widget.alTocarDia,
                  )
                : _ListaPorDia(
                    mes: _mes,
                    porDia: porDia,
                    citasDia: citasDia,
                    alAbrirEvento: widget.alAbrirEvento,
                  ),
          ),
        ),
      ],
    );
  }
}

class _Leyenda extends StatelessWidget {
  const _Leyenda();

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 12,
      children: [
        for (final e in EstadoEvento.values)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.circle,
                size: 10,
                color: colorEstadoEvento(e, colores),
              ),
              const SizedBox(width: 4),
              Text(
                etiquetaEstadoEvento(e),
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
      ],
    );
  }
}

class _Cuadricula extends StatelessWidget {
  const _Cuadricula({
    required this.mes,
    required this.porDia,
    required this.citasDia,
    required this.alAbrirEvento,
    required this.alTocarDia,
  });

  final DateTime mes;
  final Map<int, List<CitaInfo>> citasDia;
  final Map<int, List<EventSummary>> porDia;
  final ValueChanged<EventSummary> alAbrirEvento;
  final ValueChanged<DateTime> alTocarDia;

  @override
  Widget build(BuildContext context) {
    final celdas = celdasDelMes(mes.year, mes.month);
    while (celdas.length % 7 != 0) {
      celdas.add(null);
    }
    final colores = Theme.of(context).colorScheme;
    return Column(
      children: [
        Row(
          children: [
            for (final d in _diasSemana)
              Expanded(child: Center(child: Text(d))),
          ],
        ),
        Expanded(
          child: Column(
            children: [
              for (var f = 0; f < celdas.length ~/ 7; f++)
                Expanded(
                  child: Row(
                    children: [
                      for (var c = 0; c < 7; c++)
                        Expanded(
                          child: _Celda(
                            dia: celdas[f * 7 + c],
                            eventos: porDia[celdas[f * 7 + c]?.day] ?? const [],
                            citas: citasDia[celdas[f * 7 + c]?.day] ?? const [],
                            colores: colores,
                            alAbrirEvento: alAbrirEvento,
                            alTocarDia: alTocarDia,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Celda extends StatelessWidget {
  const _Celda({
    required this.dia,
    required this.eventos,
    required this.citas,
    required this.colores,
    required this.alAbrirEvento,
    required this.alTocarDia,
  });

  final DateTime? dia;
  final List<CitaInfo> citas;
  final List<EventSummary> eventos;
  final ColorScheme colores;
  final ValueChanged<EventSummary> alAbrirEvento;
  final ValueChanged<DateTime> alTocarDia;

  @override
  Widget build(BuildContext context) {
    if (dia == null) return const SizedBox.shrink();
    final texto = Theme.of(context).textTheme.labelSmall;
    return InkWell(
      onTap: eventos.isEmpty ? () => alTocarDia(dia!) : null,
      child: Container(
        margin: const EdgeInsets.all(1),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: colores.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${dia!.day}', style: texto),
            for (final e in eventos.take(3))
              GestureDetector(
                onTap: () => alAbrirEvento(e),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: colorEstadoEvento(
                      e.status,
                      colores,
                    ).withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    e.clientName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: texto,
                  ),
                ),
              ),
            if (eventos.length > 3)
              Text('+${eventos.length - 3} más', style: texto),
            if (citas.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Row(
                  children: [
                    const Icon(Icons.event_note, size: 12),
                    const SizedBox(width: 2),
                    Text(
                      citas.length == 1 ? '1 cita' : '${citas.length} citas',
                      style: texto,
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

class _ListaPorDia extends StatelessWidget {
  const _ListaPorDia({
    required this.mes,
    required this.porDia,
    required this.citasDia,
    required this.alAbrirEvento,
  });

  final DateTime mes;
  final Map<int, List<CitaInfo>> citasDia;
  final Map<int, List<EventSummary>> porDia;
  final ValueChanged<EventSummary> alAbrirEvento;

  @override
  Widget build(BuildContext context) {
    if (porDia.isEmpty && citasDia.isEmpty) {
      return const Center(child: Text('Sin eventos este mes.'));
    }
    final dias = {...porDia.keys, ...citasDia.keys}.toList()..sort();
    final colores = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final d in dias) ...[
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 4),
            child: Text(
              '$d de ${mesesDelAnio[mes.month - 1].toLowerCase()}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          for (final c in citasDia[d] ?? const <CitaInfo>[])
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_note, size: 18),
                title: Text(
                  '${c.appointment.title}'
                  '${c.clientName == null ? '' : ' · ${c.clientName}'}',
                ),
                subtitle: Text(
                  'Cita · ${c.appointment.startsAt.toLocal().hour.toString().padLeft(2, '0')}:'
                  '${c.appointment.startsAt.toLocal().minute.toString().padLeft(2, '0')}',
                ),
              ),
            ),
          for (final e in porDia[d] ?? const <EventSummary>[])
            Card(
              child: ListTile(
                onTap: () => alAbrirEvento(e),
                leading: Icon(
                  Icons.circle,
                  size: 12,
                  color: colorEstadoEvento(e.status, colores),
                ),
                title: Text('${etiquetaTipoEvento(e.type)} · ${e.clientName}'),
                subtitle: e.place == null ? null : Text(e.place!),
              ),
            ),
        ],
      ],
    );
  }
}
