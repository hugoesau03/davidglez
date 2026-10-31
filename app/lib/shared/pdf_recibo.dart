import 'dart:typed_data';

import 'package:dominio/dominio.dart' as dom;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Recibo de un pago con la marca del planeador. Nunca incluye costos ni
/// márgenes: solo lo que el cliente puede ver.
Future<Uint8List> generarPdfRecibo({
  required String planeador,
  required String concepto,
  required int monto,
  required DateTime fechaPago,
  required String tipoEvento,
  required DateTime fechaEvento,
  String? metodo,
  String? cliente,
  String? folio,
  PdfColor color = const PdfColor.fromInt(0xFFA9781F),
}) {
  pw.Widget fila(String etiqueta, String valor) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 3),
    child: pw.Row(
      children: [
        pw.SizedBox(
          width: 130,
          child: pw.Text(
            etiqueta,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ),
        pw.Expanded(child: pw.Text(valor)),
      ],
    ),
  );

  final doc = pw.Document(title: 'Recibo · $planeador', author: planeador);
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            planeador,
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
              color: color,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text('Recibo de pago${folio == null ? '' : ' · Folio $folio'}'),
          pw.Divider(color: color),
          pw.SizedBox(height: 8),
          if (cliente != null) fila('Recibimos de', cliente),
          fila('Concepto', concepto),
          fila('Monto', dom.formatoMxn(monto)),
          fila('Fecha de pago', dom.formatoFechaEvento(fechaPago)),
          if (metodo != null && metodo.isNotEmpty) fila('Método', metodo),
          fila(
            'Evento',
            '$tipoEvento · ${dom.formatoFechaEvento(fechaEvento)}',
          ),
          pw.SizedBox(height: 24),
          pw.Text(
            'Gracias por tu pago. Pesos mexicanos.',
            style: const pw.TextStyle(fontSize: 9),
          ),
        ],
      ),
    ),
  );
  return doc.save();
}

/// Genera el recibo y abre el diálogo de guardar o compartir.
Future<void> compartirPdfRecibo({
  required String planeador,
  required String concepto,
  required int monto,
  required DateTime fechaPago,
  required String tipoEvento,
  required DateTime fechaEvento,
  String? metodo,
  String? cliente,
  String? folio,
  int? colorPrimario,
}) async {
  final bytes = await generarPdfRecibo(
    planeador: planeador,
    concepto: concepto,
    monto: monto,
    fechaPago: fechaPago,
    tipoEvento: tipoEvento,
    fechaEvento: fechaEvento,
    metodo: metodo,
    cliente: cliente,
    folio: folio,
    color: colorPrimario == null
        ? const PdfColor.fromInt(0xFFA9781F)
        : PdfColor.fromInt(colorPrimario),
  );
  await Printing.sharePdf(
    bytes: bytes,
    filename: 'recibo-${concepto.toLowerCase().replaceAll(' ', '-')}.pdf',
  );
}
