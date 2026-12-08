import 'dart:convert';

import 'package:aether_app/shared/pdf_recibo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('genera un recibo PDF válido', () async {
    final bytes = await generarPdfRecibo(
      planeador: 'Eventos Aurora',
      concepto: 'Anticipo',
      monto: 1050000,
      fechaPago: DateTime.utc(2027, 1, 10),
      tipoEvento: 'Boda',
      fechaEvento: DateTime.utc(2027, 5, 10),
      metodo: 'transferencia',
      cliente: 'Ana López',
      folio: 'A1B2C3D4',
    );

    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });
}
