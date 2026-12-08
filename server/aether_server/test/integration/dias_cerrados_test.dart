import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the agenda closed days', (sessionBuilder, endpoints) {
    final dia = DateTime.utc(2030, 5, 4);
    final mayo = (DateTime.utc(2030, 5, 1), DateTime.utc(2030, 5, 31));

    test(
      'when the admin closes a day twice then it stays one day with the last note and is audited',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cerrar');
        final admin = como(sessionBuilder, e.admin);

        await endpoints.diasCerrados.cerrar(admin, dia, 'Vacaciones');
        await endpoints.diasCerrados.cerrar(admin, dia, '  Boda grande ');

        final lista = await endpoints.diasCerrados.listar(
          admin,
          mayo.$1,
          mayo.$2,
        );
        expect(lista.map((c) => c.date), [dia]);
        expect(lista.single.note, 'Boda grande');
        final log = await AuditLog.db.find(
          session,
          where: (t) =>
              t.tenantId.equals(e.tenant.id!) & t.entity.equals('closed_day'),
        );
        expect(log.map((l) => l.action), containsAll(['close', 'update']));
      },
    );

    test('when the admin reopens a day then it disappears', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'abrir');
      final admin = como(sessionBuilder, e.admin);

      await endpoints.diasCerrados.cerrar(admin, dia, null);
      await endpoints.diasCerrados.abrir(admin, dia);
      await endpoints.diasCerrados.abrir(admin, dia);

      expect(
        await endpoints.diasCerrados.listar(admin, mayo.$1, mayo.$2),
        isEmpty,
      );
    });

    test(
      'when a coordinator tries to close or open then it is rejected but they can see them',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cerrar-coord');
        final coord = como(sessionBuilder, e.coordinador);
        await endpoints.diasCerrados.cerrar(
          como(sessionBuilder, e.admin),
          dia,
          null,
        );

        await expectLater(
          endpoints.diasCerrados.cerrar(
            coord,
            dia.add(const Duration(days: 1)),
            null,
          ),
          throwsA(anything),
        );
        await expectLater(
          endpoints.diasCerrados.abrir(coord, dia),
          throwsA(anything),
        );
        expect(
          (await endpoints.diasCerrados.listar(
            coord,
            mayo.$1,
            mayo.$2,
          )).map((c) => c.date),
          [dia],
        );
      },
    );

    test('when another tenant lists days then it never sees ours', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'cerrar-uno');
      final otro = await Escenario.sembrar(session, 'cerrar-otro');
      await endpoints.diasCerrados.cerrar(
        como(sessionBuilder, e.admin),
        dia,
        'Privado',
      );

      expect(
        await endpoints.diasCerrados.listar(
          como(sessionBuilder, otro.admin),
          mayo.$1,
          mayo.$2,
        ),
        isEmpty,
      );
      // Abrir desde otro tenant no toca nuestro día.
      await endpoints.diasCerrados.abrir(como(sessionBuilder, otro.admin), dia);
      expect(
        await endpoints.diasCerrados.listar(
          como(sessionBuilder, e.admin),
          mayo.$1,
          mayo.$2,
        ),
        hasLength(1),
      );
    });
  });
}
