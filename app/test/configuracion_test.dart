import 'dart:typed_data';

import 'package:aether_app/features/panel/data/fotos_providers.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/configuracion_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

MarcaTenant _marca() => MarcaTenant(
  name: 'Eventos Aurora',
  subdomain: 'aurora',
  primaryColor: '#C2185B',
);

Widget _app({
  Future<MarcaTenant> Function(MarcaTenant)? guardar,
  Future<String> Function(FotoElegida)? subirLogo,
  Future<void> Function(String?)? guardarTelefono,
}) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    marcaProvider.overrideWith((ref) async => _marca()),
    ajustesProvider.overrideWith(
      (ref) async => AjustesTenant(
        ivaIncluido: false,
        quoteValidityDays: 15,
        paymentMethods: ['efectivo'],
        paymentPlanTemplate: [100],
        baseChecklist: [],
        siteFaq: [],
        sitePhone: '+525512345678',
      ),
    ),
    if (guardarTelefono != null)
      guardarTelefonoPlaneadorProvider.overrideWithValue(guardarTelefono),
    if (guardar != null) guardarMarcaProvider.overrideWithValue(guardar),
    elegirLogoProvider.overrideWithValue(
      () async => (nombre: 'logo.png', bytes: Uint8List.fromList([1])),
    ),
    if (subirLogo != null) subirLogoProvider.overrideWithValue(subirLogo),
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
  testWidgets('Configuración valida, guarda y permite quitar el teléfono', (
    tester,
  ) async {
    _pantallaAlta(tester);
    final guardados = <String?>[];
    await tester.pumpWidget(
      _app(guardarTelefono: (v) async => guardados.add(v)),
    );
    await tester.pumpAndSettle();
    final campo = find.widgetWithText(TextFormField, 'Teléfono del planeador');
    expect(
      tester.widget<TextFormField>(campo).controller!.text,
      '+525512345678',
    );
    await tester.enterText(campo, 'no es teléfono');
    await tester.tap(find.text('Guardar teléfono'));
    await tester.pumpAndSettle();
    expect(guardados, isEmpty);
    await tester.enterText(campo, '(55) 9876-5432');
    await tester.tap(find.text('Guardar teléfono'));
    await tester.pumpAndSettle();
    await tester.enterText(campo, '');
    await tester.tap(find.text('Guardar teléfono'));
    await tester.pumpAndSettle();
    expect(guardados, ['+525598765432', null]);
  });
  testWidgets('muestra la marca actual y el link de registro', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(
      find.widgetWithText(TextFormField, 'Eventos Aurora'),
      findsOneWidget,
    );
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

  testWidgets('sube un logo para cada fondo y los guarda con la marca', (
    tester,
  ) async {
    _pantallaAlta(tester);
    MarcaTenant? guardada;
    var n = 0;
    await tester.pumpWidget(
      _app(
        guardar: (m) async => guardada = m,
        subirLogo: (_) async => 'https://x.mx/tenants/a/logo/${++n}.png',
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Subir logo para fondo oscuro'));
    await tester.pumpAndSettle();
    // El de fondo claro todavía usa el oscuro.
    expect(find.text('Ahora se usa el de fondo oscuro'), findsOneWidget);
    expect(find.bySemanticsLabel('Logo de Eventos Aurora'), findsNWidgets(2));

    await tester.tap(find.bySemanticsLabel('Subir logo para fondo claro'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    expect(guardada?.logoUrl, 'https://x.mx/tenants/a/logo/1.png');
    expect(guardada?.logoOnLightUrl, 'https://x.mx/tenants/a/logo/2.png');

    await tester.tap(find.bySemanticsLabel('Quitar logo para fondo claro'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    expect(guardada?.logoUrl, 'https://x.mx/tenants/a/logo/1.png');
    expect(guardada?.logoOnLightUrl, isNull);
  });

  testWidgets('si el logo no sube lo explica', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(
      _app(subirLogo: (_) async => throw const FotoNoSubida()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Subir logo para fondo oscuro'));
    await tester.pumpAndSettle();
    expect(
      find.text('El logo no se pudo subir. Intenta de nuevo.'),
      findsOneWidget,
    );
  });
}
