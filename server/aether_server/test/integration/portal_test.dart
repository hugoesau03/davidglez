import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the client portal', (sessionBuilder, endpoints) {
    test(
      'when the planner shares a link then only a hash of the token is stored',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'link');

        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        expect(link.token.length, greaterThanOrEqualTo(43));
        expect(link.expiresAt.isAfter(e.evento.date), isTrue);
        final evento = await Event.db.findById(session, e.evento.id!);
        expect(evento!.portalTokenHash, isNotNull);
        expect(evento.portalTokenHash, isNot(contains(link.token)));
      },
    );

    test(
      'when the client opens the link then they see their event and the sent quote without costs',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'ver');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        final antes = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(antes.tenantName, e.tenant.name);
        expect(antes.quote, isNull);
        expect(antes.announcements, isEmpty);

        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        expect(
          (await endpoints.portal.miEvento(sessionBuilder, link.token)).quote,
          isNull,
        );

        await endpoints.quote.enviar(admin, borrador.quote.id!);
        final despues = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );

        expect(despues.quote!.quote.id, borrador.quote.id);
        expect(despues.quote!.costsHidden, isTrue);
        expect(despues.quote!.quote.estimatedCost, 0);
        expect(despues.quote!.lines.single.unitCost, 0);
        expect(despues.quote!.quote.total, isPositive);
        final aviso = despues.announcements.single;
        expect(aviso.title, 'Nueva cotización');
        expect(aviso.body, contains('versión ${borrador.quote.version}'));
        expect(aviso.unread, isTrue);
        await endpoints.portal.marcarAvisosLeidos(sessionBuilder, link.token);
        final leido = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(leido.announcements.single.unread, isFalse);
      },
    );

    test(
      'when the client accepts in the portal then the quote is accepted and audited as the client',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'aceptar');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);

        final aceptada = await endpoints.portal.aceptar(
          sessionBuilder,
          link.token,
          borrador.quote.id!,
        );

        expect(aceptada.quote.status, EstadoCotizacion.aceptada);
        expect(aceptada.costsHidden, isTrue);
        final registros = await AuditLog.db.find(
          session,
          where: (t) => t.entityId.equals(borrador.quote.id!),
          orderBy: (t) => t.createdAt,
        );
        expect(registros.last.action, 'status_change');
        expect(registros.last.actor, 'client');
        expect(registros.last.userId, isNull);
      },
    );

    test(
      'when the client calculates live then costs are hidden and the event date is enforced',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'portal-calcular',
        );
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        final resultado = await endpoints.portal.calcular(
          sessionBuilder,
          link.token,
          e.solicitud(fecha: DateTime.utc(2030, 1, 1)),
        );

        expect(resultado.costsHidden, isTrue);
        expect(resultado.estimatedCost, 0);
        expect(resultado.subtotal, Escenario.precioMenu * 100);
      },
    );

    test(
      'when a new link is generated or the link expired then the old one stops working',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'revocar');
        final admin = como(sessionBuilder, e.admin);
        final viejo = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final nuevo = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );

        await expectLater(
          () => endpoints.portal.miEvento(sessionBuilder, viejo.token),
          errorDeNegocio('invalid_link'),
        );
        expect(
          (await endpoints.portal.miEvento(
            sessionBuilder,
            nuevo.token,
          )).eventId,
          e.evento.id,
        );

        final evento = await Event.db.findById(session, e.evento.id!);
        await Event.db.updateRow(
          session,
          evento!.copyWith(
            portalTokenExpiresAt: DateTime.now().toUtc().subtract(
              const Duration(days: 1),
            ),
          ),
        );
        await expectLater(
          () => endpoints.portal.miEvento(sessionBuilder, nuevo.token),
          errorDeNegocio('invalid_link'),
        );
        await expectLater(
          () => endpoints.portal.miEvento(sessionBuilder, 'inventado'),
          errorDeNegocio('invalid_link'),
        );
      },
    );

    test(
      'when a link is used on a quote of another event then it is not found',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'evento-a');
        final b = await Escenario.sembrar(session, 'evento-b');
        final linkDeA = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, a.admin),
          a.evento.id!,
        );
        final adminB = como(sessionBuilder, b.admin);
        final cotizacionDeB = await endpoints.quote.crear(
          adminB,
          b.evento.id!,
          b.solicitud(),
        );
        await endpoints.quote.enviar(adminB, cotizacionDeB.quote.id!);

        await expectLater(
          () => endpoints.portal.aceptar(
            sessionBuilder,
            linkDeA.token,
            cotizacionDeB.quote.id!,
          ),
          errorDeNegocio('not_found'),
        );
        final quote = await Quote.db.findById(session, cotizacionDeB.quote.id!);
        expect(quote!.status, EstadoCotizacion.enviada);
      },
    );

    test(
      'when the client asks for the form then they only get active options without costs',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'form-cliente');
        await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: e.tenant.id!,
            fieldId: e.campo.id!,
            name: 'Descontinuado',
            price: 10000,
            cost: 5000,
            unit: UnidadCobro.invitado,
            active: false,
          ),
        );
        await QuoteCategory.db.insertRow(
          session,
          QuoteCategory(
            tenantId: e.tenant.id!,
            formId: e.form.id!,
            name: 'Oculta',
            active: false,
          ),
        );
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        final f = await endpoints.portal.formulario(
          sessionBuilder,
          link.token,
        );

        expect(f.categories.map((c) => c.category.name), ['Banquete']);
        final opciones = f.categories.single.fields.single.options;
        expect(opciones.map((o) => o.name), ['Pollo']);
        expect(opciones.single.price, Escenario.precioMenu);
        expect(opciones.single.cost, 0);
      },
    );

    test(
      'when the event has no template then the portal opens empty',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'sin-form');
        await Event.db.updateRow(
          session,
          e.evento.copyWith(quoteFormId: null),
        );
        final link = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );

        // La plantilla solo facilita importar: sin ella no hay nada que
        // elegir hasta que el planeador arme la cotización del evento.
        final formulario = await endpoints.portal.formulario(
          sessionBuilder,
          link.token,
        );
        expect(formulario.categories, isEmpty);
        expect(formulario.form.id, isNull);
      },
    );
  });
}
