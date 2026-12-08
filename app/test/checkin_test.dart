import 'package:aether_app/features/checkin/data/checkin_local.dart';
import 'package:aether_app/features/checkin/data/checkin_providers.dart';
import 'package:aether_app/features/checkin/presentation/checkin_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

InvitadoInfo _info(String nombre, String token, {int dentro = 0}) =>
    InvitadoInfo(
      guest: Guest(
        id: _id,
        tenantId: _id,
        eventId: _id,
        name: nombre,
        seatsAssigned: 4,
        seatsConfirmed: 3,
        rsvp: EstadoRsvp.confirmado,
      ),
      token: token,
      entered: dentro,
    );

ResultadoCheckin _ok(int entran) => ResultadoCheckin(
  status: 'ok',
  guestName: 'Ana López',
  entered: entran,
  alreadyIn: 0,
  allowed: 3,
  message: 'Bienvenido',
);

Widget _app(
  List<InvitadoInfo> lista,
  Future<ResultadoCheckin> Function(UuidValue, String, int) registrar, {
  void Function(void Function(String))? captura,
}) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    listaCheckinProvider.overrideWith((ref, id) async => lista),
    registrarEntradaProvider.overrideWithValue(registrar),
    almacenCheckinProvider.overrideWithValue(AlmacenMemoria()),
  ],
  child: MaterialApp(
    home: CheckinScreen(
      eventoId: _id.uuid,
      escaner: (context, alLeer) {
        captura?.call(alLeer);
        return const SizedBox.shrink();
      },
    ),
  ),
);

void main() {
  _extra();
  test(
    'lugaresRestantes respeta confirmados, entradas y los que no vienen',
    () {
      expect(lugaresRestantes(_info('a', 't')), 3);
      expect(lugaresRestantes(_info('a', 't', dentro: 2)), 1);
      final noVa = InvitadoInfo(
        guest: _info('a', 't').guest.copyWith(rsvp: EstadoRsvp.noAsistira),
        token: 't',
        entered: 0,
      );
      expect(lugaresRestantes(noVa), 0);
    },
  );

  testWidgets('escanear un QR registra a todos los que faltan por entrar', (
    tester,
  ) async {
    void Function(String)? leer;
    int? personas;
    await tester.pumpWidget(
      _app([_info('Ana López', 'tok-ana', dentro: 1)], (e, t, p) async {
        personas = p;
        return _ok(p);
      }, captura: (f) => leer = f),
    );
    await tester.pumpAndSettle();

    leer!('tok-ana');
    await tester.pumpAndSettle();

    expect(personas, 2);
    expect(find.text('Ana López · Bienvenido'), findsOneWidget);
  });

  testWidgets('el mismo QR leído varias veces seguidas cuenta una vez', (
    tester,
  ) async {
    void Function(String)? leer;
    var llamadas = 0;
    await tester.pumpWidget(
      _app([_info('Ana López', 'tok-ana')], (e, t, p) async {
        llamadas++;
        return _ok(p);
      }, captura: (f) => leer = f),
    );
    await tester.pumpAndSettle();

    leer!('tok-ana');
    leer!('tok-ana');
    await tester.pumpAndSettle();

    expect(llamadas, 1);
  });

  testWidgets('la búsqueda manual pregunta cuántos entran', (tester) async {
    int? personas;
    await tester.pumpWidget(
      _app([_info('Ana López', 'tok-ana'), _info('Beto', 'tok-beto')], (
        e,
        t,
        p,
      ) async {
        personas = p;
        return _ok(p);
      }),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'ana');
    await tester.pump();
    expect(find.text('Beto'), findsNothing);
    await tester.tap(find.text('Entrada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();

    expect(personas, 2);
  });

  testWidgets('un QR inválido muestra el mensaje del servidor', (tester) async {
    void Function(String)? leer;
    await tester.pumpWidget(
      _app(
        [],
        (e, t, p) async => throw AetherException(
          code: 'invalid_link',
          message: 'Este QR no corresponde a este evento.',
        ),
        captura: (f) => leer = f,
      ),
    );
    await tester.pumpAndSettle();

    leer!('basura');
    await tester.pumpAndSettle();

    expect(find.text('Este QR no corresponde a este evento.'), findsOneWidget);
  });
}

void _extra() {
  test('resumirCheckin cuenta esperados sin los que no vienen', () {
    final ana = _info('Ana', 'a', dentro: 2);
    final beto = InvitadoInfo(
      guest: _info(
        'Beto',
        'b',
      ).guest.copyWith(rsvp: EstadoRsvp.noAsistira, seatsConfirmed: 0),
      token: 'b',
      entered: 0,
    );
    final r = resumirCheckin([ana, beto]);
    expect(r.dentro, 2);
    expect(r.esperados, 3);
    expect(r.faltan, 1);
  });
}
