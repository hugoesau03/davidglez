import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given event announcements', (sessionBuilder, endpoints) {
    test(
      'when the planner publishes an announcement then the client sees it newest first',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'avisos');
        final admin = como(sessionBuilder, e.admin);

        await endpoints.avisos.crear(
          admin,
          e.evento.id!,
          ' Prueba de menú ',
          'Será el 5 de noviembre.',
        );
        await endpoints.avisos.crear(
          admin,
          e.evento.id!,
          'Pago pendiente',
          'Recuerda tu segundo pago.',
        );
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );

        expect(portal.announcements.map((a) => a.title), [
          'Pago pendiente',
          'Prueba de menú',
        ]);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entity.equals('announcement'),
        );
        expect(auditoria, hasLength(2));
      },
    );

    test('when title or message are empty then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'avisos-vacio');

      expect(
        () => endpoints.avisos.crear(
          como(sessionBuilder, e.admin),
          e.evento.id!,
          '  ',
          'Mensaje',
        ),
        throwsA(
          isA<AetherException>().having(
            (x) => x.code,
            'code',
            'invalid_request',
          ),
        ),
      );
    });

    test(
      'when a coordinator posts on an unassigned event then it is forbidden',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'avisos-ajeno',
        );

        expect(
          () => endpoints.avisos.crear(
            como(sessionBuilder, e.otroCoordinador),
            e.evento.id!,
            'Hola',
            'Mensaje',
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'forbidden'),
          ),
        );
      },
    );

    test('when an announcement is deleted then it disappears', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'avisos-borrar');
      final admin = como(sessionBuilder, e.admin);
      final aviso = await endpoints.avisos.crear(
        admin,
        e.evento.id!,
        'Hola',
        'Mensaje',
      );

      await endpoints.avisos.eliminar(admin, aviso.id!);

      expect(await endpoints.avisos.listar(admin, e.evento.id!), isEmpty);
    });

    test(
      'when another tenant lists or deletes an announcement then it is not found',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'avisos-a');
        final b = await Escenario.sembrar(session, 'avisos-b');
        final aviso = await endpoints.avisos.crear(
          como(sessionBuilder, a.admin),
          a.evento.id!,
          'Hola',
          'Mensaje',
        );

        await expectLater(
          () => endpoints.avisos.eliminar(
            como(sessionBuilder, b.admin),
            aviso.id!,
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'not_found'),
          ),
        );
        await expectLater(
          () => endpoints.avisos.listar(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          throwsA(
            isA<AetherException>().having((x) => x.code, 'code', 'not_found'),
          ),
        );
      },
    );
  });
}
