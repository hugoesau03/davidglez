import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/evento_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

Widget _app(
  EventDetail detalle, [
  Future<EventDetail> Function(UuidValue, EstadoEvento, String?)? cambiar,
  List<Announcement> avisos = const [],
]) => ProviderScope(
  overrides: [
    ...sinRedCampana,
    eventoDetalleProvider.overrideWith((ref, id) async => detalle),
    avisosProvider.overrideWith((ref, id) async => avisos),
    cotizacionesProvider.overrideWith((ref, id) async => const []),
    invitadosProvider.overrideWith((ref, id) async => const []),
    costosProvider.overrideWith(
      (ref, id) async => CostosEvento(
        costs: [],
        income: 0,
        cost: 0,
        costIsReal: false,
        margin: 0,
        marginPercent: 0,
      ),
    ),
    historialProvider.overrideWith((ref, id) async => const []),
    modulosProvider.overrideWith((ref, id) async => const []),
    programaProvider.overrideWith((ref, id) async => const []),
    tareasProvider.overrideWith((ref, id) async => const []),
    yoProvider.overrideWith(
      (ref) async => AppUser(
        email: 'alex@demo.mx',
        name: 'Alex Torres',
        role: Role.adminPlaneador,
      ),
    ),
    pagosProvider.overrideWith(
      (ref, id) async => ResumenPagos(
        payments: [],
        planned: 0,
        paid: 0,
        pending: 0,
        overdue: 0,
      ),
    ),
    cambiosPendientesProvider.overrideWith((ref, id) async => const []),
    eventosProvider.overrideWith((ref) async => const []),
    citasProvider.overrideWith((ref, r) async => const []),
    if (cambiar != null) cambiarEtapaProvider.overrideWithValue(cambiar),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: EventoScreen(eventoId: _id, hoy: DateTime(2026, 10, 26)),
  ),
);

void main() {
  testWidgets('agendar cita abre Nueva cita con el cliente ya elegido', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        EventDetail(
          id: _id,
          type: 'boda',
          date: DateTime.utc(2026, 12, 12),
          place: 'Jardín Las Rosas',
          status: EstadoEvento.confirmado,
          clientId: UuidValue.fromString(
            '01a1662e-18a6-7d46-ab6f-34358e4a0999',
          ),
          clientName: 'Ana López',
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agendar cita'));
    await tester.pumpAndSettle();
    expect(find.text('Nueva cita'), findsOneWidget);
    expect(find.textContaining('Ana López · Boda'), findsWidgets);
    // El lugar del evento ya va sugerido.
    expect(find.text('Jardín Las Rosas'), findsWidgets);
  });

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
          clientId: UuidValue.fromString(
            '01a1662e-18a6-7d46-ab6f-34358e4a0999',
          ),
          clientName: 'Ana López',
          clientPhone: '5512345678',
          coordinatorName: 'Marta',
          guests: 120,
          notes: 'Prefiero sábado',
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
    expect(find.text('120'), findsOneWidget);
    expect(find.text('Prefiero sábado'), findsOneWidget);
    expect(find.text('Sin definir'), findsOneWidget);
  });

  EventDetail evento(EstadoEvento estado) => EventDetail(
    id: _id,
    type: 'boda',
    date: DateTime.utc(2026, 12, 12),
    status: estado,
    clientId: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0999'),
    clientName: 'Ana López',
  );

  testWidgets('Mover a la siguiente etapa llama al servidor', (tester) async {
    EstadoEvento? pedido;
    await tester.pumpWidget(
      _app(evento(EstadoEvento.prospecto), (id, hacia, motivo) async {
        pedido = hacia;
        return evento(hacia);
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mover a Cotizado'));
    await tester.pumpAndSettle();
    // Pide confirmar antes de cambiar la etapa.
    expect(find.text('¿Mover a Cotizado?'), findsOneWidget);
    expect(pedido, isNull);
    await tester.tap(find.widgetWithText(FilledButton, 'Mover'));
    await tester.pumpAndSettle();

    expect(pedido, EstadoEvento.cotizado);
  });

  testWidgets('Marcar como Perdido exige el motivo', (tester) async {
    String? motivoEnviado;
    await tester.pumpWidget(
      _app(evento(EstadoEvento.cotizado), (id, hacia, motivo) async {
        motivoEnviado = motivo;
        return evento(hacia);
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Marcar como Perdido'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Marcar como Perdido'),
          )
          .onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField), 'Eligió otro salón');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Marcar como Perdido'));
    await tester.pumpAndSettle();

    expect(motivoEnviado, 'Eligió otro salón');
  });

  testWidgets('un evento realizado no ofrece cambios de etapa', (tester) async {
    await tester.pumpWidget(_app(evento(EstadoEvento.realizado)));
    await tester.pumpAndSettle();

    expect(find.textContaining('Mover a'), findsNothing);
    expect(find.text('Marcar como Perdido'), findsNothing);
  });

  testWidgets('confirmar avisa que se aparta el inventario', (tester) async {
    await tester.pumpWidget(_app(evento(EstadoEvento.cotizado)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mover a Confirmado'));
    await tester.pumpAndSettle();
    expect(find.textContaining('inventario'), findsOneWidget);
  });

  testWidgets('los accesos rápidos llevan a cada sección', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(evento(EstadoEvento.confirmado)));
    await tester.pumpAndSettle();

    final chip = find.widgetWithText(ActionChip, 'Historial');
    await tester.ensureVisible(chip);
    await tester.pumpAndSettle();
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.text('Aún no hay movimientos.').hitTestable(), findsOneWidget);
  });
}
