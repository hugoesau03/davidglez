import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the event list', (sessionBuilder, endpoints) {
    test(
      'when an admin lists events then they see their tenant events sorted by date with the client name',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'lista');
        await Event.db.insertRow(
          session,
          Event(
            tenantId: e.tenant.id!,
            clientId: e.evento.clientId,
            type: 'xv_anos',
            date: DateTime.utc(2027, 3, 1),
          ),
        );
        await Escenario.sembrar(session, 'otro-tenant');

        final eventos = await endpoints.eventos.listar(
          como(sessionBuilder, e.admin),
        );

        expect(eventos.map((x) => x.type), ['xv_anos', 'boda']);
        expect(eventos.first.clientName, 'Ana López');
      },
    );

    test(
      'when a coordinator lists events then only assigned ones appear',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'lista-coord',
        );

        final propios = await endpoints.eventos.listar(
          como(sessionBuilder, e.coordinador),
        );
        final ajenos = await endpoints.eventos.listar(
          como(sessionBuilder, e.otroCoordinador),
        );

        expect(propios.map((x) => x.id), [e.evento.id]);
        expect(ajenos, isEmpty);
      },
    );
    test(
      'when an admin creates an event then the client and event are saved in their tenant with an audit entry',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'crear');

        final creado = await endpoints.eventos.crear(
          como(sessionBuilder, e.admin),
          NuevoEvento(
            clientName: ' Luis Pérez ',
            clientPhone: '+525512345678',
            type: 'bautizo',
            date: DateTime(2027, 5, 8, 15),
            status: EstadoEvento.cotizado,
          ),
        );

        expect(creado.clientName, 'Luis Pérez');
        expect(creado.date, DateTime.utc(2027, 5, 8));
        final evento = await Event.db.findById(session, creado.id);
        expect(evento!.tenantId, e.tenant.id);
        expect(evento.status, EstadoEvento.cotizado);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entityId.equals(creado.id) & t.action.equals('create'),
        );
        expect(auditoria, hasLength(1));
      },
    );

    test(
      'when a coordinator creates an event then it is forbidden',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'crear-coord',
        );

        expect(
          () => endpoints.eventos.crear(
            como(sessionBuilder, e.coordinador),
            NuevoEvento(
              clientName: 'Luis',
              type: 'boda',
              date: DateTime.utc(2027, 5, 8),
              status: EstadoEvento.prospecto,
            ),
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'forbidden'),
          ),
        );
      },
    );

    test(
      'when the initial stage is not allowed then the request is rejected',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'crear-etapa',
        );

        expect(
          () => endpoints.eventos.crear(
            como(sessionBuilder, e.admin),
            NuevoEvento(
              clientName: 'Luis',
              type: 'boda',
              date: DateTime.utc(2027, 5, 8),
              status: EstadoEvento.realizado,
            ),
          ),
          throwsA(
            isA<AetherException>().having(
              (x) => x.code,
              'code',
              'invalid_request',
            ),
          ),
        );
      },
    );
    test(
      'when an admin opens an event then they get the client and coordinator data',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'detalle');

        final detalle = await endpoints.eventos.detalle(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        expect(detalle.id, e.evento.id);
        expect(detalle.clientName, 'Ana López');
        expect(detalle.coordinatorName, e.coordinador.name);
      },
    );

    test(
      'when a coordinator opens an unassigned event then it is forbidden',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'detalle-ajeno',
        );

        expect(
          () => endpoints.eventos.detalle(
            como(sessionBuilder, e.otroCoordinador),
            e.evento.id!,
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'forbidden'),
          ),
        );
      },
    );

    test(
      'when an admin opens an event from another tenant then it is not found',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'detalle-a');
        final otro = await Escenario.sembrar(session, 'detalle-b');

        expect(
          () => endpoints.eventos.detalle(
            como(sessionBuilder, e.admin),
            otro.evento.id!,
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'not_found'),
          ),
        );
      },
    );
    test(
      'when the event moves to the next stage then it is saved and audited',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'etapa');

        final detalle = await endpoints.eventos.cambiarEtapa(
          como(sessionBuilder, e.admin),
          e.evento.id!,
          EstadoEvento.confirmado,
          null,
        );

        expect(detalle.status, EstadoEvento.confirmado);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entityId.equals(e.evento.id!) &
              t.action.equals('status_change'),
        );
        expect(auditoria, hasLength(1));
      },
    );

    test(
      'when the stage change is not allowed then it is rejected',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'etapa-invalida',
        );

        expect(
          () => endpoints.eventos.cambiarEtapa(
            como(sessionBuilder, e.admin),
            e.evento.id!,
            EstadoEvento.realizado,
            null,
          ),
          throwsA(
            isA<AetherException>().having(
              (x) => x.code,
              'code',
              'invalid_transition',
            ),
          ),
        );
      },
    );

    test(
      'when an event is marked lost without a reason then it is rejected',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'etapa-perdido',
        );

        expect(
          () => endpoints.eventos.cambiarEtapa(
            como(sessionBuilder, e.admin),
            e.evento.id!,
            EstadoEvento.perdido,
            ' ',
          ),
          throwsA(
            isA<AetherException>().having(
              (x) => x.code,
              'code',
              'invalid_request',
            ),
          ),
        );
      },
    );

    test(
      'when listing then admin sees quoted and paid totals and the coordinator does not',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'lista-montos');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);
        final plan = await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          100000,
          DateTime.utc(2027),
        );
        await endpoints.pagos.registrarPago(
          admin,
          plan.payments.single.id!,
          'efectivo',
          null,
        );

        final fila = (await endpoints.eventos.listar(admin)).single;
        expect(fila.quotedTotal, enviada.quote.total);
        expect(fila.paidAmount, 100000);
        expect(fila.coordinatorName, isNotNull);

        final coord = (await endpoints.eventos.listar(
          como(sessionBuilder, e.coordinador),
        )).single;
        expect(coord.quotedTotal, isNull);
        expect(coord.paidAmount, isNull);
      },
    );
  });
}
