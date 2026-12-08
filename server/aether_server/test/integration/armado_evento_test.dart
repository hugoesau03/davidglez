import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given the quote set up for one event', (
    sessionBuilder,
    endpoints,
  ) {
    Future<(Escenario, QuoteOption)> preparar(
      Session session,
      String sub,
    ) async {
      final e = await Escenario.sembrar(session, sub);
      // Segundo producto en el mismo grupo (Menú).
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
      // El evento usa la plantilla del escenario.
      await Event.db.updateRow(
        session,
        e.evento.copyWith(quoteFormId: e.form.id),
      );
      return (e, res);
    }

    QuoteCalculationRequest solicitud(Escenario e, {UuidValue? elegida}) =>
        QuoteCalculationRequest(
          formId: e.form.id!,
          eventId: e.evento.id,
          eventDate: DateTime.utc(2027, 3, 3),
          eventType: 'boda',
          guests: 100,
          selectedCategoryIds: [e.categoria.id!],
          singleAnswers: {e.campo.id!.toString(): ?elegida},
          multipleAnswers: const {},
          quantityAnswers: const {},
        );

    test(
      'when the event was not changed then it follows its template',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-plantilla');
        final armado = await endpoints.quote.armadoDelEvento(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );
        expect(armado.usesTemplate, isTrue);
        expect(armado.formId, e.form.id);
        expect(armado.items.single.optionIds, [e.opcion.id, res.id]);
      },
    );

    test(
      'when the planner fixes a product with a special price then the event quotes it that way and the portal too',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-fijo');
        final admin = como(sessionBuilder, e.admin);

        final armado = await endpoints.quote.guardarArmadoDelEvento(
          admin,
          e.evento.id!,
          [
            SeleccionCampo(
              fieldId: e.campo.id!,
              optionIds: [res.id!],
              fixed: true,
              prices: {res.id!.toString(): 45000},
            ),
          ],
        );
        expect(armado.usesTemplate, isFalse);

        // Pidiendo pollo: va la res fija con su precio especial.
        final r = await endpoints.quote.calcular(
          admin,
          solicitud(e, elegida: e.opcion.id),
        );
        expect(r.lines.single.optionName, 'Res');
        expect(r.lines.single.unitPrice, 45000);

        // La plantilla no cambió.
        final plantilla = await endpoints.formularios.seleccion(
          admin,
          e.form.id!,
        );
        expect(plantilla.single.optionIds, [e.opcion.id, res.id]);

        // El cliente ve lo armado para su evento.
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final formulario = await endpoints.portal.formulario(
          sessionBuilder,
          link.token,
        );
        final campo = formulario.categories.single.fields.single;
        expect(campo.options.map((o) => o.name), ['Res']);
        expect(campo.options.single.price, 45000);
        expect(campo.fixedSingle, res.id);
        expect(campo.options.single.cost, 0);

        // Volver a la plantilla descarta lo armado.
        final otraVez = await endpoints.quote.usarPlantilla(
          admin,
          e.evento.id!,
        );
        expect(otraVez.usesTemplate, isTrue);
      },
    );

    test(
      'when a user does not see money then prices are hidden and kept',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-dinero');
        final admin = como(sessionBuilder, e.admin);
        await endpoints.quote.guardarArmadoDelEvento(admin, e.evento.id!, [
          SeleccionCampo(
            fieldId: e.campo.id!,
            optionIds: [e.opcion.id!, res.id!],
            fixed: false,
            prices: {res.id!.toString(): 45000},
          ),
        ]);

        // El coordinador asignado (sin dinero, con enviar cotizaciones).
        final coordinador = como(sessionBuilder, e.coordinador);
        final catalogo = await endpoints.quote.catalogoDelEvento(
          coordinador,
          e.evento.id!,
        );
        final opciones = catalogo
            .expand((c) => c.fields)
            .expand(
              (f) => f.options,
            );
        expect(opciones.every((o) => o.price == 0 && o.cost == 0), isTrue);
        final visto = await endpoints.quote.armadoDelEvento(
          coordinador,
          e.evento.id!,
        );
        expect(visto.items.single.prices, isNull);

        // Guarda quitando el pollo sin mandar precios: el especial sigue.
        await endpoints.quote.guardarArmadoDelEvento(
          coordinador,
          e.evento.id!,
          [
            SeleccionCampo(
              fieldId: e.campo.id!,
              optionIds: [res.id!],
              fixed: false,
            ),
          ],
        );
        final delAdmin = await endpoints.quote.armadoDelEvento(
          admin,
          e.evento.id!,
        );
        expect(delAdmin.items.single.prices, {res.id!.toString(): 45000});
      },
    );

    test(
      'when the event belongs to another planner then it is not found',
      () async {
        final session = sessionBuilder.build();
        final (a, _) = await preparar(session, 'armado-a');
        final (b, _) = await preparar(session, 'armado-b');
        await expectLater(
          endpoints.quote.armadoDelEvento(
            como(sessionBuilder, b.admin),
            a.evento.id!,
          ),
          _lanza('not_found'),
        );
      },
    );

    test(
      'when the event has no template then it is quoted with what was set up for it',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-sin-plantilla');
        await Event.db.updateRow(
          session,
          (await Event.db.findById(
            session,
            e.evento.id!,
          ))!.copyWith(quoteFormId: null),
        );
        final admin = como(sessionBuilder, e.admin);

        final vacio = await endpoints.quote.armadoDelEvento(
          admin,
          e.evento.id!,
        );
        expect(vacio.formId, isNull);
        expect(vacio.items, isEmpty);

        await endpoints.quote.guardarArmadoDelEvento(admin, e.evento.id!, [
          SeleccionCampo(
            fieldId: e.campo.id!,
            optionIds: [res.id!],
            fixed: true,
          ),
        ]);
        final r = await endpoints.quote.calcular(
          admin,
          QuoteCalculationRequest(
            eventId: e.evento.id,
            eventDate: DateTime.utc(2027, 3, 3),
            eventType: 'boda',
            guests: 100,
            selectedCategoryIds: const [],
            singleAnswers: const {},
            multipleAnswers: const {},
            quantityAnswers: const {},
          ),
        );
        expect(r.lines.single.optionName, 'Res');

        // Y se guarda como versión sin plantilla.
        final version = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          QuoteCalculationRequest(
            eventDate: DateTime.utc(2027, 3, 3),
            eventType: 'boda',
            guests: 100,
            selectedCategoryIds: const [],
            singleAnswers: const {},
            multipleAnswers: const {},
            quantityAnswers: const {},
          ),
        );
        expect(version.quote.formId, isNull);
        expect(version.quote.total, greaterThan(0));
      },
    );

    test(
      'when a template is imported then its products are copied and can be edited',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-importar');
        await Event.db.updateRow(
          session,
          (await Event.db.findById(
            session,
            e.evento.id!,
          ))!.copyWith(quoteFormId: null),
        );
        final admin = como(sessionBuilder, e.admin);
        final plantillas = await endpoints.quote.plantillasDelEvento(
          admin,
          e.evento.id!,
        );
        expect(plantillas.map((p) => p.id), contains(e.form.id));

        final armado = await endpoints.quote.importarPlantilla(
          admin,
          e.evento.id!,
          e.form.id!,
        );
        expect(armado.formId, e.form.id);
        expect(armado.usesTemplate, isFalse);
        expect(armado.items.single.optionIds, [e.opcion.id, res.id]);
      },
    );

    test(
      'when the event has its own guest range then quotes must stay inside it',
      () async {
        final session = sessionBuilder.build();
        final (e, res) = await preparar(session, 'armado-rango');
        await Event.db.updateRow(
          session,
          (await Event.db.findById(
            session,
            e.evento.id!,
          ))!.copyWith(quoteFormId: null),
        );
        final admin = como(sessionBuilder, e.admin);

        final base = await endpoints.quote.armadoDelEvento(
          admin,
          e.evento.id!,
        );
        expect((base.guestsMin, base.guestsMax), (1, 5000));
        expect(base.customGuests, isFalse);

        await expectLater(
          endpoints.quote.guardarInvitadosDelEvento(
            admin,
            e.evento.id!,
            300,
            100,
          ),
          _lanza('invalid_request'),
        );
        final propio = await endpoints.quote.guardarInvitadosDelEvento(
          admin,
          e.evento.id!,
          50,
          150,
        );
        expect((propio.guestsMin, propio.guestsMax), (50, 150));
        expect(propio.customGuests, isTrue);

        await endpoints.quote.guardarArmadoDelEvento(admin, e.evento.id!, [
          SeleccionCampo(
            fieldId: e.campo.id!,
            optionIds: [res.id!],
            fixed: true,
          ),
        ]);
        QuoteCalculationRequest con(int invitados) => QuoteCalculationRequest(
          eventId: e.evento.id,
          eventDate: DateTime.utc(2027, 3, 3),
          eventType: 'boda',
          guests: invitados,
          selectedCategoryIds: const [],
          singleAnswers: const {},
          multipleAnswers: const {},
          quantityAnswers: const {},
        );
        await expectLater(
          endpoints.quote.calcular(admin, con(200)),
          _lanza('invalid_request'),
        );
        final ok = await endpoints.quote.calcular(admin, con(120));
        expect(ok.subtotal, 50000 * 120);

        // El cliente ve el mismo rango en su portal.
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final formulario = await endpoints.portal.formulario(
          sessionBuilder,
          link.token,
        );
        expect(
          (formulario.form.guestsMin, formulario.form.guestsMax),
          (
            50,
            150,
          ),
        );

        // Importar una plantilla toma su rango.
        final importado = await endpoints.quote.importarPlantilla(
          admin,
          e.evento.id!,
          e.form.id!,
        );
        expect(importado.customGuests, isFalse);
        expect(importado.guestsMin, e.form.guestsMin);
      },
    );

    test('when a special price is negative then it is refused', () async {
      final session = sessionBuilder.build();
      final (e, res) = await preparar(session, 'armado-negativo');
      await expectLater(
        endpoints.quote.guardarArmadoDelEvento(
          como(sessionBuilder, e.admin),
          e.evento.id!,
          [
            SeleccionCampo(
              fieldId: e.campo.id!,
              optionIds: [res.id!],
              fixed: false,
              prices: {res.id!.toString(): -1},
            ),
          ],
        ),
        _lanza('invalid_request'),
      );
    });
  });
}
