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
  });
}
