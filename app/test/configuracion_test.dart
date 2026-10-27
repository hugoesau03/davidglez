import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/configuracion_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

MarcaTenant _marca() => MarcaTenant(
  name: 'Eventos Aurora',
  subdomain: 'aurora',
  primaryColor: '#C2185B',
);

Widget _app({Future<MarcaTenant> Function(MarcaTenant)? guardar}) =>
    ProviderScope(
      overrides: [
        marcaProvider.overrideWith((ref) async => _marca()),
        if (guardar != null) guardarMarcaProvider.overrideWithValue(guardar),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: const ConfiguracionScreen(base: 'https://eventos.ejemplo.mx'),
      ),
    );

void _pantallaAlta(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('muestra la marca actual y el link de registro', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(
            find.widgetWithText(TextFormField, 'Color principal'),
          )
          .controller
          ?.text,
      '#C2185B',
    );
    expect(
      find.text('https://eventos.ejemplo.mx/registro/aurora'),
      findsOneWidget,
    );
  });

  testWidgets('un color mal escrito no se guarda', (tester) async {
    _pantallaAlta(tester);
    var llamadas = 0;
    await tester.pumpWidget(
      _app(
        guardar: (_) async {
          llamadas++;
          return _marca();
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Color principal'),
      'rojo',
    );
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    expect(find.text('Usa el formato #C2185B'), findsOneWidget);
    expect(llamadas, 0);
  });

  testWidgets('un color muy claro avisa del contraste', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Color principal'),
      '#FFF59D',
    );
    await tester.pump();

    expect(find.textContaining('muy claro'), findsOneWidget);
  });

  testWidgets('Guardar envía nombre y colores', (tester) async {
    _pantallaAlta(tester);
    MarcaTenant? enviada;
    await tester.pumpWidget(
      _app(
        guardar: (m) async {
          enviada = m;
          return m;
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre comercial'),
      'Aurora Eventos',
    );
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    expect(enviada?.name, 'Aurora Eventos');
    expect(enviada?.primaryColor, '#C2185B');
    expect(find.text('Marca guardada'), findsOneWidget);
  });
}
