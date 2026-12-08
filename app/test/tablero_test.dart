import 'package:aether_app/features/panel/data/notificaciones_providers.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/tablero_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

Widget _app(TableroResumen resumen, {List<CitaInfo> citas = const []}) =>
    ProviderScope(
      overrides: [
        yoProvider.overrideWith(
          (ref) async => AppUser(
            email: 'alex@demo.mx',
            name: 'Alex Torres',
            role: Role.adminPlaneador,
          ),
        ),
        tableroProvider.overrideWith((ref) async => resumen),
        citasProvider.overrideWith((ref, r) async => citas),
        eventosProvider.overrideWith((ref) async => const []),
        noLeidasProvider.overrideWith((ref) => Stream.value(3)),
        tiposEventoProvider.overrideWith((ref) async => <EventType>[]),
        marcaPanelProvider.overrideWith(
          (ref) async => MarcaTenant(name: 'Eventos Aurora', subdomain: 'a'),
        ),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: const Scaffold(body: TableroScreen()),
      ),
    );

TableroResumen _resumen({
  int? ingresos,
  int pendientes = 0,
  int? vencidos,
  int? faltantes,
  List<ProximoEvento> proximos = const [],
}) => TableroResumen(
  activeEvents: 5,
  prospects: 12,
  completedEvents: 18,
  monthRevenue: ingresos,
  pendingChanges: pendientes,
  inventoryShortages: faltantes,
  overduePayments: vencidos,
  upcoming: proximos,
);

void main() {
  testWidgets('muestra saludo, indicadores y próximos eventos', (tester) async {
    await tester.pumpWidget(
      _app(
        _resumen(
          ingresos: 12500000,
          proximos: [
            ProximoEvento(
              id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
              type: 'boda',
              date: DateTime.utc(2026, 12, 12),
              clientName: 'Ana García',
              status: EstadoEvento.confirmado,
              guests: 150,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hola, Alex'), findsOneWidget);
    expect(find.text('Resumen de tu actividad'), findsOneWidget);
    expect(find.text('Eventos activos'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text(r'$125,000'), findsOneWidget);
    expect(find.text('Boda · Ana García'), findsOneWidget);
    expect(find.text('12 dic 2026 · 150 invitados'), findsOneWidget);
  });

  testWidgets(
    'sin montos (coordinador) no muestra ingresos y avisa si no hay eventos',
    (tester) async {
      await tester.pumpWidget(_app(_resumen()));
      await tester.pumpAndSettle();

      expect(find.text('Ingresos del mes'), findsNothing);
      expect(
        find.textContaining('Aún no tienes eventos próximos'),
        findsOneWidget,
      );
    },
  );

  testWidgets('cabe en un celular de 360 px sin desbordarse', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(_resumen(ingresos: 99999999900)));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('muestra por aprobar y pagos vencidos solo si hay', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(_resumen(ingresos: 100, pendientes: 2, vencidos: 500000)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Por aprobar'), findsOneWidget);
    expect(find.text('Pagos vencidos'), findsOneWidget);
    expect(find.text(r'$5,000'), findsWidgets);
  });

  testWidgets('muestra las citas de hoy y mañana', (tester) async {
    final hoy = DateTime.now();
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    await tester.pumpWidget(
      _app(
        _resumen(ingresos: 100),
        citas: [
          CitaInfo(
            appointment: Appointment(
              id: id,
              tenantId: id,
              type: TipoCita.visita,
              title: 'Salón',
              startsAt: DateTime(hoy.year, hoy.month, hoy.day, 17),
            ),
            clientName: 'Ana López',
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Citas de hoy y mañana'), findsOneWidget);
    expect(find.text('Visita · Ana López'), findsOneWidget);
  });

  testWidgets('en celular, Inicio trae los accesos a las demás secciones', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(_resumen()));
    await tester.pumpAndSettle();

    expect(find.byType(AccesosPanel), findsOneWidget);
    for (final s in ['Catálogo', 'Inventario', 'Rentabilidad']) {
      expect(
        find.descendant(of: find.byType(AccesosPanel), matching: find.text(s)),
        findsOneWidget,
      );
    }
    // Las de la barra inferior no se repiten, y Configuración va en el
    // engrane del encabezado.
    for (final s in ['Eventos', 'Agenda', 'Check-in', 'Configuración']) {
      expect(
        find.descendant(of: find.byType(AccesosPanel), matching: find.text(s)),
        findsNothing,
      );
    }
    expect(find.byTooltip('Configuración'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('en escritorio no hay accesos (están en el menú lateral)', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(_resumen()));
    await tester.pumpAndSettle();

    expect(find.byType(AccesosPanel), findsNothing);
  });
}
