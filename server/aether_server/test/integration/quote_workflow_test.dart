import 'dart:convert';

import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the quote workflow', (sessionBuilder, endpoints) {
    test(
      'when creating quotes for an event then each one is a new draft version',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'versiones');
        final admin = como(sessionBuilder, e.admin);

        final v1 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        final v2 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 120),
        );

        expect(v1.quote.version, 1);
        expect(v2.quote.version, 2);
        expect(v1.quote.status, EstadoCotizacion.borrador);
        expect(v1.lines.single.unitPrice, Escenario.precioMenu);
        expect(v2.quote.subtotal, Escenario.precioMenu * 120);
      },
    );

    test(
      'when creating a quote then the event date comes from the event, not the request',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(
          session,
          'fecha',
          fechaEvento: DateTime.utc(2027, 11, 6), // sábado
        );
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

        final detalle = await endpoints.quote.crear(
          como(sessionBuilder, e.admin),
          e.evento.id!,
          e.solicitud(
            fecha: DateTime.utc(2027, 11, 7),
          ), // el cliente manda domingo
        );

        expect(detalle.quote.adjustments, hasLength(1));
        expect(detalle.quote.base, (Escenario.precioMenu * 100 * 1.10).round());
      },
    );

    test(
      'when sending a draft then the quote is sent and the prospect event becomes quoted',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'enviar');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );

        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);

        expect(enviada.quote.status, EstadoCotizacion.enviada);
        expect(enviada.quote.sentAt, isNotNull);
        expect(enviada.lines, hasLength(1));
        final evento = await Event.db.findById(session, e.evento.id!);
        expect(evento!.status, EstadoEvento.cotizado);
      },
    );

    test(
      'when sending then prices are frozen and the client accepts exactly what was sent',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'congelar');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );

        Future<void> cambiarPrecio(int precio) async {
          final opcion = await QuoteOption.db.findById(session, e.opcion.id!);
          await QuoteOption.db.updateRow(
            session,
            opcion!.copyWith(price: precio),
          );
        }

        await cambiarPrecio(40000);
        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);
        expect(enviada.lines.single.unitPrice, 40000);
        expect(enviada.quote.subtotal, 40000 * 100);

        await cambiarPrecio(99900);
        final aceptada = await endpoints.quote.aceptar(
          admin,
          borrador.quote.id!,
        );

        expect(aceptada.quote.status, EstadoCotizacion.aceptada);
        expect(aceptada.quote.acceptedAt, isNotNull);
        expect(aceptada.lines.single.unitPrice, 40000);
        expect(aceptada.quote.total, enviada.quote.total);

        await cambiarPrecio(12300);
        final lineas = await QuoteLine.db.find(
          session,
          where: (t) => t.quoteId.equals(borrador.quote.id!),
        );
        expect(lineas.single.unitPrice, 40000);
        await expectLater(
          () => endpoints.quote.aceptar(admin, borrador.quote.id!),
          errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when rejecting a sent quote then it becomes rejected and cannot be accepted',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'rechazar');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);

        final rechazada = await endpoints.quote.rechazar(
          admin,
          borrador.quote.id!,
        );

        expect(rechazada.quote.status, EstadoCotizacion.rechazada);
        await expectLater(
          () => endpoints.quote.aceptar(admin, borrador.quote.id!),
          errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when accepting a draft that was never sent then it is an invalid transition',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'saltar');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );

        await expectLater(
          () => endpoints.quote.aceptar(admin, borrador.quote.id!),
          errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when the guest count is out of the form range then the request is rejected',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'invitados');

        await expectLater(
          () => endpoints.quote.crear(
            como(sessionBuilder, e.admin),
            e.evento.id!,
            e.solicitud(invitados: 5),
          ),
          errorDeNegocio('invalid_request'),
        );
      },
    );

    test(
      'when a coordinator works on events then only assigned ones are allowed and costs stay hidden',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'asignados');

        final propia = await endpoints.quote.crear(
          como(sessionBuilder, e.coordinador),
          e.evento.id!,
          e.solicitud(),
        );
        expect(propia.costsHidden, isTrue);
        expect(propia.quote.estimatedCost, 0);
        expect(propia.lines.single.totalCost, 0);

        await expectLater(
          () => endpoints.quote.crear(
            como(sessionBuilder, e.otroCoordinador),
            e.evento.id!,
            e.solicitud(),
          ),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          () => endpoints.quote.enviar(
            como(sessionBuilder, e.otroCoordinador),
            propia.quote.id!,
          ),
          errorDeNegocio('forbidden'),
        );
      },
    );

    test(
      'when another tenant uses ids of this tenant then it cannot see or change anything',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'tenant-a');
        final b = await Escenario.sembrar(session, 'tenant-b');
        final cotizacionDeA = await endpoints.quote.crear(
          como(sessionBuilder, a.admin),
          a.evento.id!,
          a.solicitud(),
        );
        final adminDeB = como(sessionBuilder, b.admin);

        await expectLater(
          () => endpoints.quote.enviar(adminDeB, cotizacionDeA.quote.id!),
          errorDeNegocio('not_found'),
        );
        await expectLater(
          () => endpoints.quote.crear(adminDeB, a.evento.id!, b.solicitud()),
          errorDeNegocio('not_found'),
        );
        await expectLater(
          () => endpoints.quote.calcular(adminDeB, a.solicitud()),
          errorDeNegocio('not_found'),
        );

        final quote = await Quote.db.findById(session, cotizacionDeA.quote.id!);
        expect(quote!.status, EstadoCotizacion.borrador);
      },
    );

    test(
      'when a quote goes through its lifecycle then every change is in the audit log',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'auditoria');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);
        await endpoints.quote.aceptar(admin, borrador.quote.id!);

        final registros = await AuditLog.db.find(
          session,
          where: (t) => t.entityId.equals(borrador.quote.id!),
          orderBy: (t) => t.createdAt,
        );

        expect(registros.map((r) => r.action), [
          'create',
          'send_and_freeze',
          'status_change',
        ]);
        expect(registros.map((r) => r.actor).toSet(), {'team'});
        expect(registros.map((r) => r.userId).toSet(), {e.admin.id});
        expect(
          jsonDecode(registros[1].after!),
          containsPair('status', 'enviada'),
        );
        expect(jsonDecode(registros[2].after!), {'status': 'aceptada'});
        final eventoAuditado = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entity.equals('event') & t.entityId.equals(e.evento.id!),
        );
        expect(eventoAuditado.single.action, 'status_change');
      },
    );
  });
}
