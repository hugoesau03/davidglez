import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_cotizaciones.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

QuoteDetail _detalle(int version, EstadoCotizacion estado) => QuoteDetail(
  quote: Quote(
    id: _id,
    tenantId: _id,
    eventId: _id,
    formId: _id,
    version: version,
    status: estado,
    eventDate: DateTime.utc(2027, 1, 1),
    eventType: 'boda',
    guests: 100,
    selectedCategoryIds: [],
    singleAnswers: {},
    multipleAnswers: {},
    quantityAnswers: {},
    ivaIncluido: false,
    adjustments: [],
    subtotal: 3500000,
    base: 3500000,
    iva: 560000,
    total: 4060000,
    estimatedCost: 0,
    tables: 10,
    tableCapacity: 10,
  ),
  lines: [],
  costsHidden: false,
);

class _Falsa implements GestionCotizaciones {
  String? accion;

  @override
  Future<void> enviar(UuidValue e, UuidValue q) async => accion = 'enviar';

  @override
  Future<void> enviarPorWhatsApp(UuidValue q) async => accion = 'whatsapp';

  List<({String nombre, int importe})>? ajustes;

  @override
  Future<void> crearVersionConAjustes(
    UuidValue e,
    List<({String nombre, int importe})> a,
  ) async => ajustes = a;

  @override
  Future<void> resolver(UuidValue e, UuidValue q, bool acepta) async =>
      accion = acepta ? 'aceptar' : 'rechazar';
}

Widget _app(List<QuoteDetail> lista, [GestionCotizaciones? gestion]) =>
    ProviderScope(
      overrides: [
        cotizacionesProvider.overrideWith((ref, id) async => lista),
        if (gestion != null)
          gestionCotizacionesProvider.overrideWithValue(gestion),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: Scaffold(body: SeccionCotizaciones(eventoId: _id)),
      ),
    );

void main() {
  testWidgets('sin cotizaciones lo explica', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay cotizaciones.'), findsOneWidget);
  });

  testWidgets('un borrador se envía al cliente', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(
      _app([_detalle(1, EstadoCotizacion.borrador)], falsa),
    );
    await tester.pumpAndSettle();

    expect(find.text('Versión 1 · Borrador'), findsOneWidget);
    await tester.tap(find.text('Versión 1 · Borrador'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enviar al cliente'));
    await tester.pumpAndSettle();

    expect(falsa.accion, 'enviar');
  });

  testWidgets('una enviada se puede marcar aceptada', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(
      _app([_detalle(2, EstadoCotizacion.enviada)], falsa),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Versión 2 · Enviada'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Marcar aceptada'));
    await tester.pumpAndSettle();

    expect(falsa.accion, 'aceptar');
  });

  testWidgets(
    'crear una versión con ajustes manda descuento y cargo con signo',
    (tester) async {
      final falsa = _Falsa();
      await tester.pumpWidget(
        _app([_detalle(1, EstadoCotizacion.enviada)], falsa),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Nueva versión con ajustes'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Crear borrador'),
            )
            .onPressed,
        isNull,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Motivo o concepto'),
        'Cortesía de la casa',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Monto (MXN)'),
        '1500',
      );
      await tester.pump();
      await tester.tap(find.text('Agregar otro'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextField, 'Motivo o concepto').last,
        'Transporte',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Monto (MXN)').last,
        '800',
      );
      await tester.tap(find.text('Cargo').last);
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Crear borrador'));
      await tester.pumpAndSettle();

      expect(falsa.ajustes, [
        (nombre: 'Cortesía de la casa', importe: -150000),
        (nombre: 'Transporte', importe: 80000),
      ]);
    },
  );
}
