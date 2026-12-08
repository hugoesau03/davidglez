/// Teléfono en formato E.164 (+52…) a partir de lo que escribió una persona,
/// o nulo si no parece un número válido. Un número de 10 dígitos se toma
/// como mexicano (ver CLAUDE.md sección 9).
String? normalizarTelefono(String? entrada) {
  if (entrada == null) return null;
  final digitos = entrada.replaceAll(RegExp(r'\D'), '');
  if (digitos.length == 12 && digitos.startsWith('52')) return '+$digitos';
  if (digitos.length == 13 && digitos.startsWith('521')) {
    return '+52${digitos.substring(3)}';
  }
  if (entrada.trim().startsWith('+') &&
      digitos.length >= 8 &&
      digitos.length <= 15) {
    return '+$digitos';
  }
  if (digitos.length == 10) return '+52$digitos';
  return null;
}

/// Valida un teléfono de contacto opcional, con espacios y separadores comunes.
String? validarTelefonoContacto(String? entrada) {
  final texto = entrada?.trim() ?? '';
  if (texto.isEmpty) return null;
  if (RegExp(r'^\+?[0-9 ()\-]+$').hasMatch(texto) &&
      normalizarTelefono(texto) != null) {
    return null;
  }
  return 'Escribe 10 dígitos o un número con código de país (+).';
}

/// Link `wa.me` para abrir un chat con [mensaje] ya escrito. Sin teléfono
/// válido abre WhatsApp para elegir el contacto.
Uri enlaceWhatsapp({String? telefono, required String mensaje}) {
  final e164 = normalizarTelefono(telefono);
  return Uri.https('wa.me', e164 == null ? '' : e164.substring(1), {
    'text': mensaje,
  });
}
