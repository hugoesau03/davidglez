import 'package:aether_app/features/panel/data/notificaciones_providers.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/shell_panel.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0001');

Future<void> _abrir(
  WidgetTester tester,
  double ancho, {
  bool marcaFalla = false,
}) async {
  tester.view.physicalSize = Size(ancho, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        yoProvider.overrideWith(
          (ref) async => AppUser(
            id: _id,
            email: 'a@x.mx',
            name: 'Ana',
            role: Role.adminPlaneador,
          ),
        ),
        noLeidasProvider.overrideWith((ref) => Stream.value(3)),
        tiposEventoProvider.overrideWith((ref) async => <EventType>[]),
        marcaPanelProvider.overrideWith(
          (ref) async => marcaFalla
              ? throw Exception('sin red')
              : MarcaTenant(name: 'Eventos Aurora', subdomain: 'a'),
        ),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.light, familiaFuente: null),
        home: const ShellPanel(
          ruta: '/panel/agenda',
          child: Scaffold(body: Text('contenido')),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

bool _desplegado(WidgetTester tester) =>
    tester.widget<NavigationRail>(find.byType(NavigationRail)).extended;

void main() {
  testWidgets('en escritorio el menú lateral siempre va desplegado', (
    tester,
  ) async {
    await _abrir(tester, 1440);

    expect(_desplegado(tester), isTrue);
    expect(find.byTooltip('Desplegar menú'), findsNothing);
    // Sin logo subido se ve el nombre del planeador, no el de Aether.
    expect(find.text('Eventos Aurora'), findsOneWidget);
  });

  testWidgets('en tableta el menú se pliega y se despliega', (tester) async {
    await _abrir(tester, 900);

    expect(_desplegado(tester), isFalse);
    await tester.tap(find.byTooltip('Desplegar menú'));
    await tester.pumpAndSettle();
    expect(_desplegado(tester), isTrue);
    // En tableta el logo va en la barra de arriba, no en el menú.
    expect(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Eventos Aurora'),
      ),
      findsNothing,
    );

    await tester.tap(find.byTooltip('Plegar menú'));
    await tester.pumpAndSettle();
    expect(_desplegado(tester), isFalse);
  });

  testWidgets('en celular usa la barra de abajo', (tester) async {
    await _abrir(tester, 390);

    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);
    // Lo de todos los días; lo demás está en los accesos de Inicio.
    // Sin Check-in: se abre desde cada evento.
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    for (final s in ['Inicio', 'Eventos', 'Agenda', 'Clientes']) {
      expect(
        find.descendant(of: find.byType(NavigationBar), matching: find.text(s)),
        findsOneWidget,
      );
    }
    expect(find.text('Más'), findsNothing);
    // Estando en Agenda, la barra la marca.
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      2,
    );
  });

  testWidgets('si la marca no carga el menú sigue funcionando', (tester) async {
    await _abrir(tester, 1440, marcaFalla: true);

    expect(tester.takeException(), isNull);
    expect(find.text('Agenda'), findsOneWidget);
  });
}
