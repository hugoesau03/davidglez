import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

Widget _app(Widget hijo, {bool sinMovimiento = false}) => MaterialApp(
  theme: temaAether(brillo: Brightness.light, familiaFuente: null),
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: sinMovimiento),
    child: Scaffold(body: hijo),
  ),
);

void main() {
  testWidgets('la lista de carga tiene tarjetas y se anuncia como "Cargando"', (
    tester,
  ) async {
    await tester.pumpWidget(_app(const ListaEsqueleto(cantidad: 3)));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(TarjetaEsqueleto), findsNWidgets(3));
    expect(find.byType(Card), findsNWidgets(3));
    expect(find.bySemanticsLabel('Cargando'), findsNWidgets(3));
  });

  testWidgets('con "reducir movimiento" no late', (tester) async {
    await tester.pumpWidget(
      _app(const TarjetaEsqueleto(), sinMovimiento: true),
    );
    await tester.pumpAndSettle();

    final opacidad = tester.widget<FadeTransition>(
      find
          .descendant(
            of: find.byType(TarjetaEsqueleto),
            matching: find.byType(FadeTransition),
          )
          .first,
    );
    expect(opacidad.opacity.value, 1);
  });

  testWidgets('el formulario de carga cabe dentro de otra lista', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(ListView(children: const [FormularioEsqueleto(campos: 3)])),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });
}
