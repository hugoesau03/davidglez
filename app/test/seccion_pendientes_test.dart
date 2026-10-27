import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_pendientes.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _tareaId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

EventTask _tarea({bool done = false}) => EventTask(
  id: _tareaId,
  tenantId: _evento,
  eventId: _evento,
  title: 'Elegir el menú',
  dueDate: DateTime.utc(2026, 11, 5),
  done: done,
);

Widget _app({
  List<EventTask> tareas = const [],
  Future<EventTask> Function(UuidValue, String, DateTime?)? crear,
  Future<void> Function(UuidValue, UuidValue, bool)? marcar,
}) => ProviderScope(
  overrides: [
    tareasProvider.overrideWith((ref, id) async => tareas),
    if (crear != null) crearTareaProvider.overrideWithValue(crear),
    if (marcar != null) marcarTareaProvider.overrideWithValue(marcar),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: Scaffold(body: SeccionPendientes(eventoId: _evento)),
  ),
);

void main() {
  testWidgets('sin pendientes explica que aún no hay', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay pendientes.'), findsOneWidget);
  });

  testWidgets('muestra el pendiente con su fecha límite', (tester) async {
    await tester.pumpWidget(_app(tareas: [_tarea()]));
    await tester.pumpAndSettle();

    expect(find.text('Elegir el menú'), findsOneWidget);
    expect(find.text('Para el 5 nov 2026'), findsOneWidget);
  });

  testWidgets('marcar la casilla avisa al servidor', (tester) async {
    bool? hecha;
    await tester.pumpWidget(
      _app(tareas: [_tarea()], marcar: (e, t, h) async => hecha = h),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(hecha, isTrue);
  });

  testWidgets('agregar exige el texto y lo envía sin fecha', (tester) async {
    String? titulo;
    DateTime? vence = DateTime(2000);
    await tester.pumpWidget(
      _app(
        crear: (e, t, v) async {
          titulo = t;
          vence = v;
          return _tarea();
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Agregar'))
          .onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField), ' Pagar anticipo ');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Agregar'));
    await tester.pumpAndSettle();

    expect(titulo, 'Pagar anticipo');
    expect(vence, isNull);
  });
}
