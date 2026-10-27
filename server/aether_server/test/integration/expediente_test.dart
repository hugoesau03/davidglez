import 'dart:convert';

import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given the event file actions', (sessionBuilder, endpoints) {
    Future<Escenario> conTelefono(String sub) async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, sub);
      final cliente = await EventClient.db.findById(session, e.evento.clientId);
      await EventClient.db.updateRow(
        session,
        cliente!.copyWith(phone: '+525512345678'),
      );
      return e;
    }

    test(
      'when the admin edits the event then data, client and coordinator change',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'exp-edita');
        final admin = como(sessionBuilder, e.admin);

        final d = await endpoints.eventos.actualizar(
          admin,
          e.evento.id!,
          ' Jardín Sol ',
          150,
          'Con DJ',
          e.coordinador.id,
          ' Ana Pérez ',
          '55 9999 0000',
        );

        expect(d.place, 'Jardín Sol');
        expect(d.guests, 150);
        expect(d.coordinatorId, e.coordinador.id);
        expect(d.clientName, 'Ana Pérez');
        expect(d.clientPhone, '+525599990000');

        await expectLater(
          () => endpoints.eventos.actualizar(
            admin,
            e.evento.id!,
            null,
            0,
            null,
            null,
            'Ana',
            null,
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.eventos.actualizar(
            admin,
            e.evento.id!,
            null,
            null,
            null,
            null,
            'Ana',
            '123',
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.eventos.actualizar(
            como(sessionBuilder, e.coordinador),
            e.evento.id!,
            null,
            null,
            null,
            null,
            'Ana',
            null,
          ),
          _lanza('forbidden'),
        );
      },
    );

    test(
      'when quote is sent then the client is notified by WhatsApp with a fresh link',
      () async {
        final session = sessionBuilder.build();
        final e = await conTelefono('exp-cot');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await expectLater(
          () => endpoints.quote.enviarPorWhatsApp(admin, borrador.quote.id!),
          _lanza('invalid_transition'),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);

        await endpoints.quote.enviarPorWhatsApp(admin, borrador.quote.id!);

        final cola = await WhatsappMessage.db.find(
          session,
          where: (m) => m.template.equals('cotizacion_lista'),
        );
        expect(cola.single.toPhone, '+525512345678');
        final token = (jsonDecode(cola.single.params) as List).last
            .toString()
            .split('/mi-evento/')
            .last;
        final portal = await endpoints.portal.miEvento(sessionBuilder, token);
        expect(portal.quote, isNotNull);
      },
    );

    test(
      'when a payment is pending then the reminder is queued and paid ones are refused',
      () async {
        final session = sessionBuilder.build();
        final e = await conTelefono('exp-pago');
        final admin = como(sessionBuilder, e.admin);
        final plan = await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          500000,
          DateTime.utc(2027, 1, 10),
        );

        await endpoints.pagos.enviarRecordatorio(
          admin,
          plan.payments.single.id!,
        );

        final cola = await WhatsappMessage.db.find(
          session,
          where: (m) => m.template.equals('recordatorio_pago'),
        );
        expect(jsonDecode(cola.single.params), contains('5000.00'));
        await endpoints.pagos.registrarPago(
          admin,
          plan.payments.single.id!,
          'efectivo',
          null,
        );
        await expectLater(
          () => endpoints.pagos.enviarRecordatorio(
            admin,
            plan.payments.single.id!,
          ),
          _lanza('invalid_request'),
        );
      },
    );

    test(
      'when guests are edited and reminded then tables change and only unanswered are pinged',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'exp-inv');
        final admin = como(sessionBuilder, e.admin);
        final lista = await endpoints.invitados.agregar(admin, e.evento.id!, [
          NuevoInvitado(name: 'Ana', phone: '5512345678', seats: 2),
          NuevoInvitado(name: 'Beto', phone: '5598765432', seats: 1),
        ]);
        final ana = lista.firstWhere((i) => i.guest.name == 'Ana');

        final editada = await endpoints.invitados.actualizar(
          admin,
          ana.guest.id!,
          'Ana López',
          '5512345678',
          3,
          'Mesa 4',
        );
        expect(editada.guest.tableLabel, 'Mesa 4');
        expect(editada.guest.seatsAssigned, 3);

        expect(
          await endpoints.invitados.recordarPendientes(admin, e.evento.id!),
          0,
        );
        await endpoints.invitados.enviarInvitaciones(admin, e.evento.id!);
        await endpoints.rsvp.responder(sessionBuilder, ana.token, true, 2);
        expect(
          await endpoints.invitados.recordarPendientes(admin, e.evento.id!),
          1,
        );
        final cola = await WhatsappMessage.db.find(
          session,
          where: (m) => m.template.equals('recordatorio_invitacion'),
        );
        expect(cola.single.toPhone, '+525598765432');

        await expectLater(
          () => endpoints.invitados.actualizar(
            admin,
            ana.guest.id!,
            'Ana',
            null,
            1,
            null,
          ),
          _lanza('invalid_request'),
        );
      },
    );
  });
}
