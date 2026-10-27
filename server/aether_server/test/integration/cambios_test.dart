import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given client quote proposals', (sessionBuilder, endpoints) {
    test(
      'when the client proposes then the server recalculates the total and the planner sees it pending',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cambio');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        final enviado = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 100),
        );

        // 100 invitados × $350, sin recargos ni IVA configurados.
        expect(enviado.total, greaterThan(0));
        expect(enviado.description, contains('100 invitados'));
        expect(enviado.description, contains('Pollo'));
        final pendientes = await endpoints.cambios.pendientes(
          admin,
          e.evento.id!,
        );
        expect(pendientes.single.total, enviado.total);
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.pendingChange?.total, enviado.total);
      },
    );

    test(
      'when the client proposes again then the old one is replaced',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cambio-doble');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 100),
        );
        final segundo = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 150),
        );

        final pendientes = await endpoints.cambios.pendientes(
          admin,
          e.evento.id!,
        );
        expect(pendientes, hasLength(1));
        expect(pendientes.single.total, segundo.total);
        expect(
          await QuoteChangeRequest.db.count(
            session,
            where: (t) => t.status.equals(EstadoCambio.reemplazado),
          ),
          1,
        );
      },
    );

    test(
      'when the planner approves then a new quote version is sent with frozen prices',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cambio-aprobar');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final propuesta = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 100),
        );
        final cambio = (await endpoints.cambios.pendientes(
          admin,
          e.evento.id!,
        )).single;

        final detalle = await endpoints.cambios.aprobar(admin, cambio.id!);

        expect(detalle.quote.status, EstadoCotizacion.enviada);
        expect(detalle.quote.total, propuesta.total);
        expect(detalle.quote.version, 1);
        final cerrado = await QuoteChangeRequest.db.findById(
          session,
          cambio.id!,
        );
        expect(cerrado!.status, EstadoCambio.aprobado);
        expect(cerrado.quoteId, detalle.quote.id);
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.pendingChange, isNull);
        expect(portal.quote?.quote.total, propuesta.total);
      },
    );

    test('when the planner rejects then nothing is created', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'cambio-rechazar');
      final admin = como(sessionBuilder, e.admin);
      final link = await endpoints.equipo.generarLinkPortal(
        admin,
        e.evento.id!,
      );
      await endpoints.portal.enviarCambio(
        sessionBuilder,
        link.token,
        e.solicitud(),
      );
      final cambio = (await endpoints.cambios.pendientes(
        admin,
        e.evento.id!,
      )).single;

      await endpoints.cambios.rechazar(admin, cambio.id!);

      expect(await endpoints.cambios.pendientes(admin, e.evento.id!), isEmpty);
      expect(await Quote.db.count(session), 0);
      await expectLater(
        () => endpoints.cambios.aprobar(admin, cambio.id!),
        _lanza('invalid_transition'),
      );
    });

    test('when nothing is chosen then the proposal is rejected', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'cambio-vacio',
      );
      final link = await endpoints.equipo.generarLinkPortal(
        como(sessionBuilder, e.admin),
        e.evento.id!,
      );

      await expectLater(
        () => endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud().copyWith(selectedCategoryIds: []),
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when another tenant or an unassigned coordinator resolves it then it is blocked',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'cambio-a');
        final b = await Escenario.sembrar(session, 'cambio-b');
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, a.admin),
          a.evento.id!,
        );
        await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          a.solicitud(),
        );
        final cambio = (await endpoints.cambios.pendientes(
          como(sessionBuilder, a.admin),
          a.evento.id!,
        )).single;

        await expectLater(
          () => endpoints.cambios.aprobar(
            como(sessionBuilder, b.admin),
            cambio.id!,
          ),
          _lanza('not_found'),
        );
        await expectLater(
          () => endpoints.cambios.rechazar(
            como(sessionBuilder, a.otroCoordinador),
            cambio.id!,
          ),
          _lanza('forbidden'),
        );
      },
    );
  });
}
