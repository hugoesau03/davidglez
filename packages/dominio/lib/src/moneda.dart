/// Formatea centavos como pesos mexicanos, p. ej. `350000` -> `"$3,500.00"`.
///
/// Sin dependencias externas: el motor de cotización y el dominio solo
/// manejan centavos enteros (ver CLAUDE.md secciones 1 y 6); este formato
/// se usa únicamente para mostrar montos al usuario.
String formatoMxn(int centavos) {
  final negativo = centavos < 0;
  final absolutos = centavos.abs();
  final pesos = absolutos ~/ 100;
  final centavosRestantes = absolutos % 100;

  final pesosTexto = pesos.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < pesosTexto.length; i++) {
    final posicionDesdeElFinal = pesosTexto.length - i;
    buffer.write(pesosTexto[i]);
    final faltanParaElFinal = posicionDesdeElFinal - 1;
    if (faltanParaElFinal > 0 && faltanParaElFinal % 3 == 0) buffer.write(',');
  }

  final signo = negativo ? '-' : '';
  final centavosTexto = centavosRestantes.toString().padLeft(2, '0');
  return '$signo\$$buffer.$centavosTexto';
}

/// Pesos redondeados sin centavos, p. ej. `12500049` -> `"$125,000"`. Es el
/// formato de las pantallas (indicadores, totales en tarjetas).
String formatoPesos(int centavos) {
  final redondeado = (centavos / 100).round() * 100;
  final texto = formatoMxn(redondeado);
  return texto.substring(0, texto.length - 3);
}

/// Pesos escritos por una persona ("1,500.50", "$350", "350.5") a centavos,
/// o nulo si no es un monto válido (negativo, letras o más de 2 decimales).
int? centavosDeTexto(String? entrada) {
  if (entrada == null) return null;
  final limpio = entrada.replaceAll(RegExp(r'[\s$,]'), '');
  final partes = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(limpio);
  if (partes == null) return null;
  final pesos = int.parse(partes.group(1)!);
  final centavos = int.parse((partes.group(2) ?? '').padRight(2, '0'));
  return pesos * 100 + centavos;
}

/// Centavos como pesos editables, sin símbolo ni separadores: `150050` ->
/// `"1500.50"`, `35000` -> `"350"`.
String pesosEditables(int centavos) {
  final pesos = centavos ~/ 100;
  final resto = centavos % 100;
  if (resto == 0) return '$pesos';
  return '$pesos.${resto.toString().padLeft(2, '0')}';
}
