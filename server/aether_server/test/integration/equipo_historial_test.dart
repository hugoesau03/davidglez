import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given team management and history', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when the admin manages the team then roles and access change',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'equipo-adm');
        final admin = como(sessionBuilder, e.admin);

        final lista = await endpoints.equipo.listar(admin);
        expect(
          lista.map((u) => u.email),
          containsAll([e.admin.email, e.coordinador.email]),
        );

        final nuevo = await endpoints.equipo.cambiarRol(
          admin,
          e.coordinador.id!,
          Role.adminPlaneador,
        );
        expect(nuevo.role, Role.adminPlaneador);

        await endpoints.equipo.desactivar(admin, e.coordinador.id!);
        final reactivado = await endpoints.equipo.reactivar(
          admin,
          e.coordinador.id!,
        );
        expect(reactivado.active, isTrue);
      },
    );

    test('when the role change is not allowed then it is rejected', () async {
      final session = sessionBuilder.build();
      final a = await Escenario.sembrar(session, 'equipo-a');
      final b = await Escenario.sembrar(session, 'equipo-b');
      final admin = como(sessionBuilder, a.admin);

      await expectLater(
        () => endpoints.equipo.cambiarRol(admin, a.admin.id!, Role.coordinador),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.equipo.cambiarRol(
          admin,
          a.coordinador.id!,
          Role.superAdmin,
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.equipo.cambiarRol(
          como(sessionBuilder, b.admin),
          a.coordinador.id!,
          Role.adminPlaneador,
        ),
        _lanza('not_found'),
      );
      await expectLater(
        () => endpoints.equipo.listar(como(sessionBuilder, a.coordinador)),
        _lanza('forbidden'),
      );
    });

    test(
      'when an event has activity then history lists it newest first with who did it',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'historial');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);
        await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          1000,
          DateTime.utc(2027),
        );

        final h = await endpoints.historial.delEvento(admin, e.evento.id!);

        expect(
          h.map((m) => m.entity).toSet(),
          containsAll(['quote', 'event', 'event_payment']),
        );
        expect(
          h.first.createdAt.isAfter(h.last.createdAt) ||
              h.first.createdAt == h.last.createdAt,
          isTrue,
        );
        expect(h.first.actorName, e.admin.name);

        final coord = await endpoints.historial.delEvento(
          como(sessionBuilder, e.coordinador),
          e.evento.id!,
        );
        expect(coord.map((m) => m.entity), isNot(contains('event_payment')));
      },
    );

    test(
      'when another tenant asks for the history then it is not found',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'hist-a');
        final b = await Escenario.sembrar(session, 'hist-b');

        await expectLater(
          () => endpoints.historial.delEvento(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          _lanza('not_found'),
        );
      },
    );
  });
}
