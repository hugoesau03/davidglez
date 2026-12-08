/// Subdominios que no son de un planeador.
const _reservados = {'www', 'app', 'api'};

/// Subdominio del planeador en [host] con el dominio base [dominioBase]:
/// `davidgonzalez.aetherev.com` → `davidgonzalez`. Nulo si el host no es un
/// subdominio del dominio base (localhost, dominio propio, el dominio base
/// mismo) o si es uno reservado. Ignora el puerto y las mayúsculas.
String? subdominioDelHost(String host, String dominioBase) {
  final limpio = host.split(':').first.toLowerCase();
  final base = dominioBase.toLowerCase();
  if (base.isEmpty || !limpio.endsWith('.$base')) return null;
  final sub = limpio.substring(0, limpio.length - base.length - 1);
  // Solo un nivel: davidgonzalez.aetherev.com, no a.b.aetherev.com.
  if (sub.isEmpty || sub.contains('.') || _reservados.contains(sub)) {
    return null;
  }
  return sub;
}

const _sinAcento = {
  'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u', //
  'ü': 'u', 'ñ': 'n', 'à': 'a', 'è': 'e', 'ì': 'i', 'ò': 'o', 'ù': 'u',
};

/// Subdominio sugerido para un planeador nuevo a partir de su nombre:
/// "David González" → "davidgonzalez". Solo letras y números, de 3 a 40;
/// nulo si el nombre no alcanza. El servidor revisa que no esté ocupado.
String? sugerirSubdominio(String nombre) {
  final buffer = StringBuffer();
  for (final c in nombre.toLowerCase().split('')) {
    final letra = _sinAcento[c] ?? c;
    if (RegExp('[a-z0-9]').hasMatch(letra)) buffer.write(letra);
  }
  final sub = buffer.toString();
  if (sub.length < 3) return null;
  return sub.length > 40 ? sub.substring(0, 40) : sub;
}
