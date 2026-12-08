import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_pagos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _pagoId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

EventPayment _pago({bool pagado = false}) => EventPayment(
  id: _pagoId,
  tenantId: _evento,
  eventId: _evento,
  concept: 'Anticipo',
  amount: 500000,
  dueDate: DateTime.utc(2027, 1, 10),
  status: pagado ? EstadoPago.pagado : EstadoPago.pendiente,
  method: pagado ? 'efectivo' : null,
);

ResumenPagos _resumen(List<EventPayment> pagos, {int vencido = 0}) =>
    ResumenPagos(
      payments: pagos,
      planned: 500000,
      paid: pagos.any((p) => p.status == EstadoPago.pagado) ? 500000 : 0,
      pending: pagos.any((p) => p.status == EstadoPago.pagado) ? 0 : 500000,
      overdue: vencido,
    );

class _Falsa implements GestionPagos {
  String? metodo;

  @override
  Future<void> agregar(UuidValue e, String c, int m, DateTime v) async {}

  @override
  Future<void> registrar(UuidValue e, UuidValue p, String m) async =>
      metodo = m;

  bool plan = false;
  bool recordado = false;

  @override
  Future<void> enviarRecordatorio(UuidValue p) async => recordado = true;

  @override
  Future<void> generarPlanBase(UuidValue e) async => plan = true;

  @override
  Future<void> eliminar(UuidValue e, UuidValue p) async {}
}

Widget _app(ResumenPagos resumen, {GestionPagos? gestion}) => ProviderScope(
  overrides: [
    pagosProvider.overrideWith((ref, id) async => resumen),
    eventoDetalleProvider.overrideWith(
      (ref, id) async => EventDetail(
        id: id,
        type: 'boda',
        date: DateTime.utc(2027, 1, 10),
        status: EstadoEvento.cotizado,
        clientId: _evento,
        clientName: 'Ana',
        guests: 100,
      ),
    ),
    if (gestion != null) gestionPagosProvider.overrideWithValue(gestion),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: Navigator(
      onGenerateRoute: (_) => MaterialPageRoute<void>(
        builder: (_) => Consumer(
          builder: (context, ref, child) {
            ref.watch(eventoDetalleProvider(_evento));
            return Scaffold(body: SeccionPagos(eventoId: _evento));
          },
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('sin plan se puede generar el plan base', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app(_resumen([]), gestion: falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Generar plan base'));
    await tester.pumpAndSettle();

    expect(falsa.plan, isTrue);
  });

  testWidgets('sin plan explica que aún no hay', (tester) async {
    await tester.pumpWidget(_app(_resumen([])));
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay plan de pagos.'), findsOneWidget);
  });

  testWidgets('muestra totales y resalta lo vencido', (tester) async {
    await tester.pumpWidget(_app(_resumen([_pago()], vencido: 500000)));
    await tester.pumpAndSettle();

    expect(find.text(r'Anticipo · $5,000.00'), findsOneWidget);
    expect(find.text(r'Pendiente $5,000.00'), findsOneWidget);
    expect(find.text(r'Vencido $5,000.00'), findsOneWidget);
  });

  testWidgets('registrar pago pregunta el método y avisa al servidor', (
    tester,
  ) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app(_resumen([_pago()]), gestion: falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Registrar pago'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('transferencia'));
    await tester.pumpAndSettle();

    expect(falsa.metodo, 'transferencia');
    expect(find.byType(SimpleDialog), findsNothing);
    expect(find.text('¿Confirmar el evento?'), findsOneWidget);

    await tester.tap(find.text('Todavía no'));
    await tester.pumpAndSettle();

    expect(find.text('¿Confirmar el evento?'), findsNothing);
    expect(find.byType(SeccionPagos), findsOneWidget);
  });

  testWidgets('un pago cobrado ya no ofrece registrar ni eliminar', (
    tester,
  ) async {
    await tester.pumpWidget(_app(_resumen([_pago(pagado: true)])));
    await tester.pumpAndSettle();

    expect(find.text('Pagado (efectivo)'), findsOneWidget);
    expect(find.text('Registrar pago'), findsNothing);
    expect(find.byTooltip('Eliminar pago'), findsNothing);
    await tester.tap(find.byTooltip('Opciones del recibo'));
    await tester.pumpAndSettle();
    expect(find.text('Descargar recibo'), findsOneWidget);
    expect(find.text('Compartir recibo'), findsOneWidget);
  });
}
