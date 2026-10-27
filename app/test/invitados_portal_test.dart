import 'package:aether_app/features/portal/data/portal_providers.dart';
import 'package:aether_app/features/portal/presentation/invitados_portal_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

InvitadoInfo _info() => InvitadoInfo(
  guest: Guest(
    id: _id,
    tenantId: _id,
    eventId: _id,
    name: 'Ana López',
    seatsAssigned: 2,
  ),
  token: 'id.firma',
  entered: 0,
);

Widget _app(
  List<InvitadoInfo> lista, [
  Future<void> Function(String, List<NuevoInvitado>)? agregar,
]) => ProviderScope(
  overrides: [
    portalInvitadosProvider.overrideWith((ref, t) async => lista),
    if (agregar != null)
      agregarInvitadosPortalProvider.overrideWithValue(agregar),
  ],
  child: const MaterialApp(home: InvitadosPortalScreen(token: 'tok')),
);

void main() {
  testWidgets('sin invitados lo explica', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('Aún no has agregado invitados.'), findsOneWidget);
  });

  testWidgets('lista a los invitados con su estado', (tester) async {
    await tester.pumpWidget(_app([_info()]));
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text('Pendiente · 2 lugares'), findsOneWidget);
  });

  testWidgets('agregar manda las filas pegadas', (tester) async {
    List<NuevoInvitado>? enviados;
    await tester.pumpWidget(_app([], (t, n) async => enviados = n));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar invitados'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Beto, , 3');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Agregar'));
    await tester.pumpAndSettle();

    expect(enviados?.single.name, 'Beto');
    expect(enviados?.single.seats, 3);
  });
}
