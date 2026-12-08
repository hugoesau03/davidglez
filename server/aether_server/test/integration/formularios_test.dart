import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given the quote form editor', (sessionBuilder, endpoints) {
    test(
      'when the admin builds a form then it comes back as a tree and the version grows',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'forms');
        final admin = como(sessionBuilder, e.admin);

        final form = await endpoints.formularios.crear(admin, ' Bodas ', [
          'boda',
        ]);
        final categoria = await endpoints.formularios.guardarCategoria(
          admin,
          QuoteCategory(
            tenantId: e.tenant.id!,
            formId: form.id!,
            name: 'Mesas',
          ),
        );
        final campo = await endpoints.formularios.guardarCampo(
          admin,
          QuoteField(
            tenantId: e.tenant.id!,
            categoryId: categoria.id!,
            label: 'Tipo de mesa',
            type: TipoCampo.unica,
            role: RolCampo.mesa,
          ),
        );
        final redonda = await endpoints.formularios.guardarOpcion(
          admin,
          QuoteOption(
            tenantId: e.tenant.id!,
            fieldId: campo.id!,
            name: 'Redonda',
            price: 15000,
            unit: UnidadCobro.mesa,
            capacity: 10,
            maxQuantity: 5,
          ),
        );
        // La categoría va al catálogo; la plantilla nueva la toma al elegirla.
        expect(categoria.formId, isNull);
        expect(
          (await endpoints.formularios.obtener(admin, form.id!)).categories,
          isEmpty,
        );
        await endpoints.formularios.guardarSeleccion(admin, form.id!, [
          SeleccionCampo(
            fieldId: campo.id!,
            optionIds: [redonda.id!],
            fixed: false,
          ),
        ]);

        final completo = await endpoints.formularios.obtener(admin, form.id!);

        expect(completo.form.name, 'Bodas');
        expect(completo.form.version, 5);
        final opcion = completo.categories.single.fields.single.options.single;
        expect(opcion.name, 'Redonda');
        expect(opcion.capacity, 10);
        expect(opcion.maxQuantity, isNull, reason: 'solo aplica a cantidad');
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entity.equals('quote_option'),
        );
        expect(auditoria, hasLength(1));
      },
    );

    test('when an option is edited then it updates in place', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'forms-edit');
      final admin = como(sessionBuilder, e.admin);

      final nueva = await endpoints.formularios.guardarOpcion(
        admin,
        e.opcion.copyWith(price: 40000, active: false),
      );

      expect(nueva.id, e.opcion.id);
      expect(nueva.price, 40000);
      expect(nueva.active, isFalse);
      expect(
        await QuoteOption.db.count(
          session,
          where: (t) => t.fieldId.equals(e.campo.id!),
        ),
        1,
      );
    });

    test(
      'when an option gets several photos then they are cleaned and the first is the cover',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'fotos');
        final admin = como(sessionBuilder, e.admin);

        final opcion = await endpoints.formularios.guardarOpcion(
          admin,
          e.opcion.copyWith(
            photoUrls: [
              ' https://x.mx/a.jpg ',
              '',
              'https://x.mx/b.jpg',
              'https://x.mx/a.jpg',
            ],
          ),
        );

        expect(opcion.photoUrls, ['https://x.mx/a.jpg', 'https://x.mx/b.jpg']);
        expect(opcion.photoUrl, 'https://x.mx/a.jpg');

        final sinFotos = await endpoints.formularios.guardarOpcion(
          admin,
          opcion.copyWith(photoUrls: []),
        );
        expect(sinFotos.photoUrls, isNull);
        expect(sinFotos.photoUrl, isNull);
      },
    );

    test(
      'when photos are not web links or are too many then they are rejected',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'fotos-mal');
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          () => endpoints.formularios.guardarOpcion(
            admin,
            e.opcion.copyWith(photoUrls: ['foto-sin-link.jpg']),
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.formularios.guardarOpcion(
            admin,
            e.opcion.copyWith(
              photoUrls: [for (var i = 0; i < 11; i++) 'https://x.mx/$i.jpg'],
            ),
          ),
          _lanza('invalid_request'),
        );
      },
    );

    test('when data is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'forms-bad');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.formularios.guardarOpcion(
          admin,
          e.opcion.copyWith(price: -1),
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.formularios.guardarCategoria(
          admin,
          QuoteCategory(
            tenantId: e.tenant.id!,
            formId: e.form.id!,
            name: ' ',
          ),
        ),
        _lanza('invalid_request'),
      );
      await expectLater(
        () => endpoints.formularios.guardarCampo(
          admin,
          QuoteField(
            tenantId: e.tenant.id!,
            categoryId: e.categoria.id!,
            label: 'Mesas',
            type: TipoCampo.multiple,
            role: RolCampo.mesa,
          ),
        ),
        _lanza('invalid_request'),
      );
    });

    test('when a field still has options then it cannot be deleted', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'forms-del');
      final admin = como(sessionBuilder, e.admin);

      await expectLater(
        () => endpoints.formularios.eliminarCampo(admin, e.campo.id!),
        _lanza('invalid_request'),
      );

      final vacio = await endpoints.formularios.guardarCampo(
        admin,
        QuoteField(
          tenantId: e.tenant.id!,
          categoryId: e.categoria.id!,
          label: 'Vacío',
          type: TipoCampo.unica,
        ),
      );
      await endpoints.formularios.eliminarCampo(admin, vacio.id!);
      expect(await QuoteField.db.findById(session, vacio.id!), isNull);
    });

    test('when a coordinator uses the editor then it is forbidden', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'forms-coord',
      );

      await expectLater(
        () => endpoints.formularios.listar(como(sessionBuilder, e.coordinador)),
        _lanza('forbidden'),
      );
    });

    test('when another tenant touches a form then it is not found', () async {
      final session = sessionBuilder.build();
      final a = await Escenario.sembrar(session, 'forms-a');
      final b = await Escenario.sembrar(session, 'forms-b');
      final adminB = como(sessionBuilder, b.admin);

      await expectLater(
        () => endpoints.formularios.obtener(adminB, a.form.id!),
        _lanza('not_found'),
      );
      await expectLater(
        () => endpoints.formularios.guardarOpcion(adminB, a.opcion),
        _lanza('not_found'),
      );
      // Una categoría nueva siempre va al catálogo de quien la crea, aunque
      // traiga el formulario de otro.
      final intrusa = await endpoints.formularios.guardarCategoria(
        adminB,
        QuoteCategory(
          tenantId: a.tenant.id!,
          formId: a.form.id!,
          name: 'Intrusa',
        ),
      );
      expect(intrusa.tenantId, b.tenant.id);
      expect(intrusa.formId, isNull);
      await expectLater(
        () => endpoints.formularios.seleccion(adminB, a.form.id!),
        _lanza('not_found'),
      );
      expect(await endpoints.formularios.listar(adminB), hasLength(1));
    });
  });
}
