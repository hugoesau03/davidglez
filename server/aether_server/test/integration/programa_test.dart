import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/programa/programa_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('ordenarPrograma ordena por hora y luego por alta', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    ProgramItem p(String t, int min, int seg) => ProgramItem(
      tenantId: id,
      eventId: id,
      minuteOfDay: min,
      title: t,
      createdAt: DateTime.utc(2027, 1, 1, 0, 0, seg),
    );

    final r = ordenarPrograma([
      p('baile', 22 * 60, 1),
      p('misa', 17 * 60, 2),
      p('recepción', 17 * 60, 1),
    ]);

    expect(r.map((x) => x.title), ['recepción', 'misa', 'baile']);
  });

  withServerpod('Given the day program', (sessionBuilder, endpoints) {
    test(
      'when the planner builds the program then the client sees it only while the module is on',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'prog');
        final admin = como(sessionBuilder, e.admin);
        await endpoints.programa.agregar(
          admin,
          e.evento.id!,
          20 * 60,
          ' Baile ',
          null,
        );
        final lista = await endpoints.programa.agregar(
          admin,
          e.evento.id!,
          17 * 60,
          'Ceremonia',
          'Jardín',
        );
        expect(lista.map((p) => p.title), ['Ceremonia', 'Baile']);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        var portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.program.map((p) => p.title), ['Ceremonia', 'Baile']);
        expect(portal.program.first.notes, 'Jardín');

        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.programa,
          false,
          null,
        );
        portal = await endpoints.portal.miEvento(sessionBuilder, link.token);
        expect(portal.program, isEmpty);

        final tras = await endpoints.programa.eliminar(admin, lista.first.id!);
        expect(tras.map((p) => p.title), ['Baile']);
      },
    );

    test(
      'when data is invalid or the tenant is another then it is rejected',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'prog-a');
        final b = await Escenario.sembrar(session, 'prog-b');
        final admin = como(sessionBuilder, a.admin);

        await expectLater(
          () => endpoints.programa.agregar(admin, a.evento.id!, 60, ' ', null),
          _lanza('invalid_request'),
        );
        await expectLater(
          () =>
              endpoints.programa.agregar(admin, a.evento.id!, 2000, 'x', null),
          _lanza('invalid_request'),
        );
        final lista = await endpoints.programa.agregar(
          admin,
          a.evento.id!,
          60,
          'x',
          null,
        );
        await expectLater(
          () => endpoints.programa.eliminar(
            como(sessionBuilder, b.admin),
            lista.single.id!,
          ),
          _lanza('not_found'),
        );
        await expectLater(
          () => endpoints.programa.listar(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          _lanza('not_found'),
        );
      },
    );
  });
}
