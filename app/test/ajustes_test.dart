import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/ajustes_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

AjustesTenant _base() => AjustesTenant(
  ivaIncluido: false,
  quoteValidityDays: 15,
  paymentMethods: ['efectivo', 'transferencia'],
  paymentPlanTemplate: [30, 35, 35],
  baseChecklist: ['Elegir menú'],
  siteFaq: [FaqItem(question: '¿Anticipo?', answer: '30 %')],
);

Widget _app(Future<void> Function(AjustesTenant)? guardar) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    ajustesProvider.overrideWith((ref) async => _base()),
    if (guardar != null) guardarAjustesProvider.overrideWithValue(guardar),
  ],
  child: const MaterialApp(home: AjustesScreen()),
);

void main() {
  test('lineas y leerFaq entienden el formato de texto', () {
    expect(lineas(' a \n\n b '), ['a', 'b']);
    final ok = leerFaq(
      '¿Anticipo? | 30 % al reservar\n¿Pagos? | Efectivo | SPEI',
    );
    expect(ok.error, isNull);
    expect(ok.faq.last.answer, 'Efectivo | SPEI');
    expect(leerFaq('sin barra').error, contains('Pregunta | Respuesta'));
  });

  testWidgets('muestra los valores actuales', (tester) async {
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(null));
    await tester.pumpAndSettle();

    expect(find.text('30 / 35 / 35'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    expect(find.text('¿Anticipo? | 30 %'), findsOneWidget);
  });

  testWidgets('guardar envía lo editado', (tester) async {
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    AjustesTenant? enviado;
    await tester.pumpWidget(_app((a) async => enviado = a));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Plan de pagos base (porcentajes que sumen 100)',
      ),
      '50 / 50',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Frase principal'),
      'Tu boda',
    );
    await tester.tap(find.text('Guardar ajustes'));
    await tester.pumpAndSettle();

    expect(enviado?.paymentPlanTemplate, [50, 50]);
    expect(enviado?.siteHeadline, 'Tu boda');
    expect(enviado?.siteFaq.single.question, '¿Anticipo?');
  });

  testWidgets('un plan que no suma 100 no se envía', (tester) async {
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var llamadas = 0;
    await tester.pumpWidget(_app((a) async => llamadas++));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Plan de pagos base (porcentajes que sumen 100)',
      ),
      '40 / 40',
    );
    await tester.tap(find.text('Guardar ajustes'));
    await tester.pumpAndSettle();

    expect(llamadas, 0);
    expect(find.textContaining('debe sumar 100'), findsOneWidget);
  });

  test('leerResenas exige nombre y comentario', () {
    final bien = leerResenas('Ana | Excelente | Boda\nLuis | Muy bien');
    expect(bien.error, isNull);
    expect(bien.resenas.first.eventLabel, 'Boda');
    expect(bien.resenas.last.eventLabel, isNull);
    expect(leerResenas('Solo nombre').error, isNotNull);
  });

  test('leerPasos exige título y descripción', () {
    final bien = leerPasos('Te escuchamos | Primero tu idea');
    expect(bien.error, isNull);
    expect(bien.pasos.single.title, 'Te escuchamos');
    expect(leerPasos('Solo título').error, isNotNull);
  });

  test('leerGaleria acepta tipo y descripción opcionales', () {
    final fotos = leerGaleria(
      'https://a.mx/1.jpg | Boda | Jardín\nhttps://a.mx/2.jpg',
    );
    expect(fotos.first.eventLabel, 'Boda');
    expect(fotos.first.caption, 'Jardín');
    expect(fotos.last.eventLabel, isNull);
  });

  test('leerGaleria agrupa por publicación', () {
    final fotos = leerGaleria(
      'https://a.mx/1.jpg | | | post1\nhttps://a.mx/2.mp4 | Boda | | post1',
    );
    expect(fotos.first.album, 'post1');
    expect(fotos.first.eventLabel, isNull);
    expect(fotos.last.album, 'post1');
    expect(fotos.last.eventLabel, 'Boda');
  });
}
