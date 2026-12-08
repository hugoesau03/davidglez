import 'package:aether_app/features/checkin/presentation/elegir_evento_screen.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

EventSummary _e(String cliente, EstadoEvento estado, DateTime fecha) =>
    EventSummary(
      id: _id,
      type: 'boda',
      date: fecha,
      status: estado,
      clientName: cliente,
    );

void main() {
  test('eventosParaCheckin deja confirmados y realizados por fecha', () {
    final r = eventosParaCheckin([
      _e('Tarde', EstadoEvento.confirmado, DateTime.utc(2027, 6)),
      _e('Prospecto', EstadoEvento.prospecto, DateTime.utc(2027, 1)),
      _e('Pronto', EstadoEvento.enPlaneacion, DateTime.utc(2027, 2)),
    ]);
    expect(r.map((e) => e.clientName), ['Pronto', 'Tarde']);
  });

  testWidgets('elegir un evento lo abre', (tester) async {
    EventSummary? elegido;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedPanel,
          eventosProvider.overrideWith(
            (ref) async => [
              _e(
                'Ana López',
                EstadoEvento.confirmado,
                DateTime.utc(2027, 5, 10),
              ),
            ],
          ),
        ],
        child: MaterialApp(
          home: ElegirEventoScreen(alElegir: (c, e) => elegido = e),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ana López · Boda'));
    await tester.pumpAndSettle();

    expect(elegido?.clientName, 'Ana López');
  });

  testWidgets('sin eventos confirmados lo dice', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedPanel,
          eventosProvider.overrideWith((ref) async => []),
        ],
        child: const MaterialApp(home: ElegirEventoScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('No hay eventos confirmados para el check-in.'),
      findsOneWidget,
    );
  });
}
