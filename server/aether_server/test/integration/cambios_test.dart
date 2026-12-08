import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given client quote proposals', (sessionBuilder, endpoints) {
    test(
      'presupuestos totales, aceptación explícita y extras independientes',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'extras-presupuesto');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        await QuoteOption.db.updateRow(
          session,
          e.opcion.copyWith(acceptsBudget: true, requiredInQuote: true),
        );
        final key = e.opcion.id!.toString();
        final solicitud = e
            .solicitud(invitados: 100)
            .copyWith(customerBudgets: {key: 800000}, offeredAmounts: {key: 1});
        final previo = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          solicitud,
        );
        expect(previo.total, 0);
        final cambio = (await endpoints.cambios.pendientes(
          admin,
          e.evento.id!,
        )).single;
        await expectLater(
          () => endpoints.cambios.aprobar(admin, cambio.id!),
          _lanza('invalid_request'),
        );
        expect(
          await Quote.db.count(
            session,
            where: (t) => t.eventId.equals(e.evento.id!),
          ),
          0,
        );
        final oferta = await endpoints.cambios.aprobar(
          admin,
          cambio.id!,
          precios: {key: 850000},
        );
        expect(oferta.lines.single.quantity, 100);
        expect(oferta.lines.single.amount, 850000);
        expect(oferta.quote.status, EstadoCotizacion.enviada);
        final flores = UuidValue.fromString(
          '10000000-0000-4000-8000-000000000001',
        );
        final dj = UuidValue.fromString('10000000-0000-4000-8000-000000000002');
        await endpoints.portal.cambiarExtra(
          sessionBuilder,
          link.token,
          flores,
          0,
          EstadoExtra.solicitado,
          'Flores',
          '10 centros',
          800000,
        );
        expect(
          (await endpoints.cambios.extras(admin, e.evento.id!)).single.status,
          EstadoExtra.solicitado,
        );
        await endpoints.cambios.cambiarExtra(
          admin,
          e.evento.id!,
          flores,
          1,
          EstadoExtra.ofertado,
          'Flores',
          '10 centros con montaje',
          850000,
        );
        await expectLater(
          () => endpoints.portal.cambiarExtra(
            sessionBuilder,
            link.token,
            flores,
            2,
            EstadoExtra.aceptado,
            '',
            '',
            null,
          ),
          _lanza('invalid_request'),
        );
        await endpoints.portal.aceptar(
          sessionBuilder,
          link.token,
          oferta.quote.id!,
        );
        await endpoints.cambios.cambiarExtra(
          admin,
          e.evento.id!,
          dj,
          0,
          EstadoExtra.ofertado,
          'DJ',
          'Una hora',
          200000,
        );
        await expectLater(
          () => endpoints.portal.cambiarExtra(
            sessionBuilder,
            link.token,
            flores,
            1,
            EstadoExtra.aceptado,
            '',
            '',
            null,
          ),
          _lanza('invalid_request'),
        );
        await endpoints.portal.cambiarExtra(
          sessionBuilder,
          link.token,
          dj,
          1,
          EstadoExtra.aceptado,
          '',
          '',
          null,
        );
        final plan = await endpoints.pagos.generarPlanBase(admin, e.evento.id!);
        expect(plan.planned, oferta.quote.total + 200000);
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(
          portal.extras
              ?.where((e) => e.status == EstadoExtra.ofertado)
              .single
              .id,
          flores,
        );
        await endpoints.portal.cambiarExtra(
          sessionBuilder,
          link.token,
          flores,
          2,
          EstadoExtra.aceptado,
          '',
          '',
          null,
        );
        await expectLater(
          () => endpoints.portal.cambiarExtra(
            sessionBuilder,
            link.token,
            flores,
            2,
            EstadoExtra.aceptado,
            '',
            '',
            null,
          ),
          _lanza('invalid_request'),
        );
        final resumen = await endpoints.pagos.resumen(admin, e.evento.id!);
        expect(resumen.planned, plan.planned + 850000);
        expect(resumen.payments.length, plan.payments.length + 1);
      },
    );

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
      'the client can revise the base selection while the planner is reviewing it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cambio-por-categoria');
        // Segunda categoría con su producto (en la misma plantilla).
        final mobiliario = await QuoteCategory.db.insertRow(
          session,
          QuoteCategory(
            tenantId: e.tenant.id!,
            formId: e.form.id!,
            name: 'Mobiliario',
          ),
        );
        final sillas = await QuoteField.db.insertRow(
          session,
          QuoteField(
            tenantId: e.tenant.id!,
            categoryId: mobiliario.id!,
            label: 'Sillas',
            type: TipoCampo.unica,
          ),
        );
        final tiffany = await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: e.tenant.id!,
            fieldId: sillas.id!,
            name: 'Tiffany',
            price: 5000,
            unit: UnidadCobro.invitado,
          ),
        );
        final res = await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: e.tenant.id!,
            fieldId: e.campo.id!,
            name: 'Res',
            price: 50000,
            unit: UnidadCobro.invitado,
          ),
        );
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        // Primero manda solo el banquete (pollo, 100 invitados).
        final primero = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud(invitados: 100),
        );
        expect(primero.lockedCategoryIds, isEmpty);
        expect(
          primero.proposal?.singleAnswers[e.campo.id.toString()],
          e.opcion.id,
        );

        // Luego intenta cambiar el menú a res, otros invitados, y agrega sillas.
        final segundo = await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e
              .solicitud(invitados: 150)
              .copyWith(
                selectedCategoryIds: [mobiliario.id!],
                singleAnswers: {
                  e.campo.id!.toString(): res.id!,
                  sillas.id!.toString(): tiffany.id!,
                },
              ),
        );

        expect(segundo.description, contains('150 invitados'));
        expect(segundo.description, isNot(contains('Pollo')));
        expect(segundo.description, contains('Tiffany'));
        expect(segundo.lockedCategoryIds, isEmpty);
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.pendingChange?.total, segundo.total);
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

        // Solo la confirmación del cliente acepta el precio final.
        expect(detalle.quote.status, EstadoCotizacion.enviada);
        expect(detalle.quote.acceptedAt, isNull);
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

        // En el panel cada versión trae las fotos de lo elegido.
        await QuoteOption.db.updateRow(
          session,
          e.opcion.copyWith(photoUrl: 'https://fotos.test/pollo.jpg'),
        );
        final versiones = await endpoints.quote.delEvento(admin, e.evento.id!);
        expect(versiones.single.optionPhotos, {
          e.opcion.id.toString(): ['https://fotos.test/pollo.jpg'],
        });
        // El cliente también ve las fotos de su cotización.
        final enPortal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(enPortal.quote?.optionPhotos, {
          e.opcion.id.toString(): ['https://fotos.test/pollo.jpg'],
        });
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
