import 'package:aether_app/features/portal/data/portal_providers.dart';
import 'package:aether_app/features/portal/presentation/portal_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

PortalEvent _evento({
  QuoteDetail? cotizacion,
  List<PortalAviso> avisos = const [],
  List<PortalTarea> tareas = const [],
  PortalCambio? cambio,
  List<PortalPago> pagos = const [],
  List<PortalModulo> modulos = const [],
  List<PortalPrograma> programa = const [],
}) => PortalEvent(
  eventId: _id,
  tenantName: 'Eventos Aurora',
  primaryColor: '#C2185B',
  eventType: 'boda',
  date: DateTime.utc(2026, 12, 12),
  place: 'Jardín Las Rosas',
  status: EstadoEvento.confirmado,
  quote: cotizacion,
  announcements: avisos,
  tasks: tareas,
  pendingChange: cambio,
  payments: pagos,
  modules: modulos,
  program: programa,
);

Quote _cotizacion() => Quote(
  tenantId: _id,
  eventId: _id,
  formId: _id,
  version: 2,
  eventDate: DateTime.utc(2026, 12, 12),
  eventType: 'boda',
  guests: 100,
  selectedCategoryIds: [],
  singleAnswers: {},
  multipleAnswers: {},
  quantityAnswers: {},
  ivaIncluido: false,
  adjustments: [],
  subtotal: 10000000,
  base: 10000000,
  iva: 1600000,
  total: 11600000,
  estimatedCost: 0,
  tables: 10,
  tableCapacity: 10,
);

Widget _app(Future<PortalEvent> Function(String) cargar) => ProviderScope(
  overrides: [portalEventoProvider.overrideWith((ref, token) => cargar(token))],
  child: MaterialApp(
    home: PortalScreen(token: 'abc', hoy: DateTime(2026, 10, 26)),
  ),
);

void main() {
  test('colorDeMarca lee #RRGGBB y descarta lo inválido', () {
    expect(colorDeMarca('#C2185B'), const Color(0xFFC2185B));
    expect(colorDeMarca('c2185b'), const Color(0xFFC2185B));
    expect(colorDeMarca('rojo'), isNull);
    expect(colorDeMarca(null), isNull);
  });

  testWidgets('muestra el evento con la marca del planeador', (tester) async {
    await tester.pumpWidget(_app((_) async => _evento()));
    await tester.pumpAndSettle();

    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(find.text('Boda'), findsOneWidget);
    expect(find.text('En 47 días'), findsOneWidget);
    expect(find.text('Jardín Las Rosas'), findsOneWidget);
    expect(find.text('Confirmado'), findsOneWidget);
    expect(find.text('Tu cotización'), findsNothing);
  });

  testWidgets('con cotización vigente muestra versión y total', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: QuoteDetail(
            quote: _cotizacion(),
            lines: [],
            costsHidden: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Versión 2'), findsOneWidget);
    expect(find.text(r'$116,000.00'), findsOneWidget);
  });

  testWidgets('el cliente acepta la cotización enviada', (tester) async {
    UuidValue? aceptada;
    final cot = _cotizacion().copyWith(
      id: _id,
      status: EstadoCotizacion.enviada,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portalEventoProvider.overrideWith(
            (ref, t) async => _evento(
              cotizacion: QuoteDetail(quote: cot, lines: [], costsHidden: true),
            ),
          ),
          responderCotizacionProvider.overrideWithValue((t, q, acepta) async {
            if (acepta) aceptada = q;
          }),
        ],
        child: MaterialApp(
          home: PortalScreen(token: 'abc', hoy: DateTime(2026, 10, 26)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Aceptar cotización'));
    await tester.tap(find.text('Aceptar cotización'));
    await tester.pumpAndSettle();

    expect(aceptada, _id);
  });

  testWidgets('una cotización aceptada ya no ofrece responder', (tester) async {
    final cot = _cotizacion().copyWith(status: EstadoCotizacion.aceptada);
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: QuoteDetail(quote: cot, lines: [], costsHidden: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Aceptar cotización'), findsNothing);
    expect(find.text('Versión 2 · Aceptada'), findsOneWidget);
  });

  testWidgets('un link vencido muestra el mensaje del servidor', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (_) async => throw AetherException(
          code: 'invalid_link',
          message: 'Este link no es válido o ya venció.',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Este link no es válido o ya venció.'), findsOneWidget);
  });

  testWidgets('muestra los avisos del planeador', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          avisos: [
            PortalAviso(
              title: 'Prueba de menú',
              body: 'Será el 5 de noviembre.',
              createdAt: DateTime.utc(2026, 10, 20),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Avisos'), findsOneWidget);
    expect(find.text('Prueba de menú'), findsOneWidget);
    expect(find.text('Será el 5 de noviembre.'), findsOneWidget);
  });

  testWidgets('muestra los pendientes con su fecha límite', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          tareas: [
            PortalTarea(
              title: 'Elegir el menú',
              dueDate: DateTime.utc(2026, 11, 5),
              done: false,
            ),
            PortalTarea(title: 'Enviar lista de invitados', done: true),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pendientes'), findsOneWidget);
    expect(find.text('Elegir el menú'), findsOneWidget);
    expect(find.text('Para el 5 nov 2026'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
  });

  testWidgets('muestra su plan de pagos', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          pagos: [
            PortalPago(
              concept: 'Anticipo',
              amount: 500000,
              dueDate: DateTime.utc(2026, 11, 1),
              paid: true,
            ),
            PortalPago(
              concept: 'Liquidación',
              amount: 800000,
              dueDate: DateTime.utc(2026, 12, 1),
              paid: false,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mis pagos'), findsOneWidget);
    expect(find.text('Pagado'), findsOneWidget);
    expect(find.text('Vence el 1 dic 2026'), findsOneWidget);
    expect(find.text(r'$8,000.00'), findsOneWidget);
  });

  testWidgets('avisa que su propuesta está en revisión', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cambio: PortalCambio(
            description: '120 invitados · Pollo',
            total: 5800000,
            createdAt: DateTime.utc(2026, 10, 20),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu cotización está en revisión'), findsOneWidget);
    expect(find.text('120 invitados · Pollo'), findsOneWidget);
    expect(find.text(r'$58,000.00'), findsOneWidget);
  });

  testWidgets('un módulo apagado desaparece y uno cerrado queda en lectura', (
    tester,
  ) async {
    final cot = _cotizacion().copyWith(status: EstadoCotizacion.enviada);
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: QuoteDetail(quote: cot, lines: [], costsHidden: true),
          modulos: [
            PortalModulo(
              module: ModuloPortal.invitados,
              active: false,
              readOnly: false,
            ),
            PortalModulo(
              module: ModuloPortal.cotizador,
              active: true,
              readOnly: true,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mis invitados'), findsNothing);
    expect(find.text('Aceptar cotización'), findsNothing);
    expect(find.text('Tu cotización'), findsOneWidget);
  });
}
