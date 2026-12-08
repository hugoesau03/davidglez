import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/cotizacion_version_screen.dart';
import 'package:aether_app/features/panel/presentation/seccion_cotizaciones.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'sin_red.dart';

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
  lines: [
    QuoteLine(
      tenantId: _id,
      quoteId: _id,
      categoryId: _id,
      categoryName: 'Banquete',
      fieldId: _id,
      fieldLabel: 'Menú',
      optionId: _opcion,
      optionName: 'Pollo',
      unit: UnidadCobro.invitado,
      quantity: 100,
      unitPrice: 35000,
      amount: 3500000,
      unitCost: 0,
      totalCost: 0,
    ),
  ],
  costsHidden: false,
  optionPhotos: {
    _opcion.toString(): ['https://fotos.test/pollo.jpg'],
  },
);

final _opcion = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

class _Falsa implements GestionCotizaciones {
  String? accion;

  @override
  Future<void> enviar(UuidValue e, UuidValue q) async => accion = 'enviar';

  @override
  Future<void> reabrir(UuidValue e, UuidValue q) async => accion = 'reabrir';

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

/// Lo que guardó el botón de cerrar o reabrir.
DateTime? _cierreGuardado;
bool _guardoCierre = false;

Widget _app(
  List<QuoteDetail> lista, [
  GestionCotizaciones? gestion,
  DateTime? cierre,
]) => ProviderScope(
  overrides: [
    ...sinRedPanel,
    modulosProvider.overrideWith(
      (ref, id) async => [
        EventModule(
          tenantId: _id,
          eventId: _id,
          module: ModuloPortal.cotizador,
          closesAt: cierre,
        ),
      ],
    ),
    guardarModuloProvider.overrideWithValue((e, m, activo, c) async {
      _guardoCierre = true;
      _cierreGuardado = c;
    }),
    cambiosPendientesProvider.overrideWith(
      (ref, id) async => <QuoteChangeRequest>[],
    ),
    cotizacionesProvider.overrideWith((ref, id) async => lista),
    extrasEventoProvider.overrideWith((ref, id) async => <ExtraEvento>[]),
    if (gestion != null) gestionCotizacionesProvider.overrideWithValue(gestion),
  ],
  child: MaterialApp.router(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    routerConfig: GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(body: SeccionCotizaciones(eventoId: _id)),
        ),
        GoRoute(
          path: '/panel/eventos/:id/cotizaciones/:quote',
          builder: (_, s) => CotizacionVersionScreen(
            eventoId: _id,
            quoteId: UuidValue.fromString(s.pathParameters['quote']!),
          ),
        ),
      ],
    ),
  ),
);

void main() {
  setUp(() {
    _guardoCierre = false;
    _cierreGuardado = null;
  });

  testWidgets('cerrar la cotización la deja en solo lectura desde ahora', (
    tester,
  ) async {
    await tester.pumpWidget(_app([_detalle(1, EstadoCotizacion.enviada)]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cerrar cotización'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Cerrar cotización'));
    await tester.pumpAndSettle();

    expect(_guardoCierre, isTrue);
    // Cierra al terminar el día guardado: ayer, para que cierre ya.
    expect(_cierreGuardado!.isBefore(DateTime.now().toUtc()), isTrue);
  });

  testWidgets('una cotización cerrada se puede reabrir', (tester) async {
    await tester.pumpWidget(
      _app(
        [_detalle(1, EstadoCotizacion.aceptada)],
        null,
        DateTime.utc(2020, 1, 1, 23, 59, 59),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Cotización cerrada'), findsOneWidget);
    await tester.tap(find.text('Reabrir'));
    await tester.pumpAndSettle();

    expect(_guardoCierre, isTrue);
    expect(_cierreGuardado, isNull);
  });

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
    // Se abre su pantalla con lo elegido y su foto.
    expect(find.text('Pollo'), findsOneWidget);
    expect(find.text('Banquete'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
    await tester.tap(find.text('Enviar al cliente'));
    await tester.pumpAndSettle();

    expect(falsa.accion, 'enviar');
  });

  testWidgets('el detalle de una vencida permite reabrirla', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(
      _app([_detalle(2, EstadoCotizacion.vencida)], falsa),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Versión 2 · Vencida'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reabrir cotización'));
    await tester.pumpAndSettle();

    expect(falsa.accion, 'reabrir');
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

      await tester.tap(find.text('Ajustar'));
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
      await tester.enterText(find.widgetWithText(TextField, 'Monto'), '1500');
      await tester.pump();
      await tester.tap(find.text('Agregar otro'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextField, 'Motivo o concepto').last,
        'Transporte',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Monto').last,
        '800',
      );
      await tester.ensureVisible(find.text('Cargo').last);
      await tester.pumpAndSettle();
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
