/// Un invitado leído de una lista pegada o importada de Excel/CSV.
typedef InvitadoCsv = ({
  String nombre,
  String? telefono,
  int lugares,
  String? mesa,
});

/// Lee líneas `nombre, teléfono, lugares, mesa` (separadas por coma, punto y
/// coma o tabulador, como salen de Excel). Teléfono, lugares y mesa son
/// opcionales; lugares vale 1 si falta. Una fila de encabezado ("nombre")
/// se ignora. Devuelve los invitados y los errores por número de línea.
({List<InvitadoCsv> invitados, List<String> errores}) leerInvitadosCsv(
  String texto,
) {
  final invitados = <InvitadoCsv>[];
  final errores = <String>[];
  final lineas = texto.split(RegExp(r'\r?\n'));
  for (var n = 0; n < lineas.length; n++) {
    final linea = lineas[n].trim();
    if (linea.isEmpty) continue;
    final c = linea.split(RegExp(r'[,;\t]')).map((x) => x.trim()).toList();
    if (n == 0 && c.first.toLowerCase() == 'nombre') continue;
    if (c.first.isEmpty) {
      errores.add('Línea ${n + 1}: falta el nombre.');
      continue;
    }
    var lugares = 1;
    if (c.length > 2 && c[2].isNotEmpty) {
      final v = int.tryParse(c[2]);
      if (v == null || v < 1 || v > 50) {
        errores.add('Línea ${n + 1}: lugares debe ser de 1 a 50.');
        continue;
      }
      lugares = v;
    }
    invitados.add((
      nombre: c.first,
      telefono: c.length > 1 && c[1].isNotEmpty ? c[1] : null,
      lugares: lugares,
      mesa: c.length > 3 && c[3].isNotEmpty ? c[3] : null,
    ));
  }
  return (invitados: invitados, errores: errores);
}
