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
    // Sin invitados no se ofrece enviar ni recordar.
    expect(find.text('Enviar confirmaciones'), findsNothing);
    expect(find.text('Recordar a quienes no responden'), findsNothing);
  });

  testWidgets('lista a los invitados con su estado', (tester) async {
    await tester.pumpWidget(_app([_info()]));
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(
      find.text('Pendiente · 2 lugares\nNo ha abierto su invitación'),
      findsOneWidget,
    );
    expect(find.text('confirmados'), findsOneWidget);
    expect(find.text('pendientes'), findsOneWidget);
    expect(find.text('0'), findsWidgets);
  });

  testWidgets(
    'agregar llena cada invitado con su texto y suma más con Agregar otro',
    (tester) async {
      tester.view.physicalSize = const Size(900, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      List<NuevoInvitado>? enviados;
      await tester.pumpWidget(_app([], (t, n) async => enviados = n));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Agregar invitados'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Nombre').first,
        'Tía Rosa',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Lugares').first,
        '3',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Texto personal (opcional)').first,
        'Sin ti no sería lo mismo',
      );
      await tester.tap(find.text('Agregar otro'));
      await tester.pumpAndSettle();
      expect(find.text('Invitado 2'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextField, 'Nombre').last,
        'Beto',
      );
      await tester.pump();
      await tester.tap(
        find.widgetWithText(FilledButton, 'Agregar 2 invitaciones'),
      );
      await tester.pumpAndSettle();

      expect(enviados?.map((n) => n.name), ['Tía Rosa', 'Beto']);
      expect(enviados?.first.seats, 3);
      expect(enviados?.first.personalMessage, 'Sin ti no sería lo mismo');
      expect(enviados?.last.seats, 1);
      expect(enviados?.last.personalMessage, isNull);
    },
  );

  InvitadoInfo info(
    String nombre,
    String? tel,
    int lugares, {
    EstadoRsvp rsvp = EstadoRsvp.pendiente,
    int? conf,
  }) => InvitadoInfo(
    guest: Guest(
      id: _id,
      tenantId: _id,
      eventId: _id,
      name: nombre,
      phone: tel,
      seatsAssigned: lugares,
      seatsConfirmed: conf,
      rsvp: rsvp,
    ),
    token: 't-$nombre',
    entered: 0,
  );

  test('resumirInvitados y telefonosRepetidos', () {
    final lista = [
      info('Ana', '+525511111111', 4, rsvp: EstadoRsvp.confirmado, conf: 3),
      info('Beto', '+525511111111', 2),
      info('Carla', null, 1, rsvp: EstadoRsvp.noAsistira),
    ];
    final r = resumirInvitados(lista);
    expect(r.invitaciones, 3);
    expect(r.lugares, 7);
    expect(r.confirmados, 3);
    expect(r.noAsisten, 1);
    expect(r.sinRespuesta, 1);
    expect(telefonosRepetidos(lista), {'+525511111111'});
  });

  testWidgets('avisa si se pasa del cupo y marca teléfonos repetidos', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portalInvitadosProvider.overrideWith(
            (ref, t) async => [
              info('Ana', '+525511111111', 4),
              info('Beto', '+525511111111', 4),
            ],
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: InvitadosPortalContenido(token: 'tok', cupo: 6),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('8/6'), findsOneWidget);
    expect(find.textContaining('Te pasaste por 2 lugares'), findsOneWidget);
    expect(find.text('Hay teléfonos repetidos en tu lista.'), findsOneWidget);
  });

  testWidgets('enviar confirmaciones y recordar avisan cuántas salen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portalInvitadosProvider.overrideWith(
            (ref, t) async => [info('Ana', '+525511111111', 2)],
          ),
          gestionInvitadosPortalProvider.overrideWithValue(_Falsa()),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: InvitadosPortalContenido(token: 'tok'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enviar confirmaciones'));
    await tester.pumpAndSettle();
    expect(find.text('2 invitaciones en camino por WhatsApp.'), findsOneWidget);
  });

  test('leerLinksDeRegalos acepta http(s) y rechaza otros esquemas', () {
    final ok = leerLinksDeRegalos(
      'https://a.mx/regalos${String.fromCharCode(10)}http://b.mx',
    );
    expect(ok.error, isNull);
    expect(ok.links, hasLength(2));
    expect(leerLinksDeRegalos('javascript:alert(1)').error, isNotNull);
    expect(leerLinksDeRegalos('sin esquema').error, isNotNull);
    expect(
      leerLinksDeRegalos(
        List.filled(6, 'https://a.mx').join(String.fromCharCode(10)),
      ).error,
      isNotNull,
    );
  });

  testWidgets(
    'personalizar la invitación manda mensaje, vestimenta y regalos',
    (tester) async {
      tester.view.physicalSize = const Size(900, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final falsa = _Falsa();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            portalInvitadosProvider.overrideWith((ref, t) async => []),
            gestionInvitadosPortalProvider.overrideWithValue(falsa),
          ],
          child: const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: InvitadosPortalContenido(token: 'tok'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Personalizar invitación'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Código de vestimenta'),
        'Formal',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Mesa de regalos (un link por línea)'),
        'malo',
      );
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
            .onPressed,
        isNull,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Mesa de regalos (un link por línea)'),
        'https://regalos.mx/ana',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      expect(falsa.personalizada?.$2, 'Formal');
      expect(falsa.personalizada?.$3, ['https://regalos.mx/ana']);
    },
  );
}

class _Falsa implements GestionInvitadosPortal {
  @override
  Future<void> actualizar(
    String t,
    UuidValue i,
    String n,
    String? p,
    int l,
    String? m, [
    String? texto,
  ]) async {}

  @override
  Future<void> eliminar(String t, UuidValue i) async {}

  @override
  Future<void> personalizarInvitacion(
    String t,
    String? m,
    String? v,
    List<String> r,
  ) async {
    personalizada = (m, v, r);
  }

  (String?, String?, List<String>)? personalizada;

  @override
  Future<int> enviarInvitaciones(String t) async => 2;

  @override
  Future<int> recordarPendientes(String t) async => 1;
}
