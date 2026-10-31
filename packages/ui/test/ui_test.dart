import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  test('el tema claro es negro y dorado sobre fondo claro', () {
    final tema = temaAether(brillo: Brightness.light, familiaFuente: null);

    expect(tema.colorScheme.primary, const Color(0xFF0E0E0E));
    expect(tema.scaffoldBackgroundColor, const Color(0xFFF3F3F3));
    expect(tema.colorScheme.onPrimary, Colors.white);
  });

  test('en oscuro el primario negro se cambia por el dorado', () {
    final tema = temaAether(brillo: Brightness.dark, familiaFuente: null);

    expect(tema.colorScheme.primary, const Color(0xFFC9A13B));
    expect(tema.scaffoldBackgroundColor, const Color(0xFF0B0B0B));
    // Sobre dorado, el texto es oscuro para que se lea.
    expect(tema.colorScheme.onPrimary, const Color(0xFF111111));
  });

  test('tarjetas con borde del acento y botones en píldora', () {
    final tema = temaAether(brillo: Brightness.light, familiaFuente: null);
    final forma = tema.cardTheme.shape! as RoundedRectangleBorder;

    expect(forma.side.color.toARGB32() & 0xFFFFFF, 0xC9A13B);
    expect(
      tema.filledButtonTheme.style!.shape!.resolve({}),
      isA<StadiumBorder>(),
    );
  });

  test('la marca de un planeador cambia el color principal', () {
    final tema = temaAether(
      brillo: Brightness.dark,
      familiaFuente: null,
      paleta: const PaletaMarca(primario: Color(0xFFD81B60)),
    );

    expect(tema.colorScheme.primary, const Color(0xFFD81B60));
  });

  testWidgets('el logo y el fondo de la marca se dibujan', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FondoAether(child: Center(child: IsotipoAether())),
      ),
    );
    expect(find.byType(IsotipoAether), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('el dorado como texto sobre blanco se oscurece hasta pasar AA', () {
    final tema = temaAether(brillo: Brightness.light, familiaFuente: null);

    expect(
      contraste(tema.colorScheme.secondary, const Color(0xFFFDFDFD)),
      greaterThanOrEqualTo(4.5),
    );
    // Un color que ya pasa se queda igual.
    expect(legibleSobre(Colors.black, Colors.white), Colors.black);
  });

  test('textos secundarios y principales pasan AA en ambos temas', () {
    for (final b in Brightness.values) {
      final t = temaAether(brillo: b, familiaFuente: null);
      final cs = t.colorScheme;
      expect(contraste(cs.onSurface, cs.surface), greaterThanOrEqualTo(4.5));
      expect(
        contraste(cs.onSurfaceVariant, cs.surface),
        greaterThanOrEqualTo(4.5),
      );
      expect(contraste(cs.onPrimary, cs.primary), greaterThanOrEqualTo(4.5));
    }
  });

  test('la barra superior trae tamaño de título (no 14 px)', () {
    final t = temaAether(brillo: Brightness.light, familiaFuente: null);
    expect(t.appBarTheme.titleTextStyle?.fontSize, 22);
  });
}
