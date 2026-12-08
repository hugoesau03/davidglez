import 'package:aether_app/features/portal/data/portal_providers.dart';
import 'package:aether_app/features/portal/presentation/cotizador_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

UuidValue _id(int n) => UuidValue.fromString(
  '01a1662e-18a6-7d46-ab6f-34358e4a00${n.toString().padLeft(2, '0')}',
);

final _tenant = _id(1);
final _formId = _id(2);

PortalEvent _evento({PortalCambio? pendiente, QuoteDetail? actual}) =>
    PortalEvent(
      pendingChange: pendiente,
      quote: actual,
      eventId: _id(3),
      tenantName: 'Eventos Aurora',
      eventType: 'boda',
      date: DateTime.utc(2027, 11, 7),
      status: EstadoEvento.prospecto,
      quoteFormId: _formId,
      announcements: [],
      tasks: [],
      payments: [],
      modules: [],
      program: [],
      inviteGiftLinks: [],
    );

FormularioCompleto _formulario() => FormularioCompleto(
  form: QuoteForm(
    id: _formId,
    tenantId: _tenant,
    name: 'Bodas',
    guestsMin: 50,
    guestsMax: 300,
    guestsStep: 10,
  ),
  categories: [
    CategoriaCompleta(
      category: QuoteCategory(
        id: _id(10),
        tenantId: _tenant,
        formId: _formId,
        name: 'Banquete',
      ),
      fields: [
        CampoCompleto(
          field: QuoteField(
            id: _id(20),
            tenantId: _tenant,
            categoryId: _id(10),
            label: 'Menú',
            type: TipoCampo.unica,
          ),
          options: [
            QuoteOption(
              id: _id(30),
              tenantId: _tenant,
              fieldId: _id(20),
              name: 'Pollo',
              price: 35000,
              unit: UnidadCobro.invitado,
            ),
            QuoteOption(
              id: _id(31),
              tenantId: _tenant,
              fieldId: _id(20),
              name: 'Res',
              price: 45000,
              unit: UnidadCobro.invitado,
            ),
          ],
        ),
        CampoCompleto(
          field: QuoteField(
            id: _id(21),
            tenantId: _tenant,
            categoryId: _id(10),
            label: 'Extras',
            type: TipoCampo.cantidad,
          ),
          options: [
            QuoteOption(
              id: _id(32),
              tenantId: _tenant,
              fieldId: _id(21),
              name: 'Sala lounge',
              price: 250000,
              unit: UnidadCobro.pieza,
              maxQuantity: 2,
            ),
          ],
        ),
      ],
    ),
  ],
);

QuoteResult _resultado(int total) => QuoteResult(
  lines: [],
  groups: [],
  adjustments: [],
  subtotal: total,
  base: total,
  iva: 0,
  total: total,
  estimatedCost: 0,
  tables: 0,
  tableCapacity: 10,
  costsHidden: true,
);

Widget _app(
  Future<QuoteResult> Function(String, QuoteCalculationRequest) calc, {
  Future<PortalCambio> Function(String, QuoteCalculationRequest)? enviar,
  PortalCambio? pendiente,
  QuoteDetail? actual,
}) => ProviderScope(
  overrides: [
    portalEventoProvider.overrideWith(
      (ref, t) async => _evento(pendiente: pendiente, actual: actual),
    ),
    portalFormularioProvider.overrideWith((ref, t) async => _formulario()),
    calcularPortalProvider.overrideWithValue(calc),
    if (enviar != null) enviarCambioPortalProvider.overrideWithValue(enviar),
  ],
  child: MaterialApp.router(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    routerConfig: GoRouter(
      initialLocation: '/mi-evento/tok/cotizar',
      routes: [
        GoRoute(
          path: '/mi-evento/:token/cotizar',
          builder: (_, s) => CotizadorScreen(token: s.pathParameters['token']!),
        ),
        GoRoute(
          path: '/mi-evento/:token',
          builder: (_, _) => const Scaffold(body: Text('Portal')),
        ),
      ],
    ),
  ),
);

