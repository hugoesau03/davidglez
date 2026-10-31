import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_avisos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _avisoId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

Announcement _aviso() => Announcement(
  id: _avisoId,
  tenantId: _evento,
  eventId: _evento,
  title: 'Prueba de menú',
  body: 'Será el 5 de noviembre.',
);

Widget _app({
  List<Announcement> avisos = const [],
  Future<Announcement> Function(UuidValue, String, String)? crear,
  Future<void> Function(UuidValue, UuidValue)? eliminar,
}) => ProviderScope(
  overrides: [
    avisosProvider.overrideWith((ref, id) async => avisos),
    if (crear != null) crearAvisoProvider.overrideWithValue(crear),
    if (eliminar != null) eliminarAvisoProvider.overrideWithValue(eliminar),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: Scaffold(body: SeccionAvisos(eventoId: _evento)),
  ),
);

void main() {
  testWidgets('sin avisos explica que aún no hay', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay avisos.'), findsOneWidget);
  });

  testWidgets('lista los avisos publicados', (tester) async {
    await tester.pumpWidget(_app(avisos: [_aviso()]));
    await tester.pumpAndSettle();

    expect(find.text('Prueba de menú'), findsOneWidget);
    expect(find.text('Será el 5 de noviembre.'), findsOneWidget);
  });

  testWidgets('publicar exige título y mensaje y envía ambos', (tester) async {
    String? titulo;
    String? mensaje;
    await tester.pumpWidget(
      _app(
        crear: (id, t, m) async {
          titulo = t;
          mensaje = m;
          return _aviso();
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nuevo aviso'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Publicar'))
          .onPressed,
      isNull,
    );

    await tester.enterText(find.widgetWithText(TextField, 'Título'), ' Hola ');
    await tester.enterText(find.widgetWithText(TextField, 'Mensaje'), 'Texto');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Publicar'));
    await tester.pumpAndSettle();

    expect(titulo, 'Hola');
    expect(mensaje, 'Texto');
  });

  testWidgets('eliminar llama al servidor con el aviso', (tester) async {
    UuidValue? borrado;
    await tester.pumpWidget(
      _app(avisos: [_aviso()], eliminar: (e, a) async => borrado = a),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Eliminar aviso'));
    await tester.pumpAndSettle();
    // Cancelar no borra nada.
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(borrado, isNull);

    await tester.tap(find.byTooltip('Eliminar aviso'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();

    expect(borrado, _avisoId);
  });
}
