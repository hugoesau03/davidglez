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
}
