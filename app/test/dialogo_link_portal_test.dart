import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/dialogo_link_portal.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

Widget _app(Future<PortalLink> Function(UuidValue) generar) => ProviderScope(
  overrides: [generarLinkPortalProvider.overrideWithValue(generar)],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: Scaffold(
      body: DialogoLinkPortal(
        base: 'https://eventos.ejemplo.mx',
        evento: EventDetail(
          id: _id,
          type: 'boda',
          date: DateTime.utc(2026, 12, 12),
          status: EstadoEvento.confirmado,
          clientId: UuidValue.fromString(
            '01a1662e-18a6-7d46-ab6f-34358e4a0999',
          ),
          clientName: 'Ana López',
          clientPhone: '5512345678',
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('avisa que el link anterior dejará de funcionar', (tester) async {
    await tester.pumpWidget(
      _app((_) async => throw StateError('no debe llamarse')),
    );

    expect(find.textContaining('dejará de funcionar'), findsOneWidget);
    expect(find.text('Copiar'), findsNothing);
  });

  testWidgets('al generar muestra el link del portal con su token', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (id) async => PortalLink(
          eventId: id,
          token: 'abc123',
          expiresAt: DateTime.utc(2027, 2, 10),
        ),
      ),
    );

    await tester.tap(find.text('Generar link'));
    await tester.pumpAndSettle();

    expect(
      find.text('https://eventos.ejemplo.mx/mi-evento/abc123'),
      findsOneWidget,
    );
    expect(find.text('Enviar por WhatsApp'), findsOneWidget);
  });

  testWidgets('si el servidor falla muestra el mensaje', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => throw AetherException(code: 'forbidden', message: 'No'),
      ),
    );

    await tester.tap(find.text('Generar link'));
    await tester.pumpAndSettle();

    expect(find.text('No'), findsOneWidget);
    expect(find.text('Copiar'), findsNothing);
  });
}
