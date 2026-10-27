import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/agenda_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

Appointment _cita({EstadoCita estado = EstadoCita.pendiente}) => Appointment(
  id: _id,
  tenantId: _id,
  type: TipoCita.degustacion,
  title: 'Menú de boda',
  startsAt: DateTime(2027, 3, 5, 16, 30),
  durationMinutes: 90,
  place: 'Salón Aurora',
  status: estado,
);

class _Falsa implements GestionCitas {
  EstadoCita? estado;
  bool eliminada = false;

  @override
  Future<void> crear(
    TipoCita tipo,
    String titulo,
    DateTime inicio,
    int minutos,
    String? lugar,
  ) async {}

  @override
  Future<void> cambiarEstado(UuidValue id, EstadoCita e) async => estado = e;

  @override
  Future<void> eliminar(UuidValue id) async => eliminada = true;
}

Widget _app(List<Appointment> citas, [GestionCitas? gestion]) => ProviderScope(
  overrides: [
    citasProvider.overrideWith((ref, mes) async => citas),
    if (gestion != null) gestionCitasProvider.overrideWithValue(gestion),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: AgendaScreen(hoy: DateTime(2027, 3, 1)),
  ),
);

void main() {
  testWidgets('sin citas lo explica y muestra el mes', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('No hay citas este mes.'), findsOneWidget);
    expect(find.text('Marzo 2027'), findsOneWidget);
  });

  testWidgets('muestra la cita con hora, duración y lugar', (tester) async {
    await tester.pumpWidget(_app([_cita()]));
    await tester.pumpAndSettle();

    expect(find.text('Degustación · Menú de boda'), findsOneWidget);
    expect(
      find.text('16:30 · 90 min · Salón Aurora · Pendiente'),
      findsOneWidget,
    );
  });

  testWidgets('cambiar el estado y eliminar llaman al servidor', (
    tester,
  ) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app([_cita()], falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Acciones de la cita'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Marcar Confirmada'));
    await tester.pumpAndSettle();
    expect(falsa.estado, EstadoCita.confirmada);

    await tester.tap(find.byTooltip('Acciones de la cita'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
    expect(falsa.eliminada, isTrue);
  });

  testWidgets('Nueva cita exige motivo y fecha', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nueva cita'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Agendar'))
          .onPressed,
      isNull,
    );
  });
}
