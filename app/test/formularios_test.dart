import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/formulario_editor_screen.dart';
import 'package:aether_app/features/panel/presentation/formularios_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _tenant = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0001');
final _formId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0002');
final _catId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0003');
final _campoId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0004');
final _campoMesaId = UuidValue.fromString(
  '01a1662e-18a6-7d46-ab6f-34358e4a0005',
);

QuoteForm _form() => QuoteForm(
  id: _formId,
  tenantId: _tenant,
  name: 'Bodas',
  eventTypes: ['boda', 'xv_anos'],
);

QuoteOption _opcion({bool activa = true}) => QuoteOption(
  id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0006'),
  tenantId: _tenant,
  fieldId: _campoId,
  name: 'Pollo',
  price: 35000,
  unit: UnidadCobro.invitado,
  active: activa,
);

FormularioCompleto _completo({bool opcionActiva = true}) => FormularioCompleto(
  form: _form(),
  categories: [
    CategoriaCompleta(
      category: QuoteCategory(
        id: _catId,
        tenantId: _tenant,
        formId: _formId,
        name: 'Banquete',
      ),
      fields: [
        CampoCompleto(
          field: QuoteField(
            id: _campoId,
            tenantId: _tenant,
            categoryId: _catId,
            label: 'Menú',
            type: TipoCampo.unica,
          ),
          options: [_opcion(activa: opcionActiva)],
        ),
      ],
    ),
  ],
);

class _EditorFalso extends EditorFormulario {
  _EditorFalso(super.ref);

  final opciones = <QuoteOption>[];
  QuoteForm? formulario;
  List<SeleccionCampo>? seleccion;

  @override
  Future<void> guardarSeleccion(
    UuidValue formId,
    List<SeleccionCampo> items,
  ) async => seleccion = items;

  @override
  Future<void> guardarOpcion(QuoteOption opcion) async => opciones.add(opcion);

  @override
  Future<void> guardarFormulario(QuoteForm form) async => formulario = form;
}

Widget _app(Widget home, {EditorFormulario Function(Ref)? editor}) =>
    ProviderScope(
      overrides: [
        ...sinRedPanel,
        formulariosProvider.overrideWith((ref) async => [_form()]),
        formularioProvider.overrideWith((ref, id) async => _completo()),
        catalogoProvider.overrideWith((ref) async => _completo().categories),
        seleccionProvider.overrideWith((ref, id) async => <SeleccionCampo>[]),
        if (editor != null) editorFormularioProvider.overrideWith(editor),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: home,
      ),
    );

