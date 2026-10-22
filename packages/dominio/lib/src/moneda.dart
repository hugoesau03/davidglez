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
