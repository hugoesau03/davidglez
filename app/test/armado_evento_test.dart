import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/armado_evento_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _tenant = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0001');
final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0002');
final _form = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0003');
final _cat = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0004');
final _campo = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0005');
final _pollo = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0006');
final _res = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4b0007');

QuoteOption _opcion(UuidValue id, String nombre, int precio) => QuoteOption(
  id: id,
  tenantId: _tenant,
  fieldId: _campo,
  name: nombre,
  price: precio,
  unit: UnidadCobro.invitado,
);

final _catalogo = [
  CategoriaCompleta(
    category: QuoteCategory(id: _cat, tenantId: _tenant, name: 'Banquete'),
    fields: [
      CampoCompleto(
        field: QuoteField(
          id: _campo,
          tenantId: _tenant,
          categoryId: _cat,
          label: 'Menú',
          type: TipoCampo.unica,
        ),
        options: [_opcion(_pollo, 'Pollo', 35000), _opcion(_res, 'Res', 50000)],
      ),
    ],
  ),
];

class _GestionFalsa extends GestionArmado {
  _GestionFalsa(super.ref);

  List<SeleccionCampo>? guardado;
  (int, int)? rango;

  @override
  Future<void> guardarInvitados(UuidValue eventoId, int min, int max) async =>
      rango = (min, max);

  @override
  Future<void> guardar(UuidValue eventoId, List<SeleccionCampo> items) async =>
      guardado = items;
}

void main() {
  testWidgets('sin plantilla se arma desde el catálogo y se guarda', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    late _GestionFalsa falsa;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedPanel,
          armadoEventoProvider.overrideWith(
            (ref, id) async => CotizacionDelEvento(
              usesTemplate: true,
              items: const [],
              guestsMin: 1,
              guestsMax: 5000,
              customGuests: false,
            ),
          ),
          catalogoEventoProvider.overrideWith((ref, id) async => _catalogo),
          gestionArmadoProvider.overrideWith(
            (ref) => falsa = _GestionFalsa(ref),
          ),
        ],
        child: MaterialApp(home: ArmadoEventoScreen(eventoId: _evento)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay productos en este evento'), findsOneWidget);
    expect(find.text('Importar plantilla'), findsOneWidget);
    expect(find.text('Volver a la plantilla'), findsNothing);

    // Sin plantilla, el rango de invitados se pone aquí.
    expect(find.text('De 1 a 5000'), findsOneWidget);
    await tester.tap(find.text('Invitados'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Mínimo'), '50');
    await tester.enterText(find.widgetWithText(TextField, 'Máximo'), '150');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar').last);
    await tester.pumpAndSettle();
    expect(falsa.rango, (50, 150));

    await tester.tap(find.widgetWithText(CheckboxListTile, 'Menú'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(falsa.guardado!.single.optionIds, [_pollo, _res]);
  });

  testWidgets(
    'arranca con la plantilla, deja un producto fijo con precio especial y guarda',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late _GestionFalsa falsa;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...sinRedPanel,
            armadoEventoProvider.overrideWith(
              (ref, id) async => CotizacionDelEvento(
                formId: _form,
                usesTemplate: true,
                guestsMin: 10,
                guestsMax: 500,
                customGuests: false,
                items: [
                  SeleccionCampo(
                    fieldId: _campo,
                    optionIds: [_pollo, _res],
                    fixed: false,
                  ),
                ],
              ),
            ),
            catalogoEventoProvider.overrideWith((ref, id) async => _catalogo),
            gestionArmadoProvider.overrideWith(
              (ref) => falsa = _GestionFalsa(ref),
            ),
          ],
          child: MaterialApp(home: ArmadoEventoScreen(eventoId: _evento)),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Usa la plantilla de su tipo de evento'),
        findsOneWidget,
      );
      expect(find.text(r'$350.00'), findsOneWidget);

      // Fijo: queda solo un producto; se elige la res.
      await tester.tap(find.text('Fijo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Res'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Precio especial: Res'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '450');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Guardar').last);
      await tester.pumpAndSettle();
      expect(find.text(r'$450.00 · especial'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      final s = falsa.guardado!.single;
      expect(s.fixed, isTrue);
      expect(s.optionIds, [_res]);
      expect(s.prices, {_res.toString(): 45000});
    },
  );
}
