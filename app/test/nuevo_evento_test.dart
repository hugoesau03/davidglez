import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/nuevo_evento_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

Widget _app(Future<EventSummary> Function(NuevoEvento) crear) => ProviderScope(
  overrides: [...sinRedPanel, crearEventoProvider.overrideWithValue(crear)],
  child: MaterialApp.router(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    routerConfig: GoRouter(
      initialLocation: '/panel/eventos/nuevo',
      routes: [
        GoRoute(
          path: '/panel/eventos/nuevo',
          builder: (_, _) => const NuevoEventoScreen(),
        ),
        GoRoute(
          path: '/panel/eventos',
          builder: (_, _) => const Scaffold(body: Text('Lista de eventos')),
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('sin llenar el formulario marca los campos obligatorios', (
    tester,
  ) async {
    var llamadas = 0;
    await tester.pumpWidget(
      _app((_) async {
        llamadas++;
        throw StateError('no debe llamarse');
      }),
    );

    await tester.tap(find.text('Crear evento'));
    await tester.pump();

    expect(find.text('Campo obligatorio'), findsOneWidget);
    expect(find.text('Elige un tipo'), findsOneWidget);
    expect(find.text('Elige la fecha'), findsOneWidget);
    expect(llamadas, 0);
  });

  testWidgets('con datos válidos crea el evento y vuelve a la lista', (
    tester,
  ) async {
    NuevoEvento? enviado;
    await tester.pumpWidget(
      _app((datos) async {
        enviado = datos;
        return EventSummary(
          id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
          type: datos.type,
          date: datos.date,
          status: datos.status,
          clientName: datos.clientName,
        );
      }),
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cliente'),
      'Luis',
    );
    await tester.tap(find.text('Tipo de evento'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bautizo').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fecha'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Crear evento'));
    await tester.pumpAndSettle();

    expect(enviado?.clientName, 'Luis');
    expect(enviado?.type, 'bautizo');
    expect(enviado?.status, EstadoEvento.prospecto);
    expect(find.text('Lista de eventos'), findsOneWidget);
  });
}
