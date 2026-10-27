import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/prueba_cliente_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

FormularioCompleto _formulario() => FormularioCompleto(
  form: QuoteForm(
    id: _id,
    tenantId: _id,
    name: 'Bodas',
    eventTypes: ['xv_anos'],
    guestsMin: 50,
    guestsMax: 300,
    guestsStep: 10,
  ),
  categories: [
    CategoriaCompleta(
      category: QuoteCategory(
        id: _id,
        tenantId: _id,
        formId: _id,
        name: 'Banquete',
      ),
      fields: [],
    ),
  ],
);

void main() {
  testWidgets('abre el cotizador del formulario con una nota de vista previa', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          formularioProvider.overrideWith((ref, id) async => _formulario()),
        ],
        child: MaterialApp(home: PruebaClienteScreen(formId: _id)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu cotización'), findsOneWidget);
    expect(find.text('Banquete'), findsWidgets);
  });
}
