/// Tipos de evento con su nombre en pantalla (CLAUDE.md: bodas, XV años,
/// bautizos, primeras comuniones, empresariales y renta de mobiliario).
const tiposEventoConNombre = {
  'boda': 'Boda',
  'xv_anos': 'XV años',
  'bautizo': 'Bautizo',
  'primera_comunion': 'Primera comunión',
  'empresarial': 'Empresarial',
  'renta': 'Renta de mobiliario',
};

/// "Boda" para `boda`; un tipo desconocido se muestra tal cual.
String nombreTipoEvento(String tipo) => tiposEventoConNombre[tipo] ?? tipo;
