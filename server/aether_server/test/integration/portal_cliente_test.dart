import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given the client portal experience', (
    sessionBuilder,
    endpoints,
  ) {
    Future<(Escenario, String)> conLink(String sub) async {
      final e = await Escenario.sembrar(sessionBuilder.build(), sub);
      final link = await endpoints.equipo.generarLinkPortal(
        como(sessionBuilder, e.admin),
        e.evento.id!,
      );
      return (e, link.token);
    }

    test(
      'when the planner posts notices then they are unread until the client opens them',
      () async {
        final (e, token) = await conLink('pc-avisos');
        final admin = como(sessionBuilder, e.admin);
        await endpoints.avisos.crear(admin, e.evento.id!, 'Hola', 'Cuerpo');

        var portal = await endpoints.portal.miEvento(sessionBuilder, token);
        expect(portal.announcements.single.unread, isTrue);

        await endpoints.portal.marcarAvisosLeidos(sessionBuilder, token);

        portal = await endpoints.portal.miEvento(sessionBuilder, token);
        expect(portal.announcements.single.unread, isFalse);
      },
    );

    test(
      'when there is an upcoming appointment then the client sees it and can confirm or ask to reschedule',
      () async {
        final session = sessionBuilder.build();
        final (e, token) = await conLink('pc-cita');
        final admin = como(sessionBuilder, e.admin);
        final cita = await endpoints.citas.crear(
          admin,
          TipoCita.degustacion,
          'Menú',
          DateTime.now().toUtc().add(const Duration(days: 3)),
          60,
          'Salón',
          e.evento.id,
          null,
        );

        var portal = await endpoints.portal.miEvento(sessionBuilder, token);
        expect(portal.nextAppointment?.id, cita.id);
        // Su agenda trae todas sus citas, por fecha.
        expect(portal.appointments?.map((c) => c.id), [cita.id]);
        expect(portal.appointments?.single.durationMinutes, 60);

        final pedida = await endpoints.portal.responderCita(
          sessionBuilder,
          token,
          cita.id!,
          false,
        );
        expect(pedida.confirmation, ConfirmacionCita.reagendar);
        final confirmada = await endpoints.portal.responderCita(
          sessionBuilder,
          token,
          cita.id!,
          true,
        );
        expect(confirmada.confirmation, ConfirmacionCita.confirmada);
        expect(
          (await Appointment.db.findById(session, cita.id!))!.status,
          EstadoCita.confirmada,
        );

        final (otro, tokenOtro) = await conLink('pc-cita-otro');
        expect(otro.evento.id, isNot(e.evento.id));
        await expectLater(
          () => endpoints.portal.responderCita(
            sessionBuilder,
            tokenOtro,
            cita.id!,
            true,
          ),
          _lanza('not_found'),
        );
      },
    );

    test(
      'when the quote is sent but the event is not confirmed then a deposit hint shows',
      () async {
        final (e, token) = await conLink('pc-anticipo');
        final admin = como(sessionBuilder, e.admin);
        expect(
          (await endpoints.portal.miEvento(sessionBuilder, token)).depositHint,
          isNull,
        );
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);

        final portal = await endpoints.portal.miEvento(sessionBuilder, token);

        expect(portal.depositHint, (enviada.quote.total * 0.30).round());
        expect(portal.guestsQuota, 100);
      },
    );

    test(
      'when the client manages guests then quota and duplicates are enforced',
      () async {
        final (e, token) = await conLink('pc-cupo');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);

        // Sin cotización aceptada, Invitados no está habilitado.
        await expectLater(
          () => endpoints.portal.agregarInvitados(sessionBuilder, token, [
            NuevoInvitado(name: 'Ana', seats: 1),
          ]),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'forbidden'),
          ),
        );
        expect(
          (await endpoints.portal.miEvento(
            sessionBuilder,
            token,
          )).guestsEnabled,
          isFalse,
        );
        await endpoints.quote.aceptar(admin, borrador.quote.id!);
        expect(
          (await endpoints.portal.miEvento(
            sessionBuilder,
            token,
          )).guestsEnabled,
          isTrue,
        );

        final lista = await endpoints.portal.agregarInvitados(
          sessionBuilder,
          token,
          [
            NuevoInvitado(name: 'Ana', phone: '5512345678', seats: 50),
          ],
        );
        expect(lista.single.guest.seatsAssigned, 50);

        await expectLater(
          () => endpoints.portal.agregarInvitados(sessionBuilder, token, [
            NuevoInvitado(name: 'Beto', seats: 50),
            NuevoInvitado(name: 'Extra', seats: 1),
          ]),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.portal.agregarInvitados(sessionBuilder, token, [
            NuevoInvitado(name: 'Copia', phone: '55 1234 5678', seats: 1),
          ]),
          _lanza('invalid_request'),
        );

        final editada = await endpoints.portal.actualizarInvitado(
          sessionBuilder,
          token,
          lista.single.guest.id!,
          'Ana López',
          '5512345678',
          40,
          'Mesa 2',
        );
        expect(editada.single.guest.tableLabel, 'Mesa 2');
        expect(
          await endpoints.portal.enviarInvitaciones(sessionBuilder, token),
          1,
        );
        expect(
          await endpoints.portal.recordarPendientes(sessionBuilder, token),
          1,
        );
        final tras = await endpoints.portal.eliminarInvitado(
          sessionBuilder,
          token,
          lista.single.guest.id!,
        );
        expect(tras, isEmpty);
      },
    );

    test(
      'when a guest opens the invitation then it carries the table and the program',
      () async {
        final (e, token) = await conLink('pc-invitacion');
        await aceptarCotizacion(sessionBuilder, endpoints, e);
        final admin = como(sessionBuilder, e.admin);
        await endpoints.programa.agregar(
          admin,
          e.evento.id!,
          17 * 60,
          'Ceremonia',
          null,
        );
        final lista = await endpoints.portal.agregarInvitados(
          sessionBuilder,
          token,
          [NuevoInvitado(name: 'Ana', seats: 2, tableLabel: '4')],
        );

        final i = await endpoints.rsvp.invitacion(
          sessionBuilder,
          lista.single.token,
        );

        expect(i.tableLabel, '4');
        expect(i.program.single.title, 'Ceremonia');
      },
    );

    test(
      'when the client personalizes the invitation then guests see it and bad links are rejected',
      () async {
        final (e, token) = await conLink('pc-personaliza');
        await aceptarCotizacion(sessionBuilder, endpoints, e);
        final lista = await endpoints.portal.agregarInvitados(
          sessionBuilder,
          token,
          [NuevoInvitado(name: 'Ana', seats: 2)],
        );

        await endpoints.portal.personalizarInvitacion(
          sessionBuilder,
          token,
          ' ¡Los esperamos! ',
          'Formal',
          [
            'https://mesaderegalos.com/ana-y-luis',
          ],
        );

        final i = await endpoints.rsvp.invitacion(
          sessionBuilder,
          lista.single.token,
        );
        expect(i.message, '¡Los esperamos!');
        expect(i.dressCode, 'Formal');
        expect(i.giftLinks, ['https://mesaderegalos.com/ana-y-luis']);
        final portal = await endpoints.portal.miEvento(sessionBuilder, token);
        expect(portal.inviteDressCode, 'Formal');

        for (final malo in [
          'javascript:alert(1)',
          'file:///etc/passwd',
          'ftp://x.mx',
          'sin esquema',
        ]) {
          await expectLater(
            () => endpoints.portal.personalizarInvitacion(
              sessionBuilder,
              token,
              null,
              null,
              [malo],
            ),
            _lanza('invalid_request'),
          );
        }
        await expectLater(
          () => endpoints.portal.personalizarInvitacion(
            sessionBuilder,
            token,
            'x' * 501,
            null,
            const [],
          ),
          _lanza('invalid_request'),
        );
        expect(e.evento.id, isNotNull);
      },
    );
  });
}
