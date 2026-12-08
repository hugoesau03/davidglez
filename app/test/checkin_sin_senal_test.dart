import 'package:aether_app/features/checkin/data/checkin_local.dart';
import 'package:aether_app/features/checkin/data/checkin_providers.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0399');

InvitadoInfo _info(
  String nombre,
  String token, {
  int lugares = 4,
  int? confirmados,
  EstadoRsvp rsvp = EstadoRsvp.pendiente,
  int dentro = 0,
}) => InvitadoInfo(
  guest: Guest(
    id: _id,
    tenantId: _id,
    eventId: _evento,
    name: nombre,
    seatsAssigned: lugares,
    seatsConfirmed: confirmados,
    rsvp: rsvp,
  ),
  token: token,
  entered: dentro,
);

ResultadoCheckin _ok(int n) => ResultadoCheckin(
  status: 'ok',
  guestName: 'x',
  entered: n,
  alreadyIn: 0,
  allowed: n,
  message: 'Bienvenido',
);

void main() {
  test('decidirEntradaLocal sigue la misma regla que el servidor', () {
    Guest g({int l = 4, int? c, EstadoRsvp r = EstadoRsvp.pendiente}) =>
        _info('a', 't', lugares: l, confirmados: c, rsvp: r).guest;

    expect(
      decidirEntradaLocal(guest: g(), yaDentro: 0, personas: 4).status,
      'ok',
    );
    expect(
      decidirEntradaLocal(guest: g(), yaDentro: 0, personas: 2).status,
      'parcial',
    );
    expect(
      decidirEntradaLocal(guest: g(), yaDentro: 4, personas: 1).status,
      'ya_usado',
    );
    expect(
      decidirEntradaLocal(guest: g(), yaDentro: 3, personas: 2).status,
      'excede',
    );
    expect(
      decidirEntradaLocal(
        guest: g(c: 0, r: EstadoRsvp.noAsistira),
        yaDentro: 0,
        personas: 1,
      ).status,
      'no_confirmado',
    );
    expect(
      decidirEntradaLocal(
        guest: g(c: 2, r: EstadoRsvp.confirmado),
        yaDentro: 2,
        personas: 1,
      ).status,
      'ya_usado',
    );
  });

  test('la lista se guarda y se lee de vuelta', () async {
    final local = CheckinLocal(AlmacenMemoria(), 'e1');
    expect(await local.leerLista(), isNull);

    await local.guardarLista([
      _info('Ana', 'tok-a', confirmados: 3, rsvp: EstadoRsvp.confirmado),
    ]);

    final lista = (await local.leerLista())!;
    expect(lista.single.guest.name, 'Ana');
    expect(lista.single.guest.seatsConfirmed, 3);
    expect(lista.single.token, 'tok-a');
  });

  test(
    'sin señal valida, suma las pendientes y no deja entrar dos veces',
    () async {
      final local = CheckinLocal(AlmacenMemoria(), 'e1');
      await local.guardarLista([_info('Ana', 'tok-a', lugares: 3)]);

      final a = await local.registrarSinSenal(
        'tok-a#mesa=7',
        2,
        DateTime.utc(2027),
      );
      expect(a.status, 'parcial');
      expect(a.message, contains('sin señal'));
      final b = await local.registrarSinSenal('tok-a', 1, DateTime.utc(2027));
      expect(b.status, 'ok');
      final c = await local.registrarSinSenal('tok-a', 1, DateTime.utc(2027));
      expect(c.status, 'ya_usado');
      expect(c.entered, 0);

      expect(await local.pendientes(), hasLength(2));
      expect((await local.listaConPendientes()).single.entered, 3);
      final desconocido = await local.registrarSinSenal(
        'otro',
        1,
        DateTime.utc(2027),
      );
      expect(desconocido.status, 'invalido');
    },
  );

  test(
    'sincronizar manda lo pendiente, cuenta conflictos y se detiene sin red',
    () async {
      final local = CheckinLocal(AlmacenMemoria(), 'e1');
      await local.guardarLista([
        _info('Ana', 'a'),
        _info('Beto', 'b'),
        _info('Carla', 'c'),
      ]);
      for (final t in ['a', 'b', 'c']) {
        await local.registrarSinSenal(t, 1, DateTime.utc(2027));
      }

      var llamadas = 0;
      final r = await local.sincronizar((token, personas) async {
        llamadas++;
        if (token == 'a') return _ok(1);
        if (token == 'b') {
          throw AetherException(code: 'x', message: 'ya usado');
        }
        throw StateError('sin red');
      });

      expect(llamadas, 3);
      expect((r.enviados, r.conflictos, r.quedan), (1, 1, 1));
      expect((await local.pendientes()).single.token, 'c');

      final r2 = await local.sincronizar((t, p) async => _ok(1));
      expect((r2.enviados, r2.quedan), (1, 0));
      expect(await local.pendientes(), isEmpty);
    },
  );

  test(
    'con la red caída la lista sale del dispositivo y la entrada queda pendiente',
    () async {
      final almacen = AlmacenMemoria();
      var hayRed = true;
      final contenedor = ProviderContainer(
        overrides: [
          almacenCheckinProvider.overrideWithValue(almacen),
          descargarListaProvider.overrideWithValue((e) async {
            if (!hayRed) throw StateError('sin red');
            return [_info('Ana', 'tok-a', lugares: 2)];
          }),
          enviarEntradaProvider.overrideWithValue((e, t, p) async {
            if (!hayRed) throw StateError('sin red');
            return _ok(p);
          }),
        ],
      );
      addTearDown(contenedor.dispose);

      // Con señal: baja y guarda la lista.
      expect(
        (await contenedor.read(
          listaCheckinProvider(_evento).future,
        )).single.guest.name,
        'Ana',
      );

      // Se cae la señal.
      hayRed = false;
      contenedor.invalidate(listaCheckinProvider(_evento));
      final sinRed = await contenedor.read(
        listaCheckinProvider(_evento).future,
      );
      expect(sinRed.single.guest.name, 'Ana');

      final r = await contenedor.read(registrarEntradaProvider)(
        _evento,
        'tok-a',
        2,
      );
      expect(r.status, 'ok');
      expect(r.message, contains('sin señal'));
      expect(
        await contenedor.read(pendientesCheckinProvider(_evento).future),
        1,
      );
      expect(
        (await contenedor.read(
          listaCheckinProvider(_evento).future,
        )).single.entered,
        2,
      );

      // Vuelve la señal: sincroniza y la cola queda vacía.
      hayRed = true;
      final s = await contenedor.read(sincronizarCheckinProvider)(_evento);
      expect((s.enviados, s.quedan), (1, 0));
      expect(
        await contenedor.read(pendientesCheckinProvider(_evento).future),
        0,
      );
    },
  );

  test('un error del servidor no se confunde con falta de señal', () async {
    final contenedor = ProviderContainer(
      overrides: [
        almacenCheckinProvider.overrideWithValue(AlmacenMemoria()),
        enviarEntradaProvider.overrideWithValue(
          (e, t, p) async => throw AetherException(
            code: 'invalid_link',
            message: 'QR de otro evento',
          ),
        ),
      ],
    );
    addTearDown(contenedor.dispose);

    await expectLater(
      () => contenedor.read(registrarEntradaProvider)(_evento, 'x', 1),
      throwsA(isA<AetherException>()),
    );
    expect(await contenedor.read(pendientesCheckinProvider(_evento).future), 0);
  });
}
