import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  test('el tema oscuro usa la paleta de la especificación', () {
    final tema = temaAether(brillo: Brightness.dark, familiaFuente: null);

    expect(tema.colorScheme.brightness, Brightness.dark);
    expect(tema.colorScheme.primary, const Color(0xFF5F4EF4));
    expect(tema.scaffoldBackgroundColor, const Color(0xFF08121E));
    expect(tema.inputDecorationTheme.fillColor, const Color(0xFF172336));
  });

  test('el tema claro conserva el morado y usa fondo claro', () {
    final tema = temaAether(brillo: Brightness.light, familiaFuente: null);

    expect(tema.colorScheme.primary, const Color(0xFF5F4EF4));
    expect(tema.scaffoldBackgroundColor, const Color(0xFFF9FAFC));
  });

  test('la marca de un planeador cambia el color principal', () {
    final tema = temaAether(
      brillo: Brightness.dark,
      familiaFuente: null,
      paleta: const PaletaMarca(primario: Color(0xFFD81B60)),
    );

    expect(tema.colorScheme.primary, const Color(0xFFD81B60));
  });
}
