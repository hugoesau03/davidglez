import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

Widget _dialogo() => MaterialApp(
  theme: temaAether(brillo: Brightness.light, familiaFuente: null),
  home: Scaffold(
    body: DialogoAether(
      titulo: const Text('Número de invitados'),
      contenido: [
        for (final t in ['Etiqueta', 'Mínimo', 'Máximo', 'Paso'])
          TextField(decoration: InputDecoration(labelText: t)),
      ],
      acciones: [FilledButton(onPressed: () {}, child: const Text('Guardar'))],
    ),
  ),
);

void _pantalla(WidgetTester tester, Size tamano) {
  tester.view.physicalSize = tamano;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('separa los campos para que no se encimen', (tester) async {
    _pantalla(tester, const Size(1440, 900));
    await tester.pumpWidget(_dialogo());

    final campos = find.byType(TextField);
    for (var i = 1; i < 4; i++) {
      final arriba = tester.getRect(campos.at(i - 1));
      final abajo = tester.getRect(campos.at(i));
      expect(abajo.top - arriba.bottom, DialogoAether.espacio);
    }
  });

  testWidgets('en escritorio usa su ancho y en celular cabe en pantalla', (
    tester,
  ) async {
    _pantalla(tester, const Size(1440, 900));
    await tester.pumpWidget(_dialogo());
    expect(tester.getSize(find.byType(TextField).first).width, 480);

    _pantalla(tester, const Size(390, 844));
    await tester.pumpWidget(_dialogo());
    final ancho = tester.getSize(find.byType(TextField).first).width;
    expect(ancho, 390 - 2 * (16 + 24));
    expect(tester.takeException(), isNull);
  });

  testWidgets('si no cabe a lo alto se puede desplazar', (tester) async {
    _pantalla(tester, const Size(390, 360));
    await tester.pumpWidget(_dialogo());

    expect(tester.takeException(), isNull);
    expect(find.byType(Scrollable), findsWidgets);
  });

  testWidgets(
    'en celular los botones van uno debajo del otro, el principal arriba',
    (tester) async {
      _pantalla(tester, const Size(390, 844));
      await tester.pumpWidget(
        MaterialApp(
          theme: temaAether(brillo: Brightness.light, familiaFuente: null),
          home: Scaffold(
            body: DialogoAether(
              titulo: const Text('Link del portal'),
              contenido: const [Text('https://…')],
              acciones: [
                TextButton(onPressed: () {}, child: const Text('Cerrar')),
                OutlinedButton(onPressed: () {}, child: const Text('Copiar')),
                FilledButton(onPressed: () {}, child: const Text('Enviar')),
              ],
            ),
          ),
        ),
      );

      final enviar = tester.getRect(
        find.widgetWithText(FilledButton, 'Enviar'),
      );
      final copiar = tester.getRect(
        find.widgetWithText(OutlinedButton, 'Copiar'),
      );
      final cerrar = tester.getRect(find.widgetWithText(TextButton, 'Cerrar'));
      expect(enviar.top, lessThan(copiar.top));
      expect(copiar.top, lessThan(cerrar.top));
      expect(enviar.width, copiar.width, reason: 'todos a lo ancho');
      expect(tester.takeException(), isNull);
    },
  );
}
