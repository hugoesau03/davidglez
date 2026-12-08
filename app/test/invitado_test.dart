import 'package:aether_app/features/invitados/data/invitados_providers.dart';
import 'package:aether_app/features/invitados/presentation/invitado_screen.dart';
import 'package:aether_app/features/portal/data/portal_providers.dart'
    show abrirUrlProvider;
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

Invitacion _invitacion({
  EstadoRsvp rsvp = EstadoRsvp.pendiente,
  int? confirmados,
  int lugares = 4,
  String? mesa,
  List<PortalPrograma> programa = const [],
  List<String> regalos = const [],
  String? mensaje,
  String? vestimenta,
  String? personal,
}) => Invitacion(
  personalMessage: personal,
  guestName: 'Ana López',
  tenantName: 'Eventos Aurora',
  eventType: 'boda',
  date: DateTime.utc(2027, 5, 10),
  place: 'Jardín Las Rosas',
  seatsAssigned: lugares,
  rsvp: rsvp,
  seatsConfirmed: confirmados,
  tableLabel: mesa,
  program: programa,
  giftLinks: regalos,
  message: mensaje,
  dressCode: vestimenta,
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
  child: MaterialApp(
    home: InvitadoScreen(token: 'id.firma', hoy: DateTime.utc(2026, 12)),
  ),
);

void main() {
  testWidgets('al recargar la invitación cambian la mesa y el QR', (
    tester,
  ) async {
    var mesa = '4';
    final container = ProviderContainer(
      overrides: [
        invitacionProvider.overrideWith(
          (ref, token) async => _invitacion(
            rsvp: EstadoRsvp.confirmado,
            confirmados: 2,
            mesa: mesa,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: InvitadoScreen(token: 'id.firma')),
      ),
    );
    await tester.pumpAndSettle();
    final qr = find.byType(QrImageView);
    await tester.scrollUntilVisible(qr, 200);
    expect(tester.widget<QrImageView>(qr).key, const ValueKey('id.firma#mesa=4'));

    mesa = '7';
    container.invalidate(invitacionProvider('id.firma'));
    await tester.pumpAndSettle();
    expect(tester.widget<QrImageView>(qr).key, const ValueKey('id.firma#mesa=7'));
    expect(find.text('Mesa 7'), findsOneWidget);
  });

  testWidgets('el texto personal del invitado sale en su invitación', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(_invitacion(personal: 'Ana, sin ti no sería lo mismo')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ana, sin ti no sería lo mismo'), findsOneWidget);
  });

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

  test('enlaceDeMapa y enlaceDeCalendario arman los links', () {
    expect(
      enlaceDeMapa('Jardín Las Rosas').queryParameters['query'],
      'Jardín Las Rosas',
    );
    final c = enlaceDeCalendario(
      titulo: 'Boda',
      fecha: DateTime.utc(2026, 12, 12),
      lugar: 'Jardín',
    );
    expect(c.queryParameters['dates'], '20261212/20261213');
    expect(c.queryParameters['location'], 'Jardín');
    expect(
      enlaceDeCalendario(
        titulo: 'x',
        fecha: DateTime.utc(2026, 1, 5),
      ).queryParameters.containsKey('location'),
      isFalse,
    );
  });

  testWidgets('cuenta regresiva, programa y accesos a mapa y calendario', (
    tester,
  ) async {
    final abiertos = <Uri>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          invitacionProvider.overrideWith(
            (ref, t) async => _invitacion(
              programa: [PortalPrograma(minuteOfDay: 1050, title: 'Ceremonia')],
            ),
          ),
          abrirUrlProvider.overrideWithValue((u) async => abiertos.add(u)),
        ],
        child: MaterialApp(
          home: InvitadoScreen(token: 'id.firma', hoy: DateTime.utc(2026, 12)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ceremonia'), findsOneWidget);
    expect(find.textContaining('días'), findsWidgets);
    await tester.tap(find.text('Cómo llegar'));
    await tester.tap(find.text('Agregar al calendario'));
    await tester.pumpAndSettle();
    expect(abiertos.map((u) => u.host), [
      'www.google.com',
      'calendar.google.com',
    ]);
  });

  testWidgets('el pase muestra nombre, personas, mesa y lugar', (tester) async {
    await tester.pumpWidget(
      _app(_invitacion(rsvp: EstadoRsvp.confirmado, confirmados: 2, mesa: '4')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu pase de entrada'), findsOneWidget);
    expect(find.text('2 personas'), findsOneWidget);
    expect(find.text('Mesa 4'), findsOneWidget);
  });

  test('enlaceDeMapa y enlaceDeCalendario arman los links', () {
    expect(
      enlaceDeMapa('Jardín Las Rosas').queryParameters['query'],
      'Jardín Las Rosas',
    );
    final c = enlaceDeCalendario(
      titulo: 'Boda',
      fecha: DateTime.utc(2026, 12, 12),
      lugar: 'Jardín',
    );
    expect(c.queryParameters['dates'], '20261212/20261213');
    expect(c.queryParameters['location'], 'Jardín');
    expect(
      enlaceDeCalendario(
        titulo: 'x',
        fecha: DateTime.utc(2026, 1, 5),
      ).queryParameters.containsKey('location'),
      isFalse,
    );
  });

  testWidgets('programa y accesos a mapa y calendario', (tester) async {
    final abiertos = <Uri>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          invitacionProvider.overrideWith(
            (ref, t) async => _invitacion(
              programa: [PortalPrograma(minuteOfDay: 1050, title: 'Ceremonia')],
            ),
          ),
          abrirUrlProvider.overrideWithValue((u) async => abiertos.add(u)),
        ],
        child: MaterialApp(
          home: InvitadoScreen(token: 'id.firma', hoy: DateTime.utc(2026, 12)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ceremonia'), findsOneWidget);
    await tester.tap(find.text('Cómo llegar'));
    await tester.tap(find.text('Agregar al calendario'));
    await tester.pumpAndSettle();
    expect(abiertos.map((u) => u.host), [
      'www.google.com',
      'calendar.google.com',
    ]);
  });

  testWidgets('el pase muestra nombre, personas, mesa y lugar', (tester) async {
    await tester.pumpWidget(
      _app(_invitacion(rsvp: EstadoRsvp.confirmado, confirmados: 2, mesa: '4')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu pase de entrada'), findsOneWidget);
    expect(find.text('2 personas'), findsOneWidget);
    expect(find.text('Mesa 4'), findsOneWidget);
  });

  testWidgets('muestra el mensaje, la vestimenta y la mesa de regalos', (
    tester,
  ) async {
    final abiertos = <Uri>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          invitacionProvider.overrideWith(
            (ref, t) async => _invitacion(
              mensaje: '¡Los esperamos!',
              vestimenta: 'Formal',
              regalos: ['https://regalos.mx/ana'],
            ),
          ),
          abrirUrlProvider.overrideWithValue((u) async => abiertos.add(u)),
        ],
        child: MaterialApp(
          home: InvitadoScreen(token: 'id.firma', hoy: DateTime.utc(2026, 12)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('¡Los esperamos!'), findsOneWidget);
    expect(find.text('Vestimenta: Formal'), findsOneWidget);
    await tester.tap(find.textContaining('Mesa de regalos'));
    await tester.pumpAndSettle();
    expect(abiertos.single.host, 'regalos.mx');
  });
}
