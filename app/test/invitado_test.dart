import 'package:aether_app/features/invitados/data/invitados_providers.dart';
import 'package:aether_app/features/invitados/presentation/invitado_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

Invitacion _invitacion({
  EstadoRsvp rsvp = EstadoRsvp.pendiente,
  int? confirmados,
  int lugares = 4,
}) => Invitacion(
  guestName: 'Ana López',
  tenantName: 'Eventos Aurora',
  eventType: 'boda',
  date: DateTime.utc(2027, 5, 10),
  place: 'Jardín Las Rosas',
  seatsAssigned: lugares,
  rsvp: rsvp,
  seatsConfirmed: confirmados,
  token: 'id.firma',
);

Widget _app(
  Invitacion i, {
  Future<void> Function(String, bool, int)? responder,
}) => ProviderScope(
  overrides: [
    invitacionProvider.overrideWith((ref, t) async => i),
    if (responder != null) responderRsvpProvider.overrideWithValue(responder),
  ],
  child: const MaterialApp(home: InvitadoScreen(token: 'id.firma')),
);

void main() {
  testWidgets('muestra el evento y los lugares asignados', (tester) async {
    await tester.pumpWidget(_app(_invitacion()));
    await tester.pumpAndSettle();

    expect(find.text('Hola, Ana López'), findsOneWidget);
    expect(find.text('Jardín Las Rosas'), findsOneWidget);
    expect(find.text('4 lugares para ti'), findsOneWidget);
    expect(find.byType(QrImageView), findsNothing);
  });

  testWidgets('confirmar manda cuántos asistirán', (tester) async {
    bool? asistira;
    int? personas;
    await tester.pumpWidget(
      _app(
        _invitacion(),
        responder: (t, a, p) async {
          asistira = a;
          personas = p;
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menos'));
    await tester.pump();
    await tester.tap(find.text('Sí asistiré'));
    await tester.pumpAndSettle();

    expect(asistira, isTrue);
    expect(personas, 3);
  });

  testWidgets('quien confirmó recibe su QR de entrada', (tester) async {
    await tester.pumpWidget(
      _app(_invitacion(rsvp: EstadoRsvp.confirmado, confirmados: 2)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.textContaining('Irán 2 personas'), findsOneWidget);
  });

  testWidgets('un link inválido muestra el mensaje', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          invitacionProvider.overrideWith(
            (ref, t) async => throw AetherException(
              code: 'invalid_link',
              message: 'Esta invitación no es válida.',
            ),
          ),
        ],
        child: const MaterialApp(home: InvitadoScreen(token: 'x')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Esta invitación no es válida.'), findsOneWidget);
  });
}
