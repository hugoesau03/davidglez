import 'dart:async';
import 'dart:typed_data';

import 'package:aether_app/features/panel/data/fotos_providers.dart';
import 'package:aether_app/features/panel/presentation/formulario_editor_screen.dart';
import 'package:aether_app/shared/widgets/fotos_opcion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0001');

QuoteOption _opcion({List<String>? fotos, String? foto}) => QuoteOption(
  id: _id,
  tenantId: _id,
  fieldId: _id,
  name: 'Mesa imperial',
  price: 35000,
  unit: UnidadCobro.pieza,
  photoUrl: foto,
  photoUrls: fotos,
);

final _campo = QuoteField(
  id: _id,
  tenantId: _id,
  categoryId: _id,
  label: 'Mesas',
  type: TipoCampo.multiple,
);

/// Abre el diálogo de opción y deja en [resultado] lo que devuelve.
Future<void> _abrir(
  WidgetTester tester,
  QuoteOption opcion,
  void Function(QuoteOption?) alCerrar, {
  required Future<String> Function(FotoElegida) subir,
  List<String> nombres = const ['a.jpg', 'b.png'],
}) async {
  tester.view.physicalSize = const Size(1200, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        elegirFotosProvider.overrideWithValue(
          (maximo) async => [
            for (final n in nombres.take(maximo))
              (nombre: n, bytes: Uint8List.fromList([1, 2, 3])),
          ],
        ),
        subirFotoProvider.overrideWithValue(subir),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.light, familiaFuente: null),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async => alCerrar(
                await showDialog<QuoteOption>(
                  context: context,
                  builder: (_) => DialogoOpcion(campo: _campo, actual: opcion),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

void main() {
  test('las opciones viejas usan su única foto como portada', () {
    expect(fotosDeOpcion(_opcion(foto: 'https://x.mx/v.jpg')), [
      'https://x.mx/v.jpg',
    ]);
    expect(fotosDeOpcion(_opcion()), isEmpty);
    expect(
      fotosDeOpcion(
        _opcion(
          foto: 'https://x.mx/1.jpg',
          fotos: ['https://x.mx/1.jpg', 'https://x.mx/2.jpg'],
        ),
      ),
      ['https://x.mx/1.jpg', 'https://x.mx/2.jpg'],
    );
  });

  testWidgets('sube varias fotos, cambia la portada y quita una', (
    tester,
  ) async {
    QuoteOption? guardada;
    var n = 0;
    await _abrir(
      tester,
      _opcion(fotos: ['https://x.mx/vieja.jpg']),
      (o) => guardada = o,
      subir: (f) async => 'https://x.mx/${++n}-${f.nombre}',
    );

    expect(find.bySemanticsLabel('Foto 1, portada'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Subir fotos'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Foto 3'), findsOneWidget);

    await tester.tap(find.byTooltip('Usar foto 3 como portada'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Quitar foto 3'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(guardada!.photoUrls, [
      'https://x.mx/2-b.png',
      'https://x.mx/vieja.jpg',
    ]);
  });

  testWidgets('mientras sube no deja guardar y avisa si una falla', (
    tester,
  ) async {
    final espera = Completer<String>();
    await _abrir(
      tester,
      _opcion(),
      (_) {},
      nombres: const ['a.jpg'],
      subir: (_) => espera.future,
    );

    await tester.tap(find.bySemanticsLabel('Subir fotos'));
    await tester.pump();
    expect(find.bySemanticsLabel('Subiendo foto'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );

    espera.completeError(const FotoNoSubida());
    await tester.pumpAndSettle();
    expect(
      find.text('Una foto no se pudo subir. Intenta de nuevo.'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Subiendo foto'), findsNothing);
  });

  testWidgets('la galería recorre todas las fotos de la opción', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: temaAether(brillo: Brightness.light, familiaFuente: null),
        home: Scaffold(
          body: MiniaturaFotos(
            fotos: const ['https://x.mx/1.jpg', 'https://x.mx/2.jpg'],
            nombre: 'Mesa imperial',
          ),
        ),
      ),
    );

    await tester.tap(find.bySemanticsLabel('Ver 2 fotos de Mesa imperial'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Foto siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('2 de 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.text('2 de 2'), findsNothing);
  });
}
