import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/pagos/pagos_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('resumirPagos separa pagado, pendiente y vencido', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    EventPayment p(int monto, DateTime vence, {bool pagado = false}) =>
        EventPayment(
          tenantId: id,
          eventId: id,
          concept: 'x',
          amount: monto,
          dueDate: vence,
          status: pagado ? EstadoPago.pagado : EstadoPago.pendiente,
        );

    final r = resumirPagos([
      p(100000, DateTime.utc(2026, 9, 1), pagado: true),
      p(50000, DateTime.utc(2026, 10, 1)),
      p(70000, DateTime.utc(2026, 12, 1)),
    ], DateTime(2026, 10, 26));

    expect(r.planned, 220000);
    expect(r.paid, 100000);
    expect(r.pending, 120000);
    expect(r.overdue, 50000);
    expect(r.payments.first.dueDate, DateTime.utc(2026, 9, 1));
  });

  withServerpod('Given the payment plan', (sessionBuilder, endpoints) {
    test(
      'when the admin plans and registers a payment then totals, portal and audit follow',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'pagos');
        final admin = como(sessionBuilder, e.admin);

        await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          ' Anticipo ',
          500000,
          DateTime.utc(2027, 1, 10),
        );
        final plan = await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Liquidación',
          800000,
          DateTime.utc(2027, 10, 1),
        );
        expect(plan.planned, 1300000);
        expect(plan.payments.first.concept, 'Anticipo');

        final tras = await endpoints.pagos.registrarPago(
          admin,
          plan.payments.first.id!,
          'transferencia',
          null,
        );
        expect(tras.paid, 500000);
        expect(tras.pending, 800000);

        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.payments.map((p) => p.paid), [true, false]);
        expect(portal.payments.first.method, 'transferencia');
        expect(portal.payments.first.paidAt, isNotNull);
        expect(portal.payments.last.paidAt, isNull);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entity.equals('event_payment'),
        );
        expect(auditoria.map((a) => a.action).toSet(), {'create', 'paid'});
      },
    );

    test('when data is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'pagos-mal');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          ' ',
          1000,
          DateTime.utc(2027),
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          0,
          DateTime.utc(2027),
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when a payment is already registered then it cannot repeat or be deleted',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'pagos-doble',
        );
        final admin = como(sessionBuilder, e.admin);
        final plan = await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          1000,
          DateTime.utc(2027),
        );
        final id = plan.payments.single.id!;
        await endpoints.pagos.registrarPago(admin, id, 'efectivo', null);

        await expectLater(
          () => endpoints.pagos.registrarPago(admin, id, 'efectivo', null),
          _lanza('invalid_transition'),
        );
        await expectLater(
          () => endpoints.pagos.eliminar(admin, id),
          _lanza('invalid_request'),
        );
      },
    );

    test('when a pending payment is deleted then it disappears', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'pagos-del');
      final admin = como(sessionBuilder, e.admin);
      final plan = await endpoints.pagos.agregar(
        admin,
        e.evento.id!,
        'Anticipo',
        1000,
        DateTime.utc(2027),
      );

      final tras = await endpoints.pagos.eliminar(
        admin,
        plan.payments.single.id!,
      );

      expect(tras.payments, isEmpty);
      expect(tras.planned, 0);
    });

    test('when a coordinator opens payments then it is forbidden', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'pagos-coord',
      );

      await expectLater(
        () => endpoints.pagos.resumen(
          como(sessionBuilder, e.coordinador),
          e.evento.id!,
        ),
        _lanza('forbidden'),
      );
    });

    test(
      'when another tenant touches a payment then it is not found',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'pagos-a');
        final b = await Escenario.sembrar(session, 'pagos-b');
        final plan = await endpoints.pagos.agregar(
          como(sessionBuilder, a.admin),
          a.evento.id!,
          'Anticipo',
          1000,
          DateTime.utc(2027),
        );

        await expectLater(
          () => endpoints.pagos.registrarPago(
            como(sessionBuilder, b.admin),
            plan.payments.single.id!,
            'efectivo',
            null,
          ),
          _lanza('not_found'),
        );
        await expectLater(
          () => endpoints.pagos.resumen(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          _lanza('not_found'),
        );
      },
    );
  });
}
