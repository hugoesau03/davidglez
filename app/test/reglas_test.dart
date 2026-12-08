import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/reglas_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

PricingRule _sabado() => PricingRule(
  id: _id,
  tenantId: _id,
  name: 'Recargo sábado',
  type: TipoPricingRule.recargoPorcentaje,
  percentageValue: 0.10,
  weekdays: [6],
);

Widget _app(
  List<PricingRule> lista, [
  Future<void> Function(PricingRule)? guardar,
]) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    reglasProvider.overrideWith((ref) async => lista),
    if (guardar != null) guardarReglaProvider.overrideWithValue(guardar),
  ],
  child: const MaterialApp(home: ReglasScreen()),
);

void main() {
  test('resumenRegla describe valor y días', () {
    expect(resumenRegla(_sabado()), 'Recargo % 10 % · S');
    expect(
      resumenRegla(
        _sabado().copyWith(
          type: TipoPricingRule.minimoCompra,
          percentageValue: null,
          fixedValue: 5000000,
          weekdays: null,
          active: false,
        ),
      ),
      r'Mínimo de compra $50,000.00 · cualquier día · Inactiva',
    );
  });

  testWidgets('sin reglas lo explica', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay reglas de precio.'), findsOneWidget);
  });

  testWidgets('crear una regla de porcentaje la envía en fracción', (
    tester,
  ) async {
    PricingRule? enviada;
    await tester.pumpWidget(_app([], (r) async => enviada = r));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nueva regla'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Nombre'), 'Alta');
    await tester.enterText(
      find.widgetWithText(TextField, 'Porcentaje (1 a 100)'),
      '15',
    );
    await tester.tap(find.widgetWithText(FilterChip, 'S'));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(enviada?.name, 'Alta');
    expect(enviada?.percentageValue, closeTo(0.15, 1e-9));
    expect(enviada?.weekdays, [6]);
  });

  testWidgets('editar conserva el id y valida el porcentaje', (tester) async {
    PricingRule? enviada;
    await tester.pumpWidget(_app([_sabado()], (r) async => enviada = r));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Recargo sábado'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Porcentaje (1 a 100)'),
      '0',
    );
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Porcentaje (1 a 100)'),
      '12',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(enviada?.id, _id);
    expect(enviada?.percentageValue, closeTo(0.12, 1e-9));
  });
}
