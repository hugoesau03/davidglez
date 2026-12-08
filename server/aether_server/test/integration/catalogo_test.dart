import 'package:serverpod/serverpod.dart';
import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

QuoteCalculationRequest _solicitud(
  UuidValue formId, {
  List<UuidValue> categorias = const [],
  Map<String, UuidValue> unicas = const {},
}) => QuoteCalculationRequest(
  formId: formId,
  eventDate: DateTime.utc(2027, 3, 3),
  eventType: 'boda',
  guests: 100,
  selectedCategoryIds: categorias,
  singleAnswers: unicas,
  multipleAnswers: const {},
  quantityAnswers: const {},
);

void main() {
  withServerpod('Given the planner catalog', (sessionBuilder, endpoints) {
    test(
      'when a form is from before the catalog then its template takes all its products and the client chooses',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cat-legado');
        final admin = como(sessionBuilder, e.admin);

        final seleccion = await endpoints.formularios.seleccion(
          admin,
          e.form.id!,
        );
        expect(seleccion.single.fieldId, e.campo.id);
        expect(seleccion.single.optionIds, [e.opcion.id]);
        expect(seleccion.single.fixed, isFalse);

        final catalogo = await endpoints.formularios.catalogo(admin);
        expect(catalogo.single.category.name, 'Banquete');
      },
    );

    test(
      'when a template has a fixed product then it is always quoted and the client cannot change it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cat-fijo');
        final admin = como(sessionBuilder, e.admin);

        // Categoría nueva del catálogo, sin formulario.
        final mobiliario = await endpoints.formularios.guardarCategoria(
          admin,
          QuoteCategory(tenantId: e.tenant.id!, name: 'Mobiliario'),
        );
        expect(mobiliario.formId, isNull);
        final sillas = await endpoints.formularios.guardarCampo(
          admin,
          QuoteField(
            tenantId: e.tenant.id!,
            categoryId: mobiliario.id!,
            label: 'Sillas',
            type: TipoCampo.unica,
          ),
        );
        QuoteOption opcion(String nombre, int precio) => QuoteOption(
          tenantId: e.tenant.id!,
          fieldId: sillas.id!,
          name: nombre,
          price: precio,
          unit: UnidadCobro.invitado,
        );
        final tiffany = await endpoints.formularios.guardarOpcion(
          admin,
          opcion('Tiffany', 5000),
        );
        final plegable = await endpoints.formularios.guardarOpcion(
          admin,
          opcion('Plegable', 1000),
        );

        // Lo fijo de opción única debe ser un solo producto.
        await expectLater(
          endpoints.formularios.guardarSeleccion(admin, e.form.id!, [
            SeleccionCampo(
              fieldId: sillas.id!,
              optionIds: [tiffany.id!, plegable.id!],
              fixed: true,
            ),
          ]),
          _lanza('invalid_request'),
        );

        await endpoints.formularios.guardarSeleccion(admin, e.form.id!, [
          SeleccionCampo(
            fieldId: e.campo.id!,
            optionIds: [e.opcion.id!],
            fixed: false,
          ),
          SeleccionCampo(
            fieldId: sillas.id!,
            optionIds: [tiffany.id!],
            fixed: true,
          ),
        ]);

        // Sin elegir Mobiliario y pidiendo la plegable: va la Tiffany fija.
        final r = await endpoints.quote.calcular(
          admin,
          _solicitud(
            e.form.id!,
            unicas: {sillas.id!.toString(): plegable.id!},
          ),
        );
        expect(r.lines.map((l) => l.optionName), ['Tiffany']);
        expect(r.subtotal, 5000 * 100);

        // Lo que no tomó la plantilla no se cotiza aunque lo pidan.
        final conMenu = await endpoints.quote.calcular(
          admin,
          _solicitud(
            e.form.id!,
            categorias: [e.categoria.id!],
            unicas: {e.campo.id!.toString(): e.opcion.id!},
          ),
        );
        expect(conMenu.lines.map((l) => l.optionName).toSet(), {
          'Pollo',
          'Tiffany',
        });

        // El cliente ve lo fijo en su formulario.
        final arbol = await endpoints.formularios.obtener(admin, e.form.id!);
        final campoSillas = arbol.categories
            .expand((c) => c.fields)
            .firstWhere((f) => f.field.id == sillas.id);
        expect(campoSillas.fixedSingle, tiffany.id);
        expect(campoSillas.options.map((o) => o.name), ['Tiffany']);
      },
    );

    test('un producto obligatorio se cotiza solo si se ofrece', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'cat-obligatorio');
      final admin = como(sessionBuilder, e.admin);
      final obligatoria = await endpoints.formularios.guardarOpcion(
        admin,
        e.opcion.copyWith(requiredInQuote: true),
      );
      expect(obligatoria.requiredInQuote, isTrue);
      final otro = await endpoints.formularios.guardarOpcion(
        admin,
        e.opcion.copyWith(id: null, name: 'Alternativa'),
      );
      await expectLater(
        endpoints.formularios.guardarOpcion(
          admin,
          otro.copyWith(requiredInQuote: true),
        ),
        _lanza('invalid_request'),
      );
      final resultado = await endpoints.quote.calcular(
        admin,
        _solicitud(
          e.form.id!,
          unicas: {e.campo.id!.toString(): otro.id!},
        ),
      );
      expect(resultado.lines.single.optionId, obligatoria.id);

      await endpoints.formularios.guardarSeleccion(admin, e.form.id!, [
        SeleccionCampo(
          fieldId: e.campo.id!,
          optionIds: [otro.id!],
          fixed: false,
        ),
      ]);
      final sinOfrecer = await endpoints.quote.calcular(
        admin,
        _solicitud(e.form.id!),
      );
      expect(sinOfrecer.lines, isEmpty);
    });

    test('when a new template is created then it starts empty', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'cat-nueva');
      final admin = como(sessionBuilder, e.admin);
      final nueva = await endpoints.formularios.crear(admin, 'XV años', [
        'xv_anos',
      ]);
      expect(await endpoints.formularios.seleccion(admin, nueva.id!), isEmpty);
    });

    test(
      'when a product is from another planner then the template refuses it',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'cat-a');
        final b = await Escenario.sembrar(session, 'cat-b');
        await expectLater(
          endpoints.formularios.guardarSeleccion(
            como(sessionBuilder, a.admin),
            a.form.id!,
            [
              SeleccionCampo(
                fieldId: b.campo.id!,
                optionIds: [b.opcion.id!],
                fixed: false,
              ),
            ],
          ),
          _lanza('invalid_request'),
        );
        // Y el catálogo de cada uno solo trae lo suyo.
        final deA = await endpoints.formularios.catalogo(
          como(sessionBuilder, a.admin),
        );
        expect(deA.map((c) => c.category.id), [a.categoria.id]);
      },
    );

    test(
      'when a user lacks the catalog section then they cannot edit it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cat-permiso');
        await expectLater(
          endpoints.formularios.catalogo(como(sessionBuilder, e.coordinador)),
          _lanza('forbidden'),
        );
      },
    );
  });
}
