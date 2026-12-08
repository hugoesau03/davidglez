import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/cuenta_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0001');

Widget _app(AppUser yo) => ProviderScope(
  overrides: [
    ...sinRedCampana,
    yoProvider.overrideWith((ref) async => yo),
    marcaPanelProvider.overrideWith(
      (ref) async => MarcaTenant(name: 'Eventos Aurora', subdomain: 'a'),
    ),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.light, familiaFuente: null),
    home: const CuentaScreen(),
  ),
);

void _alta(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('el admin ve sus datos y que puede todo', (tester) async {
    _alta(tester);
    await tester.pumpWidget(
      _app(
        AppUser(
          id: _id,
          email: 'ana@aurora.mx',
          name: 'Ana López',
          role: Role.adminPlaneador,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text('ana@aurora.mx'), findsOneWidget);
    expect(find.text('Administrador · Eventos Aurora'), findsOneWidget);
    expect(find.text('Administrador'), findsOneWidget);
    expect(find.text('Cambiar contraseña'), findsOneWidget);
    expect(find.text('Cerrar sesión'), findsOneWidget);
  });

  testWidgets('un usuario ve sus permisos', (tester) async {
    _alta(tester);
    await tester.pumpWidget(
      _app(
        AppUser(
          id: _id,
          email: 'luis@aurora.mx',
          name: 'Luis',
          role: Role.coordinador,
          permissions: PermisosUsuario(
            secciones: ['eventos', 'agenda'],
            tiposEvento: ['boda'],
            todosLosEventos: true,
            verDinero: false,
            editarEventos: true,
            enviarCotizaciones: false,
            registrarPagos: false,
            agendarCitas: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Usuario · Eventos Aurora'), findsOneWidget);
    expect(find.text('Eventos, Agenda'), findsOneWidget);
    expect(find.text('Todos los eventos: Boda'), findsOneWidget);
    final si = find.byIcon(Icons.check_circle);
    expect(si, findsNWidgets(2)); // editar eventos y agendar citas
  });
}
