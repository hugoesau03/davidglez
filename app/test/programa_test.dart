import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_programa.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

class _Falsa implements GestionPrograma {
  String? titulo;
  bool eliminado = false;

  @override
  Future<void> agregar(UuidValue e, int m, String t, String? n) async =>
      titulo = t;

  @override
  Future<void> eliminar(UuidValue e, UuidValue i) async => eliminado = true;
}

Widget _app(List<ProgramItem> lista, _Falsa falsa) => ProviderScope(
  overrides: [
    programaProvider.overrideWith((ref, id) async => lista),
    gestionProgramaProvider.overrideWithValue(falsa),
  ],
  child: MaterialApp(
    home: Scaffold(body: SeccionPrograma(eventoId: _id)),
  ),
);

void main() {
  test('horaDeMinutos formatea HH:mm', () {
    expect(horaDeMinutos(1050), '17:30');
    expect(horaDeMinutos(5), '00:05');
  });

  testWidgets('muestra el programa con hora y notas', (tester) async {
    await tester.pumpWidget(
      _app([
        ProgramItem(
          id: _id,
          tenantId: _id,
          eventId: _id,
          minuteOfDay: 1050,
          title: 'Ceremonia',
          notes: 'Jardín',
        ),
      ], _Falsa()),
    );
    await tester.pumpAndSettle();

    expect(find.text('17:30'), findsOneWidget);
    expect(find.text('Ceremonia'), findsOneWidget);
    expect(find.text('Jardín'), findsOneWidget);
  });

  testWidgets('agregar y eliminar llaman al servidor', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(
      _app([
        ProgramItem(
          id: _id,
          tenantId: _id,
          eventId: _id,
          minuteOfDay: 60,
          title: 'Brindis',
        ),
      ], falsa),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Eliminar momento'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(falsa.eliminado, isTrue);

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Qué sucede'),
      'Baile',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Agregar'));
    await tester.pumpAndSettle();
    expect(falsa.titulo, 'Baile');
  });
}
