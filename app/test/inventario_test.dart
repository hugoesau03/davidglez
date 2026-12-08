import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/inventario_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

DisponibilidadArticulo _articulo(int reservadas) => DisponibilidadArticulo(
  item: InventoryItem(
    id: _id,
    tenantId: _id,
    name: 'Silla Tiffany',
    category: 'Sillas',
    total: 80,
    inMaintenance: 5,
  ),
  reserved: reservadas,
  available: 75 - reservadas,
);

Widget _app(
  List<DisponibilidadArticulo> lista, {
  Future<void> Function(
    UuidValue?,
    String,
    String?,
    int,
    int,
    int,
    bool,
    String?,
  )?
  guardar,
}) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    inventarioProvider.overrideWith((ref, f) async => lista),
    if (guardar != null) guardarArticuloProvider.overrideWithValue(guardar),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: InventarioScreen(hoy: DateTime(2027, 5, 10)),
  ),
);

void main() {
  test('usoDeArticulo es la fracción reservada del disponible', () {
    expect(usoDeArticulo(_articulo(0)), 0);
    expect(usoDeArticulo(_articulo(15)), 0.2);
    expect(usoDeArticulo(_articulo(500)), 1);
  });

  testWidgets('sin artículos lo explica', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay artículos.'), findsOneWidget);
  });

  testWidgets('muestra las piezas libres', (tester) async {
    await tester.pumpWidget(_app([_articulo(10)]));
    await tester.pumpAndSettle();
    expect(find.text('65 libres'), findsOneWidget);
  });

  testWidgets('resalta el faltante', (tester) async {
    await tester.pumpWidget(_app([_articulo(100)]));
    await tester.pumpAndSettle();
    expect(find.text('Faltan 25'), findsOneWidget);
  });

  testWidgets('crear un artículo valida y envía los datos', (tester) async {
    String? nombre;
    int? total;
    await tester.pumpWidget(
      _app(
        [],
        guardar: (id, n, c, t, costo, m, a, foto) async {
          nombre = n;
          total = t;
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nuevo artículo'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(find.widgetWithText(TextField, 'Nombre'), 'Mesa');
    await tester.enterText(
      find.widgetWithText(TextField, 'Piezas en total'),
      '20',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(nombre, 'Mesa');
    expect(total, 20);
  });

  testWidgets('con faltante dice Falta mobiliario y ofrece rentar fuera', (
    tester,
  ) async {
    await tester.pumpWidget(_app([_articulo(100)]));
    await tester.pumpAndSettle();

    expect(find.text('Falta mobiliario'), findsOneWidget);
    expect(find.text('Rentar fuera'), findsOneWidget);
  });

  testWidgets('con todo cubierto lo dice y no ofrece rentar', (tester) async {
    await tester.pumpWidget(_app([_articulo(10)]));
    await tester.pumpAndSettle();

    expect(find.text('Todo cubierto'), findsOneWidget);
    expect(find.text('Rentar fuera'), findsNothing);
  });

  testWidgets('el diálogo de renta externa valida y entrega los datos', (
    tester,
  ) async {
    (UuidValue, int, int, String?)? datos;
    final evento = EventSummary(
      id: _id,
      type: 'boda',
      date: DateTime.utc(2027, 5, 10),
      status: EstadoEvento.confirmado,
      clientName: 'Ana',
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => datos = await showDialog(
              context: context,
              builder: (_) => DialogoRentaExterna(
                articulo: _articulo(100),
                eventos: [evento],
              ),
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextField, '25'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Registrar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Costo total (MXN, sin IVA)'),
      '3000',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Registrar'));
    await tester.pumpAndSettle();

    expect(datos?.$2, 25);
    expect(datos?.$3, 300000);
  });
}
