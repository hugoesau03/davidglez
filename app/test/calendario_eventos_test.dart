import 'package:aether_app/features/panel/presentation/calendario_eventos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

EventSummary _e(String cliente, DateTime fecha) => EventSummary(
  id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
  type: 'boda',
  date: fecha,
  status: EstadoEvento.confirmado,
  clientName: cliente,
);

Widget _app(
  List<EventSummary> eventos, {
  ValueChanged<EventSummary>? alAbrir,
  ValueChanged<DateTime>? alTocarDia,
}) => MaterialApp(
  theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
  home: Scaffold(
    body: CalendarioEventos(
      eventos: eventos,
      mesInicial: DateTime(2026, 12),
      alAbrirEvento: alAbrir ?? (_) {},
      alTocarDia: alTocarDia ?? (_) {},
    ),
  ),
);

void main() {
  test('celdasDelMes rellena hasta el lunes y cuenta los días', () {
    // 1 de diciembre de 2026 cae en martes.
    final celdas = celdasDelMes(2026, 12);
    expect(celdas.first, isNull);
    expect(celdas[1], DateTime.utc(2026, 12));
    expect(celdas.whereType<DateTime>(), hasLength(31));
  });

  test('eventosDelMes agrupa por día y descarta otros meses', () {
    final r = eventosDelMes(
      [
        _e('Ana', DateTime.utc(2026, 12, 12)),
        _e('Luis', DateTime.utc(2026, 12, 12)),
        _e('Marta', DateTime.utc(2027, 1, 3)),
      ],
      2026,
      12,
    );
    expect(r.keys, [12]);
    expect(r[12], hasLength(2));
  });

  testWidgets('en escritorio muestra la cuadrícula y abre un evento', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    EventSummary? abierto;
    await tester.pumpWidget(
      _app(
        [_e('Ana López', DateTime.utc(2026, 12, 12))],
        alAbrir: (e) {
          abierto = e;
        },
      ),
    );

    expect(find.text('Diciembre 2026'), findsOneWidget);
    await tester.tap(find.text('Ana López'));
    expect(abierto?.clientName, 'Ana López');
  });

  testWidgets('tocar un día vacío avisa con su fecha', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    DateTime? dia;
    await tester.pumpWidget(_app([], alTocarDia: (d) => dia = d));

    await tester.tap(find.text('15'));
    expect(dia, DateTime.utc(2026, 12, 15));
  });

  testWidgets('las flechas cambian de mes', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app([]));

    await tester.tap(find.byTooltip('Mes siguiente'));
    await tester.pump();

    expect(find.text('Enero 2027'), findsOneWidget);
  });

  testWidgets('en celular lista los eventos por día', (tester) async {
    tester.view.physicalSize = const Size(390, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app([_e('Ana López', DateTime.utc(2026, 12, 12))]),
    );

    expect(find.text('12 de diciembre'), findsOneWidget);
    expect(find.text('Boda · Ana López'), findsOneWidget);
  });
}
