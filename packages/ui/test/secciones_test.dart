import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

Widget _app(Widget hijo) => MaterialApp(
  theme: temaAether(brillo: Brightness.light, familiaFuente: null),
  home: Scaffold(body: hijo),
);

void main() {
  testWidgets('el título de sección se anuncia como encabezado', (
    tester,
  ) async {
    final semantica = tester.ensureSemantics();
    await tester.pumpWidget(_app(const TituloSeccion('Mis pagos')));

    expect(
      tester.getSemantics(find.text('Mis pagos')),
      matchesSemantics(label: 'Mis pagos', isHeader: true),
    );
    semantica.dispose();
  });

  testWidgets('el estado de error explica y reintenta', (tester) async {
    var veces = 0;
    await tester.pumpWidget(
      _app(
        EstadoError(
          mensaje: 'No pudimos cargar los pagos.',
          alReintentar: () => veces++,
        ),
      ),
    );

    expect(find.text('No pudimos cargar los pagos.'), findsOneWidget);
    expect(find.text('Revisa tu conexión e intenta de nuevo.'), findsOneWidget);
    await tester.tap(find.text('Reintentar'));
    expect(veces, 1);
  });

  testWidgets('el estado vacío muestra su acción', (tester) async {
    var veces = 0;
    await tester.pumpWidget(
      _app(
        EstadoVacio(
          icono: Icons.event,
          titulo: 'Aún no hay eventos.',
          mensaje: 'Registra uno.',
          accion: FilledButton(
            onPressed: () => veces++,
            child: const Text('Nuevo evento'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Nuevo evento'));
    expect(veces, 1);
  });

  testWidgets('confirmarAccion devuelve true solo al confirmar', (
    tester,
  ) async {
    bool? resultado;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => resultado = await confirmarAccion(
              context,
              titulo: '¿Eliminar?',
              mensaje: 'No se puede deshacer.',
              confirmar: 'Eliminar',
              destructiva: true,
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(resultado, isFalse);

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(resultado, isTrue);
  });
}
