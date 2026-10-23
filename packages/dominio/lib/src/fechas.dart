/// Convención de fechas de Aether Eventos (ver CLAUDE.md sección 15):
/// la fecha del evento se guarda sin hora; las marcas de tiempo (`created_at`,
/// `updated_at`, etc.) se guardan en UTC. La zona horaria de despliegue es
/// `America/Mexico_City`.
const String zonaHorariaOperacion = 'America/Mexico_City';

/// Trunca un [DateTime] a solo año/mes/día, para usarlo como fecha de evento.
DateTime soloFecha(DateTime fecha) =>
    DateTime(fecha.year, fecha.month, fecha.day);

bool esMismaFecha(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

const _mesesCortos = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

/// Fecha de evento como "12 dic 2026". Las fechas de evento viajan como
/// medianoche UTC; se usa la parte UTC para no mostrar el día anterior en
/// la hora de México.
String formatoFechaEvento(DateTime fecha) {
  final f = fecha.toUtc();
  return '${f.day} ${_mesesCortos[f.month - 1]} ${f.year}';
}
