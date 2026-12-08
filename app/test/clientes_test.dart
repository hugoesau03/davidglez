import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/clientes_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _ana = ClienteResumen(
  id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
  name: 'Ana López',
  phone: '5512345678',
  email: 'ana@correo.mx',
  origin: 'pagina_web',
  eventCount: 2,
  nextEventDate: DateTime.utc(2026, 12, 12),
  nextEventType: 'boda',
);

Widget _app(List<ClienteResumen> Function(String busqueda) datos) =>
    ProviderScope(
      overrides: [
        ...sinRedPanel,
        clientesProvider.overrideWith((ref, busqueda) async => datos(busqueda)),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: const ClientesScreen(),
      ),
    );

void main() {
  testWidgets('muestra cada cliente con contacto, eventos y el próximo', (
    tester,
  ) async {
    await tester.pumpWidget(_app((_) => [_ana]));
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text('5512345678 · ana@correo.mx'), findsOneWidget);
    expect(
      find.text('2 eventos · Próximo: Boda · 12 dic 2026'),
      findsOneWidget,
    );
    expect(find.text('Página web'), findsOneWidget);
  });

  testWidgets('el buscador filtra y avisa cuando no hay coincidencias', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (busqueda) =>
            busqueda.isEmpty || 'ana'.contains(busqueda) ? [_ana] : [],
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsNothing);
    expect(find.text('Ningún cliente coincide con "zzz".'), findsOneWidget);
  });

  testWidgets('sin clientes explica qué aparecerá ahí', (tester) async {
    await tester.pumpWidget(_app((_) => []));
    await tester.pumpAndSettle();

    expect(find.textContaining('Aún no tienes clientes'), findsOneWidget);
  });
}
