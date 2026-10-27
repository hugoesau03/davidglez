import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/kanban_eventos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

EventSummary _e(
  String cliente,
  EstadoEvento estado, {
  int dia = 10,
  int? total,
}) => EventSummary(
  id: _id,
  type: 'boda',
  date: DateTime.utc(2027, 5, dia),
  status: estado,
  clientName: cliente,
  guests: 120,
  quotedTotal: total,
);

Widget _app(
  List<EventSummary> lista,
  Future<void> Function(EventSummary, EstadoEvento) mover,
) => ProviderScope(
  overrides: [
    yoProvider.overrideWith(
      (ref) async =>
          AppUser(email: 'a@x.mx', name: 'Alex', role: Role.adminPlaneador),
    ),
  ],
  child: MaterialApp(
    home: Scaffold(
      body: KanbanEventos(eventos: lista, alMover: mover),
    ),
  ),
);

void main() {
  test('agruparPorEtapa ordena por fecha y deja fuera a los perdidos', () {
    final g = agruparPorEtapa([
      _e('Tarde', EstadoEvento.prospecto, dia: 20),
      _e('Pronto', EstadoEvento.prospecto, dia: 5),
      _e('Perdido', EstadoEvento.perdido),
      _e('Listo', EstadoEvento.confirmado),
    ]);
    expect(g[EstadoEvento.prospecto]!.map((e) => e.clientName), [
      'Pronto',
      'Tarde',
    ]);
    expect(g[EstadoEvento.confirmado], hasLength(1));
    expect(g.containsKey(EstadoEvento.perdido), isFalse);
  });

  testWidgets('muestra columnas con conteo y tarjetas con total', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app([
        _e('Ana López', EstadoEvento.prospecto, total: 3500000),
      ], (e, h) async {}),
    );
    await tester.pumpAndSettle();

    expect(find.text('Prospecto (1)'), findsOneWidget);
    expect(find.text('Cotizado (0)'), findsOneWidget);
    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text(r'$35,000.00'), findsOneWidget);
  });

  testWidgets('arrastrar a una etapa válida cambia la etapa', (tester) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    EstadoEvento? hacia;
    await tester.pumpWidget(
      _app([
        _e('Ana López', EstadoEvento.prospecto),
      ], (e, h) async => hacia = h),
    );
    await tester.pumpAndSettle();

    final inicio = tester.getCenter(find.text('Ana López'));
    final destino = tester.getCenter(
      find.byKey(const ValueKey('columna-cotizado')),
    );
    final gesto = await tester.startGesture(inicio);
    await tester.pump(const Duration(milliseconds: 600));
    await gesto.moveTo(destino);
    await tester.pump();
    await gesto.up();
    await tester.pumpAndSettle();

    expect(hacia, EstadoEvento.cotizado);
  });

  testWidgets('pasar a Confirmado pide confirmación', (tester) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    EstadoEvento? hacia;
    await tester.pumpWidget(
      _app([_e('Ana López', EstadoEvento.cotizado)], (e, h) async => hacia = h),
    );
    await tester.pumpAndSettle();

    final gesto = await tester.startGesture(
      tester.getCenter(find.text('Ana López')),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await gesto.moveTo(
      tester.getCenter(find.byKey(const ValueKey('columna-confirmado'))),
    );
    await tester.pump();
    await gesto.up();
    await tester.pumpAndSettle();
    expect(find.text('¿Confirmar el evento?'), findsOneWidget);
    expect(hacia, isNull);

    await tester.tap(find.widgetWithText(FilledButton, 'Confirmar'));
    await tester.pumpAndSettle();
    expect(hacia, EstadoEvento.confirmado);
  });
}
