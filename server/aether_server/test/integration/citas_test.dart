import 'dart:convert';

import 'package:aether_server/src/agenda/citas_endpoint.dart';
import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('citasChocan detecta traslapes del mismo responsable', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    final otro = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');
    Appointment c(
      DateTime inicio, {
      int min = 60,
      UuidValue? quien,
      EstadoCita estado = EstadoCita.pendiente,
    }) => Appointment(
      tenantId: id,
      responsibleUserId: quien ?? id,
      type: TipoCita.junta,
      title: 'x',
      startsAt: inicio,
      durationMinutes: min,
      status: estado,
    );

    final base = c(DateTime.utc(2027, 1, 1, 10));
    expect(citasChocan(base, c(DateTime.utc(2027, 1, 1, 10, 30))), isTrue);
    expect(citasChocan(base, c(DateTime.utc(2027, 1, 1, 11))), isFalse);
    expect(
      citasChocan(base, c(DateTime.utc(2027, 1, 1, 10, 30), quien: otro)),
      isFalse,
    );
    expect(
      citasChocan(
        base,
        c(DateTime.utc(2027, 1, 1, 10, 30), estado: EstadoCita.cancelada),
      ),
      isFalse,
    );
  });

  test('necesitaRecordatorio solo dentro de 24 h y una vez', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    final ahora = DateTime.utc(2027, 1, 1, 12);
    Appointment c(
      Duration en, {
      DateTime? enviado,
      EstadoCita e = EstadoCita.pendiente,
    }) => Appointment(
      tenantId: id,
      type: TipoCita.junta,
      title: 'x',
      startsAt: ahora.add(en),
      reminderSentAt: enviado,
      status: e,
    );
    expect(necesitaRecordatorio(c(const Duration(hours: 5)), ahora), isTrue);
    expect(necesitaRecordatorio(c(const Duration(hours: 30)), ahora), isFalse);
    expect(necesitaRecordatorio(c(const Duration(hours: -1)), ahora), isFalse);
    expect(
      necesitaRecordatorio(c(const Duration(hours: 5), enviado: ahora), ahora),
      isFalse,
    );
    expect(
      necesitaRecordatorio(
        c(const Duration(hours: 5), e: EstadoCita.cancelada),
        ahora,
      ),
      isFalse,
    );
  });

  withServerpod('Given the appointments agenda', (sessionBuilder, endpoints) {
    final lunes = DateTime.utc(2027, 3, 1, 16);

    test(
      'when the admin schedules then it lists, confirms and audits',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'citas');
        final admin = como(sessionBuilder, e.admin);

        final cita = await endpoints.citas.crear(
          admin,
          TipoCita.degustacion,
          ' Degustación de menú ',
          lunes,
          90,
          'Salón Aurora',
          e.evento.id,
          null,
        );
        expect(cita.title, 'Degustación de menú');
        expect(cita.responsibleUserId, e.admin.id);

        final lista = await endpoints.citas.listar(
          admin,
          DateTime.utc(2027, 3, 1),
          DateTime.utc(2027, 3, 2),
        );
        expect(lista.single.appointment.id, cita.id);

        final tras = await endpoints.citas.cambiarEstado(
          admin,
          cita.id!,
          EstadoCita.confirmada,
        );
        expect(tras.status, EstadoCita.confirmada);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entity.equals('appointment'),
        );
        expect(auditoria.map((a) => a.action).toSet(), {
          'create',
          'status_change',
        });
      },
    );

    test('when it overlaps for the same person then it conflicts', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'citas-choque');
      final admin = como(sessionBuilder, e.admin);
      Future<Appointment> agendar(DateTime inicio) => endpoints.citas.crear(
        admin,
        TipoCita.junta,
        'Junta',
        inicio,
        60,
        null,
        null,
        null,
      );
      final primera = await agendar(lunes);

      await expectLater(
        () => agendar(lunes.add(const Duration(minutes: 30))),
        _lanza('conflict'),
      );
      await endpoints.citas.cambiarEstado(
        admin,
        primera.id!,
        EstadoCita.cancelada,
      );
      await agendar(lunes.add(const Duration(minutes: 30)));
    });

    test('when data is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'citas-mal');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.citas.crear(
          admin,
          TipoCita.junta,
          ' ',
          lunes,
          60,
          null,
          null,
          null,
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.citas.crear(
          admin,
          TipoCita.junta,
          'Junta',
          lunes,
          5,
          null,
          null,
          null,
        ),
        _lanza('invalid_request'),
      );
    });

    test('when a coordinator lists then only their own show up', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'citas-coord');
      await endpoints.citas.crear(
        como(sessionBuilder, e.admin),
        TipoCita.visita,
        'Del admin',
        lunes,
        60,
        null,
        null,
        null,
      );
      await endpoints.citas.crear(
        como(sessionBuilder, e.coordinador),
        TipoCita.prueba,
        'Mía',
        lunes,
        60,
        null,
        e.evento.id,
        null,
      );

      final lista = await endpoints.citas.listar(
        como(sessionBuilder, e.coordinador),
        DateTime.utc(2027, 3, 1),
        DateTime.utc(2027, 3, 2),
      );

      expect(lista.map((c) => c.appointment.title), ['Mía']);
    });

    test(
      'when another tenant touches an appointment then it is not found',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'citas-a');
        final b = await Escenario.sembrar(session, 'citas-b');
        final cita = await endpoints.citas.crear(
          como(sessionBuilder, a.admin),
          TipoCita.junta,
          'Junta',
          lunes,
          60,
          null,
          null,
          null,
        );

        await expectLater(
          () =>
              endpoints.citas.eliminar(como(sessionBuilder, b.admin), cita.id!),
          _lanza('not_found'),
        );
        expect(
          await endpoints.citas.listar(
            como(sessionBuilder, b.admin),
            DateTime.utc(2027, 3, 1),
            DateTime.utc(2027, 3, 2),
          ),
          isEmpty,
        );
      },
    );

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
      'when an appointment is tied to an event then the client gets the WhatsApp and names show',
      () async {
        final session = sessionBuilder.build();
        final e = await conTelefono('cita-wa');
        final admin = como(sessionBuilder, e.admin);

        final cita = await endpoints.citas.crear(
          admin,
          TipoCita.degustacion,
          'Menú',
          DateTime.utc(2027, 3, 1, 18),
          60,
          'Salón',
          e.evento.id,
          null,
        );

        expect(cita.confirmation, ConfirmacionCita.enviada);
        final cola = await WhatsappMessage.db.find(
          session,
          where: (m) => m.template.equals('cita_confirmacion'),
        );
        expect(cola.single.toPhone, '+525512345678');
        expect(jsonDecode(cola.single.params), contains('01/03/2027 12:00'));
        final info = (await endpoints.citas.listar(
          admin,
          DateTime.utc(2027, 3, 1),
          DateTime.utc(2027, 3, 2),
        )).single;
        expect(info.clientName, isNotNull);
        expect(info.responsibleName, e.admin.name);
        expect(info.eventType, 'boda');
      },
    );

    test(
      'when rescheduling then it moves, notifies again and rejects clashes',
      () async {
        final session = sessionBuilder.build();
        final e = await conTelefono('cita-mover');
        final admin = como(sessionBuilder, e.admin);
        final a = await endpoints.citas.crear(
          admin,
          TipoCita.visita,
          'A',
          DateTime.utc(2027, 3, 1, 18),
          60,
          null,
          e.evento.id,
          null,
        );
        await endpoints.citas.crear(
          admin,
          TipoCita.junta,
          'B',
          DateTime.utc(2027, 3, 1, 20),
          60,
          null,
          null,
          null,
        );

        final movida = await endpoints.citas.reagendar(
          admin,
          a.id!,
          DateTime.utc(2027, 3, 2, 18),
          90,
          'Otro lugar',
        );
        expect(movida.startsAt, DateTime.utc(2027, 3, 2, 18));
        expect(movida.place, 'Otro lugar');
        expect(
          await WhatsappMessage.db.count(
            session,
            where: (m) => m.template.equals('cita_confirmacion'),
          ),
          2,
        );
        await expectLater(
          () => endpoints.citas.reagendar(
            admin,
            a.id!,
            DateTime.utc(2027, 3, 1, 20, 30),
            60,
            null,
          ),
          _lanza('conflict'),
        );
      },
    );

    test('when resending without a client phone then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'cita-sin-tel');
      final admin = como(sessionBuilder, e.admin);
      final c = await endpoints.citas.crear(
        admin,
        TipoCita.visita,
        'A',
        DateTime.utc(2027, 3, 1, 18),
        60,
        null,
        null,
        null,
      );

      await expectLater(
        () => endpoints.citas.reenviarConfirmacion(admin, c.id!),
        _lanza('invalid_request'),
      );
    });

    test(
      'when it is within 24 hours then the reminder goes out once',
      () async {
        final session = sessionBuilder.build();
        final e = await conTelefono('cita-recordar');
        final admin = como(sessionBuilder, e.admin);
        final ahora = DateTime.now().toUtc();
        await endpoints.citas.crear(
          admin,
          TipoCita.prueba,
          'Pronto',
          ahora.add(const Duration(hours: 10)),
          60,
          null,
          e.evento.id,
          null,
        );
        await endpoints.citas.crear(
          admin,
          TipoCita.prueba,
          'Lejos',
          ahora.add(const Duration(days: 5)),
          60,
          null,
          e.evento.id,
          null,
        );

        expect(await enviarRecordatoriosDeCitas(session, ahora), 1);
        expect(await enviarRecordatoriosDeCitas(session, ahora), 0);
        final cola = await WhatsappMessage.db.find(
          session,
          where: (m) => m.template.equals('cita_recordatorio'),
        );
        expect(cola, hasLength(1));
      },
    );
  });
}
