import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/rentabilidad_screen.dart';
import 'package:aether_app/features/panel/presentation/seccion_costos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

RentabilidadEvento _fila({int margen = 1500000}) => RentabilidadEvento(
  eventId: _id,
  clientName: 'Ana López',
  type: 'boda',
  date: DateTime.utc(2027, 5, 10),
  status: EstadoEvento.confirmado,
  income: 3500000,
  cost: 3500000 - margen,
  costIsReal: false,
  margin: margen,
  marginPercent: margen * 100 / 3500000,
);

class _Falsa implements GestionCostos {
  String? concepto;
  bool pagado = false;

  @override
  Future<void> agregar(
    UuidValue e,
    String? prov,
    String c,
    String? cat,
    int m,
  ) async => concepto = c;

  @override
  Future<void> marcarPagado(UuidValue e, UuidValue i, bool p) async =>
      pagado = p;

  @override
  Future<void> eliminar(UuidValue e, UuidValue i) async {}
}

CostosEvento _costos({bool conCosto = true}) => CostosEvento(
  costs: conCosto
      ? [
          EventCost(
            id: _id,
            tenantId: _id,
            eventId: _id,
            concept: 'Flores',
            vendorName: 'Florería Sol',
            amount: 500000,
          ),
        ]
      : [],
  income: 3500000,
  cost: 500000,
  costIsReal: conCosto,
  margin: 3000000,
  marginPercent: 85.7,
);

void main() {
  testWidgets('sin cotizaciones aceptadas lo explica', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rentabilidadProvider.overrideWith((ref) async => [])],
        child: const MaterialApp(home: RentabilidadScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay cotizaciones aceptadas.'), findsOneWidget);
  });

  testWidgets('muestra totales y el margen de cada evento', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          rentabilidadProvider.overrideWith((ref) async => [_fila()]),
        ],
        child: const MaterialApp(home: RentabilidadScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(r'Ingreso $35,000.00'), findsOneWidget);
    expect(find.text('Ana López · Boda'), findsOneWidget);
    expect(find.textContaining('(estimado)'), findsOneWidget);
    expect(find.text('42.9 %'), findsWidgets);
  });

  Widget costos(_Falsa falsa) => ProviderScope(
    overrides: [
      costosProvider.overrideWith((ref, id) async => _costos()),
      gestionCostosProvider.overrideWithValue(falsa),
    ],
    child: MaterialApp(
      theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
      home: Scaffold(
        body: SingleChildScrollView(child: SeccionCostos(eventoId: _id)),
      ),
    ),
  );

  testWidgets('costos: muestra el margen y marca pagado', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(costos(falsa));
    await tester.pumpAndSettle();

    expect(find.textContaining('Margen \$30,000.00'), findsOneWidget);
    expect(find.text(r'Flores · $5,000.00'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(falsa.pagado, isTrue);
  });

  testWidgets('costos: agregar valida y envía', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(costos(falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar costo'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Concepto'),
      'Música',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Monto sin IVA (MXN)'),
      '8000',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Agregar'));
    await tester.pumpAndSettle();

    expect(falsa.concepto, 'Música');
  });
}
