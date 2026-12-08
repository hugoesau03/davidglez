import 'package:aether_app/features/panel/presentation/comparar_cotizaciones.dart';
import 'package:aether_app/features/panel/presentation/dialogo_editar_evento.dart';
import 'package:aether_app/features/panel/presentation/seccion_invitados.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

QuoteLine _linea(String nombre, int importe, {int cantidad = 1}) => QuoteLine(
  tenantId: _id,
  quoteId: _id,
  categoryId: _id,
  categoryName: 'Banquete',
  fieldId: _id,
  fieldLabel: 'Menú',
  optionId: UuidValue.fromString(
    '01a1662e-18a6-7d46-ab6f-34358e4a${(nombre.codeUnitAt(0) * 100 + nombre.length).toRadixString(16).padLeft(4, '0')}',
  ),
  optionName: nombre,
  unit: UnidadCobro.fijo,
  quantity: cantidad,
  unitPrice: importe,
  amount: importe,
  unitCost: 0,
  totalCost: 0,
);

QuoteDetail _detalle(int version, int total, List<QuoteLine> lineas) =>
    QuoteDetail(
      quote: Quote(
        id: _id,
        tenantId: _id,
        eventId: _id,
        formId: _id,
        version: version,
        eventDate: DateTime.utc(2027, 5, 10),
        eventType: 'boda',
        guests: 100,
        selectedCategoryIds: [],
        singleAnswers: {},
        multipleAnswers: {},
        quantityAnswers: {},
        ivaIncluido: false,
        adjustments: [],
        subtotal: total,
        base: total,
        iva: 0,
        total: total,
        estimatedCost: 0,
        tables: 10,
        tableCapacity: 10,
      ),
      lines: lineas,
      costsHidden: false,
    );

EventDetail _evento() => EventDetail(
  id: _id,
  type: 'boda',
  date: DateTime.utc(2027, 5, 10),
  status: EstadoEvento.confirmado,
  clientId: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0999'),
  clientName: 'Ana López',
  clientPhone: '+525512345678',
  guests: 100,
);

void main() {
  test('compararVersiones detecta nuevas, quitadas, cambiadas y total', () {
    final v1 = _detalle(1, 1000, [_linea('Pollo', 600), _linea('Res', 400)]);
    final v2 = _detalle(2, 1500, [_linea('Pollo', 900), _linea('Postre', 600)]);

    final d = compararVersiones(v1, v2);

    expect(d.map((x) => x.concepto), ['Pollo', 'Postre', 'Res', 'Total']);
    expect(d[0].cambio, 300);
    expect(d[1].antes, isNull);
    expect(d[2].despues, isNull);
    expect(d.last.cambio, 500);
    expect(compararVersiones(v1, v1), isEmpty);
  });

  testWidgets('el diálogo de comparar muestra los cambios', (tester) async {
    final v1 = _detalle(1, 1000, [_linea('Pollo', 600)]);
    final v2 = _detalle(2, 1500, [_linea('Pollo', 1100)]);
    await tester.pumpWidget(
      MaterialApp(home: DialogoComparar(versiones: [v2, v1])),
    );

    expect(find.text('Comparar versiones'), findsOneWidget);
    expect(find.text('Pollo'), findsOneWidget);
    expect(find.text(r'+$5.00'), findsWidgets);
  });

  testWidgets('editar el evento valida invitados y entrega los datos', (
    tester,
  ) async {
    DatosEvento? datos;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => datos = await showDialog(
              context: context,
              builder: (_) =>
                  DialogoEditarEvento(evento: _evento(), equipo: const []),
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Invitados'), '0');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Guardar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(find.widgetWithText(TextField, 'Invitados'), '150');
    await tester.enterText(find.widgetWithText(TextField, 'Lugar'), 'Jardín');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    expect(datos?.invitados, 150);
    expect(datos?.lugar, 'Jardín');
    expect(datos?.clienteNombre, 'Ana López');
  });

  test('csvDeInvitados escapa y trae mesa y estado', () {
    final csv = csvDeInvitados([
      InvitadoInfo(
        guest: Guest(
          tenantId: _id,
          eventId: _id,
          name: 'Ana, "la" mejor',
          phone: '+525512345678',
          seatsAssigned: 4,
          seatsConfirmed: 3,
          tableLabel: '5',
          rsvp: EstadoRsvp.confirmado,
        ),
        token: 't',
        entered: 0,
      ),
    ]).split(String.fromCharCode(10));

    expect(csv.first, startsWith('Nombre,Teléfono'));
    expect(csv.last, '"Ana, ""la"" mejor",+525512345678,4,3,5,Confirmado');
  });
}
