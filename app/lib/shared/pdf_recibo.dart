import 'dart:typed_data';

import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart' show networkImage;

Future<({pw.ImageProvider? imagen, bool fondoOscuro})> _logoRecibo(
  String? claro,
  String? oscuro,
) async {
  for (final (url, fondoOscuro) in [(claro, false), (oscuro, true)]) {
    final uri = url == null ? null : Uri.tryParse(url);
    if (uri == null || !{'http', 'https'}.contains(uri.scheme)) continue;
    try {
      return (
        imagen: await networkImage(
          uri.toString(),
        ).timeout(const Duration(seconds: 2)),
        fondoOscuro: fondoOscuro,
      );
    } on Object {
      // El nombre identifica al planeador si no se puede cargar el logo.
    }
  }
  return (imagen: null, fondoOscuro: false);
}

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
  int? colorPrimario,
  String? logoUrl,
  String? logoOnLightUrl,
}) async {
  final logoPendiente = _logoRecibo(logoOnLightUrl, logoUrl);
  final regular = await rootBundle.load(
    'assets/recibo/PlusJakartaSans-Regular.ttf',
  );
  final bold = await rootBundle.load('assets/recibo/PlusJakartaSans-Bold.ttf');
  final titulo = await rootBundle.load(
    'assets/recibo/PetitFormalScript-Regular.ttf',
  );
  final logo = await logoPendiente;
  final color = PdfColor.fromInt(colorPrimario ?? 0xFFA9781F);
  const tinta = PdfColor.fromInt(0xFF222125);
  const gris = PdfColor.fromInt(0xFF5C5862);
  const linea = PdfColor.fromInt(0xFFE2DFE5);
  const fondo = PdfColor.fromInt(0xFFF6F4F7);
  final marca = pw.Font.ttf(titulo);
  final negrita = pw.TextStyle(color: tinta, fontWeight: pw.FontWeight.bold);

  pw.Widget fila(String etiqueta, String valor) => pw.Container(
    padding: const pw.EdgeInsets.symmetric(vertical: 10),
    decoration: const pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: linea, width: 0.6)),
    ),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 114,
          child: pw.Text(etiqueta, style: const pw.TextStyle(color: gris)),
        ),
        pw.Expanded(child: pw.Text(valor, style: negrita)),
      ],
    ),
  );

  final doc = pw.Document(
    title: 'Recibo de pago · $planeador',
    author: planeador,
    theme: pw.ThemeData.withFont(
      base: pw.Font.ttf(regular),
      bold: pw.Font.ttf(bold),
    ),
  );
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(45),
      build: (_) => [
        pw.Container(height: 4, color: color),
        pw.SizedBox(height: 25),
        pw.Row(
          children: [
            if (logo.imagen != null) ...[
              pw.Container(
                width: 100,
                height: 70,
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: logo.fondoOscuro ? tinta : PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Image(logo.imagen!, fit: pw.BoxFit.contain),
              ),
              pw.SizedBox(width: 18),
            ],
            pw.Expanded(
              child: pw.Text(
                planeador,
                style: pw.TextStyle(font: marca, fontSize: 24, color: tinta),
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 30),
        pw.Text('Recibo de pago', style: negrita.copyWith(fontSize: 27)),
        if (folio != null)
          pw.Text('Folio $folio', style: const pw.TextStyle(color: gris)),
        pw.SizedBox(height: 16),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.symmetric(vertical: 17, horizontal: 20),
          decoration: pw.BoxDecoration(
            color: fondo,
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Monto recibido · MXN',
                style: const pw.TextStyle(color: gris),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                dom.formatoMxn(monto),
                style: negrita.copyWith(fontSize: 31),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 16),
        if (cliente != null && cliente.isNotEmpty)
          fila('Recibimos de', cliente),
        fila('Concepto', concepto),
        fila('Fecha de pago', dom.formatoFechaEvento(fechaPago)),
        if (metodo != null && metodo.isNotEmpty) fila('Método', metodo),
        fila('Evento', '$tipoEvento · ${dom.formatoFechaEvento(fechaEvento)}'),
        pw.SizedBox(height: 24),
        pw.Text(
          'Gracias por tu pago.',
          style: const pw.TextStyle(color: gris, fontSize: 10),
        ),
      ],
    ),
  );
  return doc.save();
}
