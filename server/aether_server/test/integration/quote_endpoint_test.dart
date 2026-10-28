import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Quote endpoint calculations', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when an admin calculates then the server returns the official total with costs',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'calcular');

        final resultado = await endpoints.quote.calcular(
          como(sessionBuilder, e.admin),
          e.solicitud(),
        );

        expect(resultado.lines, hasLength(1));
        expect(resultado.subtotal, Escenario.precioMenu * 100);
        expect(resultado.iva, (Escenario.precioMenu * 100 * 0.16).round());
        expect(resultado.total, resultado.base + resultado.iva);
        expect(resultado.costsHidden, isFalse);
        expect(resultado.estimatedCost, Escenario.costoMenu * 100);
      },
    );

    test('when a coordinator calculates then costs are hidden', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'coordinador-costos',
      );

      final resultado = await endpoints.quote.calcular(
        como(sessionBuilder, e.coordinador),
        e.solicitud(),
      );

      expect(resultado.costsHidden, isTrue);
      expect(resultado.estimatedCost, 0);
      expect(resultado.lines.single.unitCost, 0);
      expect(resultado.lines.single.totalCost, 0);
      expect(resultado.total, isPositive);
    });

    test(
      'when a pricing rule applies to the day then the server adjusts the total',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'regla');
        await PricingRule.db.insertRow(
          session,
          PricingRule(
            tenantId: e.tenant.id!,
            name: 'Recargo sábado',
            type: TipoPricingRule.recargoPorcentaje,
            percentageValue: 0.10,
            weekdays: [DateTime.saturday],
          ),
        );

        final resultado = await endpoints.quote.calcular(
          como(sessionBuilder, e.admin),
          e.solicitud(fecha: DateTime.utc(2027, 11, 6)), // sábado
        );

        expect(resultado.adjustments, hasLength(1));
        expect(resultado.base, (Escenario.precioMenu * 100 * 1.10).round());
      },
    );

    test(
      'when the planner lists the event quotes then versions come newest first and other tenants are blocked',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'lista-a');
        final b = await Escenario.sembrar(session, 'lista-b');
        final admin = como(sessionBuilder, a.admin);
        await endpoints.quote.crear(admin, a.evento.id!, a.solicitud());
        await endpoints.quote.crear(
          admin,
          a.evento.id!,
          a.solicitud(invitados: 150),
        );

        final lista = await endpoints.quote.delEvento(admin, a.evento.id!);

        expect(lista.map((d) => d.quote.version), [2, 1]);
        expect(lista.first.quote.guests, 150);
        await expectLater(
          () => endpoints.quote.delEvento(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          throwsA(isA<AetherException>()),
        );
      },
    );

    test(
      'when nobody is logged in then the endpoint refuses the call',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'sin-sesion');

        await expectLater(
          () => endpoints.quote.calcular(sessionBuilder, e.solicitud()),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when the planner adds manual adjustments then a new draft version recalculates with them',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'ajustes-manuales');
        final admin = como(sessionBuilder, e.admin);
        final v1 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        await endpoints.quote.enviar(admin, v1.quote.id!);

        final v2 = await endpoints.quote.crearVersionConAjustes(
          admin,
          e.evento.id!,
          [
            QuoteResultAdjustment(name: ' Transporte ', amount: 200000),
            QuoteResultAdjustment(name: 'Cortesía', amount: -100000),
          ],
        );

        expect(v2.quote.version, 2);
        expect(v2.quote.status, EstadoCotizacion.borrador);
        expect(v2.quote.adjustments.map((a) => a.name), [
          'Transporte',
          'Cortesía',
        ]);
        expect(v2.quote.base, v1.quote.base + 100000);
        expect(v2.lines.length, v1.lines.length);

        final enviada = await endpoints.quote.enviar(admin, v2.quote.id!);
        expect(enviada.quote.total, v2.quote.total);
        expect(enviada.quote.manualAdjustments, hasLength(2));
      },
    );

    test(
      'when manual adjustments are invalid or the role is wrong then it is rejected',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'ajustes-mal',
        );
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          () => endpoints.quote.crearVersionConAjustes(admin, e.evento.id!, []),
          throwsA(isA<AetherException>()),
        );
        final v1 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        expect(v1.quote.version, 1);
        await expectLater(
          () => endpoints.quote.crearVersionConAjustes(admin, e.evento.id!, [
            QuoteResultAdjustment(name: ' ', amount: 100),
          ]),
          throwsA(isA<AetherException>()),
        );
        await expectLater(
          () => endpoints.quote.crearVersionConAjustes(admin, e.evento.id!, [
            QuoteResultAdjustment(name: 'Cero', amount: 0),
          ]),
          throwsA(isA<AetherException>()),
        );
      },
    );

    test(
      'when the client sends manual adjustments through the portal then they are ignored',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'ajustes-cliente',
        );
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );
        final sin = await endpoints.portal.calcular(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 100),
        );

        final con = await endpoints.portal.calcular(
          sessionBuilder,
          link.token,
          e
              .solicitud(invitados: 100)
              .copyWith(
                manualAdjustments: [
                  QuoteResultAdjustment(name: 'Regalo', amount: -3000000),
                ],
              ),
        );

        expect(con.total, sin.total);
        expect(con.adjustments, isEmpty);
      },
    );
  });
}
