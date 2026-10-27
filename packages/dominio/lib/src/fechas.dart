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

/// Días de calendario que faltan para [fecha] contando desde [hoy]; negativo
/// si ya pasó. [hoy] llega como parámetro para que sea una función pura.
int diasParaEvento(DateTime fecha, DateTime hoy) {
  final f = fecha.toUtc();
  return DateTime.utc(
    f.year,
    f.month,
    f.day,
  ).difference(DateTime.utc(hoy.year, hoy.month, hoy.day)).inDays;
}

/// "Hoy", "Mañana", "En 12 días" o "Hace 3 días".
String textoDiasParaEvento(int dias) => switch (dias) {
  0 => 'Hoy',
  1 => 'Mañana',
  -1 => 'Ayer',
  > 1 => 'En $dias días',
  _ => 'Hace ${-dias} días',
};

/// La fecha elegida por una persona (año/mes/día locales) como medianoche UTC,
/// que es como viajan las fechas de evento al servidor.
DateTime fechaParaServidor(DateTime elegida) =>
    DateTime.utc(elegida.year, elegida.month, elegida.day);
