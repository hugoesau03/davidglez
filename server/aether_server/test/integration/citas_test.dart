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
        expect(lista.single.id, cita.id);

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

      expect(lista.map((c) => c.title), ['Mía']);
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
  });
}
