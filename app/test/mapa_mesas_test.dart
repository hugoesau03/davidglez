import 'package:aether_app/features/panel/presentation/mapa_mesas.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final id = UuidValue.fromString('00000000-0000-4000-8000-000000000001');
final mesa = MesaEvento(
  id: id,
  tenantId: id,
  eventId: id,
  label: '1',
  capacity: 3,
);
InvitadoInfo invitado(String nombre, String? label) => InvitadoInfo(
  guest: Guest(
    id: id,
    tenantId: id,
    eventId: id,
    name: nombre,
    seatsAssigned: 4,
    tableLabel: label,
  ),
  token: 'token',
  entered: 0,
);
Widget app() => ProviderScope(
  overrides: [
    mapaMesasProvider.overrideWith(
      (ref, e) async => (
        mesas: [mesa],
        elementos: <ElementoMapa>[],
        invitados: [invitado('Ana López', '1'), invitado('Luis Pérez', null)],
      ),
    ),
  ],
  child: MaterialApp(home: MapaMesas(eventoId: id)),
);

void main() {
  testWidgets('el botón de historial abre el modal con autor y cambio', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mapaMesasProvider.overrideWith(
            (ref, e) async => (
              mesas: [mesa],
              invitados: <InvitadoInfo>[],
              elementos: <ElementoMapa>[],
            ),
          ),
          historialMapaProvider.overrideWith(
            (ref, acceso) async => [
              CambioMapa(
                id: id,
                createdAt: DateTime.utc(2026, 12, 1, 18),
                author: 'Cliente',
                description: 'Ana · Mesa 1 → Mesa 2',
              ),
            ],
          ),
        ],
        child: MaterialApp(home: MapaMesas(eventoId: id)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Historial de cambios'));
    await tester.pumpAndSettle();
    expect(find.text('Historial de cambios'), findsOneWidget);
    expect(find.text('Ana · Mesa 1 → Mesa 2'), findsOneWidget);
    expect(find.textContaining('Cliente ·'), findsOneWidget);
    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.text('Ana · Mesa 1 → Mesa 2'), findsNothing);
  });

  testWidgets('el cliente ve el mapa y las asignaciones en modo lectura', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mapaMesasPortalProvider.overrideWith(
            (ref, token) async => (
              mesas: [mesa],
              elementos: <ElementoMapa>[],
              invitados: [
                invitado('Ana López', '1'),
                invitado('Luis Pérez', null),
              ],
            ),
          ),
        ],
        child: MaterialApp(
          home: MapaMesas(eventoId: id, token: 'portal', soloLectura: true),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Luis Pérez'), findsOneWidget);
    await tester.tap(find.text('Mesa 1').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Capacidad excedida'), findsOneWidget);
    expect(find.text('Editar mesa'), findsNothing);
    expect(find.byTooltip('Agregar al mapa'), findsNothing);
    expect(find.text('Eliminar mesa'), findsNothing);
    expect(find.byTooltip('Quitar de esta mesa'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('el cliente puede abrir el editor de mesa y agregar elementos', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mapaMesasPortalProvider.overrideWith(
            (ref, token) async => (
              mesas: [mesa],
              invitados: <InvitadoInfo>[],
              elementos: <ElementoMapa>[],
            ),
          ),
        ],
        child: MaterialApp(
          home: MapaMesas(eventoId: id, token: 'portal'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mesa 1').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Editar mesa'));
    await tester.pumpAndSettle();
    expect(find.text('Forma'), findsOneWidget);
    expect(find.text('Ancho (80 a 800)'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Agregar al mapa'));
    await tester.pumpAndSettle();
    expect(find.text('Agregar figura'), findsOneWidget);
    await tester.tap(find.text('Agregar texto'));
    await tester.pumpAndSettle();
    expect(find.text('Texto'), findsOneWidget);
  });

  testWidgets(
    'muestra los invitados sin mesa y advierte sobre capacidad excedida al elegir una mesa',
    (tester) async {
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(app());
      await tester.pumpAndSettle();
      expect(find.text('Luis Pérez'), findsOneWidget);
      await tester.tap(find.text('Mesa 1').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Capacidad excedida'), findsOneWidget);
      expect(find.text('Ana López'), findsNWidgets(2));
      expect(find.text('Asignar invitados'), findsOneWidget);
    },
  );

  testWidgets('el mapa y la lista caben en una pantalla de celular', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Mapa de mesas'), findsOneWidget);
    expect(find.text('Sin mesa'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('el mapa vacío permite agregar una figura sin datos de mesa', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 760);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mapaMesasProvider.overrideWith(
            (ref, id) async => (
              mesas: <MesaEvento>[],
              invitados: <InvitadoInfo>[],
              elementos: <ElementoMapa>[],
            ),
          ),
        ],
        child: MaterialApp(home: MapaMesas(eventoId: id)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Agregar figura'));
    await tester.pumpAndSettle();
    final dialogo = find.byType(AlertDialog);
    expect(
      find.descendant(of: dialogo, matching: find.text('Agregar figura')),
      findsOneWidget,
    );
    expect(find.text('Lugares disponibles'), findsNothing);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNotNull,
    );
    expect(tester.takeException(), isNull);
  });
}
