import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_modulos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

List<EventModule> _todos({DateTime? cierrePagos}) => [
  for (final m in ModuloPortal.values)
    EventModule(
      tenantId: _id,
      eventId: _id,
      module: m,
      closesAt: m == ModuloPortal.pagos ? cierrePagos : null,
    ),
];

Widget _app(
  List<EventModule> lista,
  Future<void> Function(UuidValue, ModuloPortal, bool, DateTime?)? guardar,
) => ProviderScope(
  overrides: [
    modulosProvider.overrideWith((ref, id) async => lista),
    if (guardar != null) guardarModuloProvider.overrideWithValue(guardar),
  ],
  child: MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(child: SeccionModulos(eventoId: _id)),
    ),
  ),
);

void main() {
  testWidgets('muestra los seis módulos con su cierre', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(_todos(cierrePagos: DateTime.utc(2027, 5, 1)), null),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SwitchListTile), findsNWidgets(6));
    expect(find.text('Cierra el 1 may 2027'), findsOneWidget);
    expect(find.text('Sin fecha de cierre'), findsNWidgets(5));
  });

  testWidgets('apagar un módulo lo manda al servidor', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    ModuloPortal? modulo;
    bool? activo;
    await tester.pumpWidget(
      _app(_todos(), (e, m, a, c) async {
        modulo = m;
        activo = a;
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(SwitchListTile, 'Pagos'));
    await tester.pumpAndSettle();

    expect(modulo, ModuloPortal.pagos);
    expect(activo, isFalse);
  });

  testWidgets('quitar el cierre manda fecha nula', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    DateTime? cierre = DateTime(2000);
    await tester.pumpWidget(
      _app(_todos(cierrePagos: DateTime.utc(2027, 5, 1)), (e, m, a, c) async {
        cierre = c;
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Quitar cierre de Pagos'));
    await tester.pumpAndSettle();

    expect(cierre, isNull);
  });
}
