import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/modulos/modulos.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test(
    'ModulosDelEvento: sin fila está activo; con cierre pasa a solo lectura',
    () {
      final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
      final ahora = DateTime.utc(2027, 5, 10);
      final m = ModulosDelEvento([
        EventModule(
          tenantId: id,
          eventId: id,
          module: ModuloPortal.pagos,
          active: false,
        ),
        EventModule(
          tenantId: id,
          eventId: id,
          module: ModuloPortal.invitados,
          closesAt: DateTime.utc(2027, 5, 1),
        ),
      ], ahora);

      expect(m.activo(ModuloPortal.cotizador), isTrue);
      expect(m.activo(ModuloPortal.pagos), isFalse);
      expect(m.soloLectura(ModuloPortal.invitados), isTrue);
      expect(m.editable(ModuloPortal.invitados), isFalse);
      expect(m.editable(ModuloPortal.avisos), isTrue);
      expect(
        m
            .paraPortal()
            .firstWhere((x) => x.module == ModuloPortal.invitados)
            .readOnly,
        isTrue,
      );
    },
  );

  withServerpod('Given portal modules', (sessionBuilder, endpoints) {
    test('when no module is saved then all six are active', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'mod-def');

      final lista = await endpoints.modulos.listar(
        como(sessionBuilder, e.admin),
        e.evento.id!,
      );

      expect(lista, hasLength(ModuloPortal.values.length));
      expect(lista.every((m) => m.active && m.closesAt == null), isTrue);
    });

    test(
      'when the planner turns off payments and announcements then the portal hides them',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'mod-oculta');
        final admin = como(sessionBuilder, e.admin);
        await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          1000,
          DateTime.utc(2027),
        );
        await endpoints.avisos.crear(admin, e.evento.id!, 'Hola', 'Cuerpo');
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        var portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.payments, hasLength(1));
        expect(portal.announcements, hasLength(1));

        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.pagos,
          false,
          null,
        );
        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.avisos,
          false,
          null,
        );

        portal = await endpoints.portal.miEvento(sessionBuilder, link.token);
        expect(portal.payments, isEmpty);
        expect(portal.announcements, isEmpty);
        expect(
          portal.modules
              .firstWhere((m) => m.module == ModuloPortal.pagos)
              .active,
          isFalse,
        );
      },
    );

    test(
      'when the guests module is off or closed then the client cannot use it',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'mod-invitados',
        );
        await aceptarCotizacion(sessionBuilder, endpoints, e);
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        await endpoints.portal.agregarInvitados(sessionBuilder, link.token, [
          NuevoInvitado(name: 'Ana', seats: 1),
        ]);

        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.invitados,
          true,
          DateTime.utc(2020),
        );
        expect(
          (await endpoints.portal.invitados(sessionBuilder, link.token)),
          hasLength(1),
        );
        await expectLater(
          () => endpoints.portal.agregarInvitados(sessionBuilder, link.token, [
            NuevoInvitado(name: 'Beto', seats: 1),
          ]),
          _lanza('module_closed'),
        );

        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.invitados,
          false,
          null,
        );
        await expectLater(
          () => endpoints.portal.invitados(sessionBuilder, link.token),
          _lanza('module_off'),
        );
      },
    );

    test(
      'when the quote module is off then the client cannot propose',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'mod-cot');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        await endpoints.modulos.guardar(
          admin,
          e.evento.id!,
          ModuloPortal.cotizador,
          false,
          null,
        );

        await expectLater(
          () => endpoints.portal.enviarCambio(
            sessionBuilder,
            link.token,
            e.solicitud(),
          ),
          _lanza('module_off'),
        );
        await expectLater(
          () => endpoints.portal.calcular(
            sessionBuilder,
            link.token,
            e.solicitud(),
          ),
          _lanza('module_off'),
        );
      },
    );

    test(
      'when another tenant or an unassigned coordinator edits modules then it is blocked',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'mod-a');
        final b = await Escenario.sembrar(session, 'mod-b');

        await expectLater(
          () => endpoints.modulos.guardar(
            como(sessionBuilder, b.admin),
            a.evento.id!,
            ModuloPortal.pagos,
            false,
            null,
          ),
          _lanza('not_found'),
        );
        await expectLater(
          () => endpoints.modulos.listar(
            como(sessionBuilder, a.otroCoordinador),
            a.evento.id!,
          ),
          _lanza('forbidden'),
        );
      },
    );
  });
}
