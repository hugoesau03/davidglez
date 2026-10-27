import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/evento_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

Widget _app(EventDetail detalle) => ProviderScope(
  overrides: [eventoDetalleProvider.overrideWith((ref, id) async => detalle)],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: EventoScreen(eventoId: _id, hoy: DateTime(2026, 10, 26)),
  ),
);

void main() {
  testWidgets('muestra cliente, etapa, días que faltan y datos', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        EventDetail(
          id: _id,
          type: 'boda',
          date: DateTime.utc(2026, 12, 12),
          place: 'Jardín Las Rosas',
          status: EstadoEvento.confirmado,
          clientName: 'Ana López',
          clientPhone: '5512345678',
          coordinatorName: 'Marta',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text('Confirmado'), findsOneWidget);
    expect(find.text('En 47 días'), findsOneWidget);
    expect(find.text('12 dic 2026'), findsOneWidget);
    expect(find.text('Jardín Las Rosas'), findsOneWidget);
    expect(find.text('5512345678'), findsOneWidget);
    expect(find.text('Marta'), findsOneWidget);
    expect(find.text('Sin definir'), findsOneWidget);
  });
}