void main() {
  group('plantilla', _pruebasPlantilla);
  testWidgets('las plantillas muestran sus tipos de evento', (tester) async {
    await tester.pumpWidget(_app(const CatalogoScreen(pestanaInicial: 1)));
    await tester.pumpAndSettle();

    expect(find.text('Bodas'), findsOneWidget);
    expect(find.text('Boda, XV años'), findsOneWidget);
  });

  testWidgets('el catálogo muestra categorías, grupos y productos con precio', (
    tester,
  ) async {
    await tester.pumpWidget(_app(const CatalogoScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Banquete'), findsOneWidget);
    expect(find.text('Menú'), findsOneWidget);
    expect(find.text('Elige una'), findsOneWidget);
    expect(find.text('Pollo'), findsOneWidget);
    expect(find.text('Por invitado'), findsOneWidget);
    expect(find.text(r'$350.00'), findsOneWidget);
  });

  testWidgets('editar una opción convierte los pesos a centavos', (
    tester,
  ) async {
    late _EditorFalso falso;
    await tester.pumpWidget(
      _app(const CatalogoScreen(), editor: (ref) => falso = _EditorFalso(ref)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pollo'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Precio de venta (MXN, sin IVA)'),
      '1,250.50',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(falso.opciones.single.price, 125050);
    expect(falso.opciones.single.name, 'Pollo');
  });

  testWidgets('un precio inválido deshabilita Guardar', (tester) async {
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => DialogoOpcion(
                  campo: QuoteField(
                    id: _campoId,
                    tenantId: _tenant,
                    categoryId: _catId,
                    label: 'Menú',
                    type: TipoCampo.unica,
                  ),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Nombre'), 'Res');
    await tester.enterText(
      find.widgetWithText(TextField, 'Precio de venta (MXN, sin IVA)'),
      'abc',
    );
    await tester.pump();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('el margen en % o en pesos calcula el precio de venta', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => DialogoOpcion(
                  campo: QuoteField(
                    id: _campoId,
                    tenantId: _tenant,
                    categoryId: _catId,
                    label: 'Menú',
                    type: TipoCampo.unica,
                  ),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    final precio = find.widgetWithText(
      TextField,
      'Precio de venta (MXN, sin IVA)',
    );
    String textoPrecio() => tester.widget<TextField>(precio).controller!.text;

    await tester.enterText(
      find.widgetWithText(TextField, 'Costo (MXN)'),
      '200',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Margen (% sobre el costo)'),
      '30',
    );
    await tester.pump();
    expect(dom.centavosDeTexto(textoPrecio()), 26000);
    expect(find.textContaining('Ganas'), findsOneWidget);

    // En pesos: costo 200 + 100 de margen.
    await tester.tap(find.text(r'$'));
    await tester.pump();
    await tester.enterText(
      find.widgetWithText(TextField, 'Margen (MXN)'),
      '100',
    );
    await tester.pump();
    expect(dom.centavosDeTexto(textoPrecio()), 30000);

    // Y al escribir el precio, se calcula el margen.
    await tester.enterText(precio, '250');
    await tester.pump();
    expect(
      dom.centavosDeTexto(
        tester
            .widget<TextField>(find.widgetWithText(TextField, 'Margen (MXN)'))
            .controller!
            .text,
      ),
      5000,
    );
  });

  testWidgets('en un campo de mesa pide las personas por mesa', (tester) async {
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => DialogoOpcion(
                  campo: QuoteField(
                    id: _campoMesaId,
                    tenantId: _tenant,
                    categoryId: _catId,
                    label: 'Mesa',
                    type: TipoCampo.unica,
                    role: RolCampo.mesa,
                  ),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Personas por mesa'), findsOneWidget);
    expect(find.text('Máximo que se puede elegir'), findsNothing);
  });

  testWidgets('editar el número de invitados valida y guarda el formulario', (
    tester,
  ) async {
    late _EditorFalso falso;
    await tester.pumpWidget(
      _app(
        FormularioEditorScreen(formId: _formId),
        editor: (ref) => falso = _EditorFalso(ref),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.groups));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Máximo'), '10');
    await tester.enterText(find.widgetWithText(TextField, 'Mínimo'), '50');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(find.widgetWithText(TextField, 'Máximo'), '400');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(falso.formulario?.guestsMax, 400);
    expect(falso.formulario?.guestsMin, 50);
  });
}

void _pruebasPlantilla() {
  testWidgets('la plantilla toma un grupo del catálogo y lo deja fijo', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    late _EditorFalso falso;
    await tester.pumpWidget(
      _app(
        FormularioEditorScreen(formId: _formId),
        editor: (ref) => falso = _EditorFalso(ref),
      ),
    );
    await tester.pumpAndSettle();

    // Sin cambios no se puede guardar.
    final guardar = find.widgetWithText(FilledButton, 'Guardar plantilla');
    expect(tester.widget<FilledButton>(guardar).onPressed, isNull);

    await tester.tap(find.widgetWithText(CheckboxListTile, 'Menú'));
    await tester.pumpAndSettle();
    expect(find.text('El cliente elige'), findsOneWidget);
    await tester.tap(find.text('Fijo'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(guardar);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(guardar).onPressed, isNotNull);
    await tester.tap(guardar);
    await tester.pumpAndSettle();

    final s = falso.seleccion!.single;
    expect(s.fieldId, _campoId);
    expect(s.fixed, isTrue);
    expect(s.optionIds, [_opcion().id]);
  });
}
