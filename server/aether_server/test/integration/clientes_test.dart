import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the client list', (sessionBuilder, endpoints) {
    test(
      'when an admin lists clients then they see their tenant clients with event counts',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'clientes');
        await EventClient.db.insertRow(
          session,
          EventClient(
            tenantId: e.tenant.id!,
            name: 'Bruno Díaz',
            phone: '5512345678',
          ),
        );
        await Escenario.sembrar(session, 'clientes-otro');

        final lista = await endpoints.clientes.listar(
          como(sessionBuilder, e.admin),
          null,
        );

        expect(lista.map((c) => c.name), ['Ana López', 'Bruno Díaz']);
        final ana = lista.first;
        expect(ana.eventCount, 1);
        expect(ana.nextEventType, 'boda');
        expect(lista.last.eventCount, 0);
        expect(lista.last.nextEventDate, isNull);
      },
    );

    test(
      'when searching then it matches name, phone or email ignoring case',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'buscar');
        await EventClient.db.insertRow(
          session,
          EventClient(
            tenantId: e.tenant.id!,
            name: 'Bruno Díaz',
            phone: '5512345678',
            email: 'bruno@correo.mx',
          ),
        );
        final admin = como(sessionBuilder, e.admin);

        expect(
          (await endpoints.clientes.listar(admin, 'ana')).map((c) => c.name),
          ['Ana López'],
        );
        expect(
          (await endpoints.clientes.listar(admin, '1234')).map((c) => c.name),
          ['Bruno Díaz'],
        );
        expect(
          (await endpoints.clientes.listar(admin, 'BRUNO@')).map((c) => c.name),
          ['Bruno Díaz'],
        );
        expect(await endpoints.clientes.listar(admin, '%'), isEmpty);
      },
    );

    test(
      'when a coordinator lists clients then only clients of assigned events appear',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'clientes-coord');
        await EventClient.db.insertRow(
          session,
          EventClient(tenantId: e.tenant.id!, name: 'Sin evento'),
        );

        final propios = await endpoints.clientes.listar(
          como(sessionBuilder, e.coordinador),
          null,
        );
        final ajenos = await endpoints.clientes.listar(
          como(sessionBuilder, e.otroCoordinador),
          null,
        );

        expect(propios.map((c) => c.name), ['Ana López']);
        expect(ajenos, isEmpty);
      },
    );
  });

  withServerpod('Given a client profile', (sessionBuilder, endpoints) {
    test(
      'when an admin opens it then they see contact, events and appointments',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perfil');
        await Appointment.db.insertRow(
          session,
          Appointment(
            tenantId: e.tenant.id!,
            eventId: e.evento.id,
            type: TipoCita.degustacion,
            title: 'Menú',
            startsAt: DateTime.utc(2026, 12, 1, 18),
          ),
        );

        final perfil = await endpoints.clientes.detalle(
          como(sessionBuilder, e.admin),
          e.evento.clientId,
        );

        expect(perfil.name, 'Ana López');
        expect(perfil.events.map((x) => x.id), [e.evento.id]);
        expect(perfil.events.single.quotedTotal, isNull);
        expect(perfil.appointments.single.title, 'Menú');
      },
    );

    test(
      'when another tenant or an unassigned coordinator opens it then it is not found',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perfil-aislado');
        final otro = await Escenario.sembrar(session, 'perfil-otro');

        await expectLater(
          endpoints.clientes.detalle(
            como(sessionBuilder, otro.admin),
            e.evento.clientId,
          ),
          throwsA(isA<AetherException>()),
        );
        await expectLater(
          endpoints.clientes.detalle(
            como(sessionBuilder, e.otroCoordinador),
            e.evento.clientId,
          ),
          throwsA(isA<AetherException>()),
        );
        final propio = await endpoints.clientes.detalle(
          como(sessionBuilder, e.coordinador),
          e.evento.clientId,
        );
        expect(propio.name, 'Ana López');
      },
    );

    test(
      'when an admin edits it then contact data is normalized and audited',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perfil-editar');

        final perfil = await endpoints.clientes.actualizar(
          como(sessionBuilder, e.admin),
          e.evento.clientId,
          '  Ana López Ruiz ',
          '55 1234 5678',
          'ana@correo.mx',
        );

        expect(perfil.name, 'Ana López Ruiz');
        expect(perfil.phone, '+525512345678');
        expect(perfil.email, 'ana@correo.mx');
        final log = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entity.equals('client') & t.entityId.equals(e.evento.clientId),
        );
        expect(log, hasLength(1));
      },
    );

    test(
      'when the data is invalid or a coordinator edits then it is rejected',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perfil-invalido');
        final admin = como(sessionBuilder, e.admin);
        final id = e.evento.clientId;

        for (final datos in [
          (' ', null, null),
          ('Ana', '123', null),
          ('Ana', null, 'sin-arroba'),
        ]) {
          await expectLater(
            endpoints.clientes.actualizar(
              admin,
              id,
              datos.$1,
              datos.$2,
              datos.$3,
            ),
            throwsA(isA<AetherException>()),
          );
        }
        await expectLater(
          endpoints.clientes.actualizar(
            como(sessionBuilder, e.coordinador),
            id,
            'Otra',
            null,
            null,
          ),
          throwsA(anything),
        );
      },
    );
  });
}
