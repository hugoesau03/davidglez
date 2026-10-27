import 'dart:math' as math;

/// "#RRGGBB" como número 0xRRGGBB, o nulo si no es un color válido.
int? colorHexAEntero(String? hex) {
  if (hex == null || !RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(hex.trim())) {
    return null;
  }
  return int.parse(hex.trim().substring(1), radix: 16);
}

double _canal(int valor) {
  final c = valor / 255;
  return c <= 0.03928
      ? c / 12.92
      : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
}

/// Luminancia relativa WCAG de un color 0xRRGGBB.
double luminancia(int rgb) =>
    0.2126 * _canal((rgb >> 16) & 0xFF) +
    0.7152 * _canal((rgb >> 8) & 0xFF) +
    0.0722 * _canal(rgb & 0xFF);

/// Razón de contraste WCAG entre dos colores 0xRRGGBB (de 1 a 21).
double razonDeContraste(int a, int b) {
  final la = luminancia(a);
  final lb = luminancia(b);
  final claro = math.max(la, lb);
  final oscuro = math.min(la, lb);
  return (claro + 0.05) / (oscuro + 0.05);
}

/// Contraste mínimo para texto grande y botones (WCAG AA).
const double contrasteMinimoBoton = 3;

/// ¿El texto blanco se lee sobre este color de marca? Los botones del tema
/// llevan texto blanco sobre el color principal.
bool legibleConTextoBlanco(String? hex) {
  final rgb = colorHexAEntero(hex);
  return rgb == null || razonDeContraste(rgb, 0xFFFFFF) >= contrasteMinimoBoton;
}
