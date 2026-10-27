import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/quoting/reglas_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

PricingRule _regla({
  UuidValue? id,
  String nombre = 'Recargo sábado',
  TipoPricingRule tipo = TipoPricingRule.recargoPorcentaje,
  double? porcentaje = 0.10,
  int? fijo,
  List<int>? dias = const [DateTime.saturday],
  bool activa = true,
}) => PricingRule(
  id: id,
  tenantId: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
  name: nombre,
  type: tipo,
  percentageValue: porcentaje,
  fixedValue: fijo,
  weekdays: dias,
  active: activa,
);

void main() {
  test('validarRegla exige porcentaje, monto, días y vigencia coherentes', () {
    expect(validarRegla(_regla()), isNull);
    expect(validarRegla(_regla(nombre: ' ')), isNotNull);
    expect(validarRegla(_regla(porcentaje: 0)), isNotNull);
    expect(validarRegla(_regla(porcentaje: 1.5)), isNotNull);
    expect(
      validarRegla(
        _regla(tipo: TipoPricingRule.minimoCompra, porcentaje: null, fijo: 0),
      ),
      isNotNull,
    );
    expect(
      validarRegla(
        _regla(
          tipo: TipoPricingRule.descuentoFijo,
          porcentaje: null,
          fijo: 50000,
        ),
      ),
      isNull,
    );
    expect(validarRegla(_regla(dias: [8])), isNotNull);
  });

  withServerpod('Given pricing rules', (sessionBuilder, endpoints) {
    test(
      'when the admin saves a rule then it applies to the quote and can be edited',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'reglas');
        final admin = como(sessionBuilder, e.admin);

        final guardada = await endpoints.reglas.guardar(
          admin,
          _regla(nombre: ' Recargo sábado '),
        );
        expect(guardada.name, 'Recargo sábado');
        expect(guardada.tenantId, e.tenant.id);

        final sabado = await endpoints.quote.calcular(
          admin,
          e.solicitud(fecha: DateTime.utc(2027, 11, 6)),
        );
        expect(sabado.adjustments, hasLength(1));

        await endpoints.reglas.guardar(
          admin,
          guardada.copyWith(active: false),
        );
        final sin = await endpoints.quote.calcular(
          admin,
          e.solicitud(fecha: DateTime.utc(2027, 11, 6)),
        );
        expect(sin.adjustments, isEmpty);
        expect((await endpoints.reglas.listar(admin)).single.active, isFalse);
      },
    );

    test('when the rule is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'reglas-mal');

      await expectLater(
        () => endpoints.reglas.guardar(
          como(sessionBuilder, e.admin),
          _regla(porcentaje: 0),
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when a coordinator or another tenant touches rules then it is blocked',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'reglas-a');
        final b = await Escenario.sembrar(session, 'reglas-b');
        final regla = await endpoints.reglas.guardar(
          como(sessionBuilder, a.admin),
          _regla(),
        );

        await expectLater(
          () => endpoints.reglas.listar(como(sessionBuilder, a.coordinador)),
          _lanza('forbidden'),
        );
        await expectLater(
          () => endpoints.reglas.guardar(
            como(sessionBuilder, b.admin),
            regla.copyWith(name: 'Robada'),
          ),
          _lanza('not_found'),
        );
        expect(
          await endpoints.reglas.listar(como(sessionBuilder, b.admin)),
          isEmpty,
        );
      },
    );
  });
}