void main() {
  testWidgets('ajustar arranca con lo que tiene la cotización actual', (
    tester,
  ) async {
    QuoteCalculationRequest? primera;
    await tester.pumpWidget(
      _app(
        (token, s) async {
          primera ??= s;
          return _resultado(3500000);
        },
        actual: QuoteDetail(
          quote: Quote(
            tenantId: _tenant,
            eventId: _id(3),
            formId: _formId,
            version: 2,
            status: EstadoCotizacion.enviada,
            eventDate: DateTime.utc(2027, 11, 7),
            eventType: 'boda',
            guests: 180,
            selectedCategoryIds: [_id(10)],
            singleAnswers: {_id(20).toString(): _id(31)},
            multipleAnswers: const {},
            quantityAnswers: {
              _id(21).toString(): {_id(32).toString(): 2},
            },
            ivaIncluido: false,
            adjustments: const [],
            subtotal: 0,
            base: 0,
            iva: 0,
            total: 0,
            estimatedCost: 0,
            tables: 0,
            tableCapacity: 10,
          ),
          lines: const [],
          costsHidden: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(primera?.guests, 180);
    expect(primera?.singleAnswers[_id(20).toString()], _id(31));
    expect(primera?.quantityAnswers[_id(21).toString()], {
      _id(32).toString(): 2,
    });
    expect(find.text('180'), findsOneWidget);
  });

  testWidgets(
    'con un cambio en revisión su categoría se bloquea y sigue lo que mandó',
    (tester) async {
      QuoteCalculationRequest? primera;
      await tester.pumpWidget(
        _app(
          (token, s) async {
            primera ??= s;
            return _resultado(3500000);
          },
          pendiente: PortalCambio(
            description: '120 invitados · Pollo',
            total: 4200000,
            createdAt: DateTime.utc(2026, 11, 1),
            lockedCategoryIds: [_id(10)],
            proposal: QuoteCalculationRequest(
              formId: _formId,
              eventDate: DateTime.utc(2027, 11, 7),
              eventType: 'boda',
              guests: 120,
              selectedCategoryIds: [_id(10)],
              singleAnswers: {_id(20).toString(): _id(30)},
              multipleAnswers: const {},
              quantityAnswers: const {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Arranca con lo que mandó.
      expect(primera?.guests, 120);
      expect(primera?.singleAnswers[_id(20).toString()], _id(30));
      expect(find.text('En revisión'), findsOneWidget);
      // Ni la categoría ni los invitados se cambian.
      final chip = tester.widget<FilterChip>(
        find.widgetWithText(FilterChip, 'Banquete'),
      );
      expect(chip.onSelected, isNull);
      expect(
        tester
            .widget<IconButton>(
              find.widgetWithIcon(IconButton, Icons.add_circle_outline).first,
            )
            .onPressed,
        isNull,
      );
    },
  );

  testWidgets('calcula al abrir con todas las categorías y 100 invitados', (
    tester,
  ) async {
    QuoteCalculationRequest? primera;
    await tester.pumpWidget(
      _app((token, s) async {
        primera ??= s;
        return _resultado(3500000);
      }),
    );
    await tester.pumpAndSettle();

    expect(primera?.guests, 100);
    expect(primera?.selectedCategoryIds, [_id(10)]);
    expect(primera?.eventType, 'boda');
    expect(find.text(r'$35,000.00'), findsOneWidget);
    expect(find.text('Pollo'), findsOneWidget);
    expect(find.text('Sala lounge'), findsOneWidget);
  });

  testWidgets('elegir una opción recalcula con la elección del cliente', (
    tester,
  ) async {
    final solicitudes = <QuoteCalculationRequest>[];
    await tester.pumpWidget(
      _app((token, s) async {
        solicitudes.add(s);
        return _resultado(solicitudes.length * 100000);
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Res'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(solicitudes.last.singleAnswers, {'${_id(20)}': _id(31)});
    expect(find.text(r'$2,000.00'), findsOneWidget);
  });

  testWidgets('los invitados avanzan por el paso del formulario', (
    tester,
  ) async {
    final solicitudes = <QuoteCalculationRequest>[];
    await tester.pumpWidget(
      _app((token, s) async {
        solicitudes.add(s);
        return _resultado(0);
      }),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Más invitados'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(solicitudes.last.guests, 110);
  });

  testWidgets('la cantidad respeta el máximo de la opción', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app((token, s) async => _resultado(0)));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Agregar uno'));
    await tester.pump();
    await tester.tap(find.byTooltip('Agregar uno'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(
            find.widgetWithIcon(IconButton, Icons.add_circle_outline).last,
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('si el servidor falla muestra el error y deja reintentar', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (token, s) async => throw AetherException(
          code: 'invalid_request',
          message: 'Revisa tu fecha',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Revisa tu fecha'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);
  });

  testWidgets('Enviar a mi planeador manda la solicitud y vuelve al portal', (
    tester,
  ) async {
    QuoteCalculationRequest? enviada;
    await tester.pumpWidget(
      _app(
        (token, s) async => _resultado(3500000),
        enviar: (token, s) async {
          enviada = s;
          return PortalCambio(
            description: 'x',
            total: 3500000,
            createdAt: DateTime.utc(2026),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enviar a mi planeador'));
    await tester.pumpAndSettle();

    expect(enviada?.guests, 100);
    expect(find.text('Portal'), findsOneWidget);
  });

  testWidgets(
    'envía un presupuesto total aunque el servicio aún no tiene precio',
    (tester) async {
      QuoteCalculationRequest? enviada;
      final linea = QuoteResultLine(
        categoryId: _id(10),
        categoryName: 'Banquete',
        fieldId: _id(20),
        fieldLabel: 'Menú',
        optionId: _id(30),
        optionName: 'Pollo',
        unit: UnidadCobro.invitado,
        quantity: 100,
        acceptsBudget: true,
        unitPrice: 0,
        amount: 0,
        unitCost: 0,
        totalCost: 0,
      );
      await tester.pumpWidget(
        _app(
          (_, _) async => _resultado(0).copyWith(lines: [linea]),
          enviar: (_, solicitud) async {
            enviada = solicitud;
            return PortalCambio(
              description: 'Pollo',
              total: 0,
              createdAt: DateTime.utc(2026),
            );
          },
        ),
      );
      await tester.pumpAndSettle();
      final boton = find.widgetWithText(FilledButton, 'Enviar a mi planeador');
      expect(tester.widget<FilledButton>(boton).onPressed, isNull);
      final campo = find.byType(TextFormField);
      await tester.scrollUntilVisible(
        campo,
        160,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(campo, '8000');
      await tester.pumpAndSettle();
      await tester.tap(boton);
      await tester.pumpAndSettle();
      expect(enviada?.customerBudgets, {_id(30).toString(): 800000});
      expect(enviada?.offeredAmounts, isNull);
    },
  );

  testWidgets('con total en cero no deja enviar', (tester) async {
    await tester.pumpWidget(_app((token, s) async => _resultado(0)));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Enviar a mi planeador'),
          )
          .onPressed,
      isNull,
    );
  });
}
