import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/guests/invitados.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('decidirEntrada cubre completa, parcial, repetida y rechazada', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    Guest g({int lugares = 4, int? confirmados, EstadoRsvp? rsvp}) => Guest(
      tenantId: id,
      eventId: id,
      name: 'x',
      seatsAssigned: lugares,
      seatsConfirmed: confirmados,
      rsvp: rsvp ?? EstadoRsvp.pendiente,
    );

    expect(decidirEntrada(guest: g(), yaDentro: 0, personas: 4).status, 'ok');
    final parcial = decidirEntrada(guest: g(), yaDentro: 0, personas: 2);
    expect(parcial.status, 'parcial');
    expect(decidirEntrada(guest: g(), yaDentro: 2, personas: 2).status, 'ok');
    expect(
      decidirEntrada(guest: g(), yaDentro: 4, personas: 1).status,
      'ya_usado',
    );
    expect(
      decidirEntrada(guest: g(), yaDentro: 3, personas: 2).status,
      'excede',
    );
    expect(
      decidirEntrada(
        guest: g(confirmados: 2, rsvp: EstadoRsvp.confirmado),
        yaDentro: 2,
        personas: 1,
      ).status,
      'ya_usado',
    );
    expect(
      decidirEntrada(
        guest: g(confirmados: 0, rsvp: EstadoRsvp.noAsistira),
        yaDentro: 0,
        personas: 1,
      ).status,
      'no_confirmado',
    );
  });

  withServerpod('Given guests, RSVP and check-in', (sessionBuilder, endpoints) {
    Future<List<InvitadoInfo>> cargar(Escenario e, AppUser quien) =>
        endpoints.invitados.agregar(
          como(sessionBuilder, quien),
          e.evento.id!,
          [
            NuevoInvitado(
              name: ' Ana López ',
              phone: '55 1234 5678',
              seats: 4,
              tableLabel: '3',
            ),
            NuevoInvitado(name: 'Beto', seats: 1),
          ],
        );

    test(
      'when the planner loads guests then phones are E.164 and tokens are signed',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-alta');

        final lista = await cargar(e, e.admin);

        expect(lista.map((i) => i.guest.name), ['Ana López', 'Beto']);
        expect(lista.first.guest.phone, '+525512345678');
        expect(lista.first.token, contains('.'));
        expect(lista.first.token, isNot(lista.last.token));
      },
    );

    test('when one guest is invalid then none is saved', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-mal');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.invitados.agregar(admin, e.evento.id!, [
          NuevoInvitado(name: 'Ana', seats: 2),
          NuevoInvitado(name: 'Beto', phone: '123', seats: 1),
        ]),
        _lanza('invalid_request'),
      );
      expect(await endpoints.invitados.listar(admin, e.evento.id!), isEmpty);
    });

    test(
      'when the guest answers by link then the planner sees the RSVP',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-rsvp');
        final lista = await cargar(e, e.admin);
        final token = lista.first.token;

        final abierta = await endpoints.rsvp.invitacion(sessionBuilder, token);
        expect(abierta.guestName, 'Ana López');
        expect(abierta.rsvp, EstadoRsvp.pendiente);

        await expectLater(
          () => endpoints.rsvp.responder(sessionBuilder, token, true, 9),
          _lanza('invalid_request'),
        );
        final tras = await endpoints.rsvp.responder(
          sessionBuilder,
          token,
          true,
          3,
        );
        expect(tras.rsvp, EstadoRsvp.confirmado);
        expect(tras.seatsConfirmed, 3);

        final panel = await endpoints.invitados.listar(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );
        expect(panel.first.guest.seatsConfirmed, 3);
      },
    );

    test('when a token is forged then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-falso');
      final lista = await cargar(e, e.admin);
      final id = lista.first.guest.id!.uuid;

      await expectLater(
        () => endpoints.rsvp.invitacion(sessionBuilder, '$id.firmafalsa'),
        _lanza('invalid_link'),
      );
      await expectLater(
        () => endpoints.rsvp.invitacion(sessionBuilder, 'basura'),
        _lanza('invalid_link'),
      );
    });

    test(
      'when the door scans then partial entries add up and reuse is flagged',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-puerta');
        final lista = await cargar(e, e.admin);
        final token = lista.first.token;
        await endpoints.rsvp.responder(sessionBuilder, token, true, 3);
        final puerta = como(sessionBuilder, e.admin);

        final primera = await endpoints.checkin.registrar(
          puerta,
          e.evento.id!,
          token,
          2,
        );
        expect(primera.status, 'parcial');
        final segunda = await endpoints.checkin.registrar(
          puerta,
          e.evento.id!,
          token,
          1,
        );
        expect(segunda.status, 'ok');
        expect(segunda.alreadyIn, 2);
        final tercera = await endpoints.checkin.registrar(
          puerta,
          e.evento.id!,
          token,
          1,
        );
        expect(tercera.status, 'ya_usado');

        final panel = await endpoints.checkin.lista(puerta, e.evento.id!);
        expect(panel.first.entered, 3);
      },
    );

    test('when another tenant or event is used then it is blocked', () async {
      final session = sessionBuilder.build();
      final a = await Escenario.sembrar(session, 'inv-a');
      final b = await Escenario.sembrar(session, 'inv-b');
      final lista = await cargar(a, a.admin);

      await expectLater(
        () => endpoints.invitados.listar(
          como(sessionBuilder, b.admin),
          a.evento.id!,
        ),
        _lanza('not_found'),
      );
      await expectLater(
        () => endpoints.checkin.registrar(
          como(sessionBuilder, b.admin),
          b.evento.id!,
          lista.first.token,
          1,
        ),
        _lanza('invalid_link'),
      );
      await expectLater(
        () => endpoints.invitados.eliminar(
          como(sessionBuilder, b.admin),
          lista.first.guest.id!,
        ),
        _lanza('not_found'),
      );
    });

    test(
      'when the client loads guests from the portal then they are scoped to its event',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'inv-portal-a');
        final b = await Escenario.sembrar(session, 'inv-portal-b');
        final linkA = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, a.admin),
          a.evento.id!,
        );
        final linkB = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, b.admin),
          b.evento.id!,
        );

        final lista = await endpoints.portal.agregarInvitados(
          sessionBuilder,
          linkA.token,
          [NuevoInvitado(name: 'Ana', seats: 2)],
        );

        expect(lista.single.guest.eventId, a.evento.id);
        expect(
          await endpoints.portal.invitados(sessionBuilder, linkB.token),
          isEmpty,
        );
        await expectLater(
          () => endpoints.portal.agregarInvitados(
            sessionBuilder,
            linkA.token,
            [],
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.portal.invitados(sessionBuilder, 'token-falso'),
          _lanza('invalid_link'),
        );
      },
    );
  });
}
