import 'package:aether_app/features/portal/presentation/detalle_cotizacion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

QuoteResult _resultado() => QuoteResult(
  lines: [
    QuoteResultLine(
      categoryId: _id,
      categoryName: 'Banquete',
      fieldId: _id,
      fieldLabel: 'Menú',
      optionId: _id,
      optionName: 'Pollo en salsa',
      unit: UnidadCobro.invitado,
      quantity: 100,
      unitPrice: 35000,
      amount: 3500000,
      unitCost: 0,
      totalCost: 0,
    ),
  ],
  groups: [
    QuoteResultGroup(categoryId: _id, name: 'Banquete', subtotal: 3500000),
  ],
  adjustments: [QuoteResultAdjustment(name: 'Recargo sábado', amount: 350000)],
  subtotal: 3500000,
  base: 3850000,
  iva: 616000,
  total: 4466000,
  estimatedCost: 0,
  tables: 10,
  tableCapacity: 10,
  costsHidden: true,
);

void main() {
  test('diferenciaContraActual y su texto', () {
    expect(diferenciaContraActual(500, null), isNull);
    expect(diferenciaContraActual(500, 300), 200);
    expect(textoDeDiferencia(150000), r'+$1,500.00');
    expect(textoDeDiferencia(-30000), r'−$300.00');
    expect(textoDeDiferencia(0), 'Sin cambio');
  });

  testWidgets('muestra categorías, recargos, IVA, mesas y la diferencia', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DetalleCotizacion(
            resultado: _resultado(),
            totalActual: 4000000,
          ),
        ),
      ),
    );

    expect(find.text('Banquete'), findsOneWidget);
    expect(find.text('Pollo en salsa × 100'), findsOneWidget);
    expect(find.text('Recargo sábado'), findsOneWidget);
    expect(find.text(r'$46,660.00'), findsNothing);
    expect(find.text(r'$44,660.00'), findsOneWidget);
    expect(find.text('10 mesas de 10 personas'), findsOneWidget);
    expect(
      find.textContaining(
        r'Contra tu cotización actual ($40,000.00): +$4,660.00',
      ),
      findsOneWidget,
    );
  });

  testWidgets('sin cotización actual no compara', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: DetalleCotizacion(resultado: _resultado())),
      ),
    );

    expect(find.textContaining('Contra tu cotización'), findsNothing);
  });
}
