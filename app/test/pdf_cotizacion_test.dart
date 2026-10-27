import 'dart:convert';

import 'package:aether_app/shared/pdf_cotizacion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

QuoteDetail _detalle() => QuoteDetail(
  quote: Quote(
    id: _id,
    tenantId: _id,
    eventId: _id,
    formId: _id,
    version: 2,
    status: EstadoCotizacion.enviada,
    eventDate: DateTime.utc(2027, 5, 10),
    eventType: 'boda',
    guests: 100,
    selectedCategoryIds: [],
    singleAnswers: {},
    multipleAnswers: {},
    quantityAnswers: {},
    ivaIncluido: false,
    adjustments: [
      QuoteResultAdjustment(name: 'Recargo sábado', amount: 350000),
    ],
    subtotal: 3500000,
    base: 3850000,
    iva: 616000,
    total: 4466000,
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
      optionId: _id,
      optionName: 'Pollo en salsa',
      unit: UnidadCobro.invitado,
      quantity: 100,
      unitPrice: 35000,
      amount: 3500000,
      unitCost: 0,
      totalCost: 0,
    ),
  ],
  costsHidden: true,
);

void main() {
  test('genera un PDF válido con la marca del planeador', () async {
    final bytes = await generarPdfCotizacion(
      planeador: 'Eventos Aurora',
      tipoEvento: 'Boda',
      fechaEvento: DateTime.utc(2027, 5, 10),
      detalle: _detalle(),
    );

    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });
}
