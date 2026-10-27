import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/rentabilidad/rentabilidad_endpoint.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('calcularMargen usa costos reales y si no hay, el estimado', () {
    final estimado = calcularMargen(
      ingreso: 1000000,
      costosRegistrados: [],
      costoEstimado: 400000,
    );
    expect(estimado.costIsReal, isFalse);
    expect(estimado.margin, 600000);
    expect(estimado.marginPercent, 60);

    final real = calcularMargen(
      ingreso: 1000000,
      costosRegistrados: [300000, 250000],
      costoEstimado: 400000,
    );
    expect(real.costIsReal, isTrue);
    expect(real.cost, 550000);
    expect(real.margin, 450000);

    expect(
      calcularMargen(
        ingreso: 0,
        costosRegistrados: [100],
        costoEstimado: 0,
      ).marginPercent,
      0,
    );
  });

  withServerpod('Given profitability', (sessionBuilder, endpoints) {
    Future<void> aceptarCotizacion(Escenario e) async {
      final admin = como(sessionBuilder, e.admin);
      final borrador = await endpoints.quote.crear(
        admin,
        e.evento.id!,
        e.solicitud(invitados: 100),
      );
      await endpoints.quote.enviar(admin, borrador.quote.id!);
      await endpoints.quote.aceptar(admin, borrador.quote.id!);
    }

    test(
      'when the quote is accepted then the report estimates and later uses real costs',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'rent');
        final admin = como(sessionBuilder, e.admin);
        await aceptarCotizacion(e);

        var fila = (await endpoints.rentabilidad.reporte(admin)).single;
        expect(fila.income, Escenario.precioMenu * 100);
        expect(fila.cost, Escenario.costoMenu * 100);
        expect(fila.costIsReal, isFalse);

        final tras = await endpoints.rentabilidad.agregarCosto(
          admin,
          e.evento.id!,
          'Banquetes Luna',
          ' Comida ',
          'Banquete',
          1000000,
        );
        expect(tras.costs.single.concept, 'Comida');
        expect(tras.costIsReal, isTrue);
        expect(tras.cost, 1000000);

        fila = (await endpoints.rentabilidad.reporte(admin)).single;
        expect(fila.costIsReal, isTrue);
        expect(fila.margin, fila.income - 1000000);

        final pagado = await endpoints.rentabilidad.marcarCostoPagado(
          admin,
          tras.costs.single.id!,
          true,
        );
        expect(pagado.costs.single.paid, isTrue);
        final sin = await endpoints.rentabilidad.eliminarCosto(
          admin,
          tras.costs.single.id!,
        );
        expect(sin.costs, isEmpty);
        expect(sin.costIsReal, isFalse);
      },
    );

    test('when data is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'rent-mal');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.rentabilidad.agregarCosto(
          admin,
          e.evento.id!,
          null,
          ' ',
          null,
          100,
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.rentabilidad.agregarCosto(
          admin,
          e.evento.id!,
          null,
          'Flores',
          null,
          0,
        ),
        _lanza('invalid_request'),
      );
    });

    test('when a coordinator asks then it is forbidden', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'rent-coord');
      final coord = como(sessionBuilder, e.coordinador);

      await expectLater(
        () => endpoints.rentabilidad.reporte(coord),
        _lanza('forbidden'),
      );
      await expectLater(
        () => endpoints.rentabilidad.costos(coord, e.evento.id!),
        _lanza('forbidden'),
      );
    });

    test(
      'when another tenant asks then it sees nothing and cannot touch costs',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'rent-a');
        final b = await Escenario.sembrar(session, 'rent-b');
        await aceptarCotizacion(a);
        final costo = await endpoints.rentabilidad.agregarCosto(
          como(sessionBuilder, a.admin),
          a.evento.id!,
          null,
          'Flores',
          null,
          5000,
        );

        expect(
          await endpoints.rentabilidad.reporte(como(sessionBuilder, b.admin)),
          isEmpty,
        );
        await expectLater(
          () => endpoints.rentabilidad.eliminarCosto(
            como(sessionBuilder, b.admin),
            costo.costs.single.id!,
          ),
          _lanza('not_found'),
        );
        await expectLater(
          () => endpoints.rentabilidad.costos(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          _lanza('not_found'),
        );
      },
    );

    test('when quotes are accepted then profit is split by category', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'rent-cat');
      final admin = como(sessionBuilder, e.admin);
      await aceptarCotizacion(e);

      final cats = await endpoints.rentabilidad.porCategoria(admin);

      expect(cats.single.name, e.categoria.name);
      expect(cats.single.income, Escenario.precioMenu * 100);
      expect(cats.single.cost, Escenario.costoMenu * 100);
      await expectLater(
        () => endpoints.rentabilidad.porCategoria(
          como(sessionBuilder, e.coordinador),
        ),
        _lanza('forbidden'),
      );
      expect(
        await endpoints.rentabilidad.porCategoria(
          como(
            sessionBuilder,
            (await Escenario.sembrar(session, 'rent-cat-otro')).admin,
          ),
        ),
        isEmpty,
      );
    });
  });
}
