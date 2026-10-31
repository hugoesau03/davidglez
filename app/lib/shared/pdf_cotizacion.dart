import 'dart:typed_data';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// PDF de una cotización con la marca del planeador. Nunca incluye costos:
/// solo lo que el cliente puede ver (ver CLAUDE.md sección 13).
Future<Uint8List> generarPdfCotizacion({
  required String planeador,
  required String tipoEvento,
  required DateTime fechaEvento,
  required QuoteDetail detalle,
  PdfColor color = const PdfColor.fromInt(0xFFA9781F),
}) {
  final q = detalle.quote;
  final porCategoria = <String, List<QuoteLine>>{};
  for (final l in detalle.lines) {
    porCategoria.putIfAbsent(l.categoryName, () => []).add(l);
  }

  pw.Widget fila(String izquierda, String derecha, {bool fuerte = false}) {
    final estilo = pw.TextStyle(
      fontWeight: fuerte ? pw.FontWeight.bold : pw.FontWeight.normal,
    );
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(child: pw.Text(izquierda, style: estilo)),
          pw.Text(derecha, style: estilo),
        ],
      ),
    );
  }

  final doc = pw.Document(title: 'Cotización · $planeador', author: planeador);
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      build: (_) => [
        pw.Text(
          planeador,
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: color,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text('Cotización · versión ${q.version}'),
        pw.Text(
          '$tipoEvento · ${dom.formatoFechaEvento(fechaEvento)} · '
          '${q.guests} invitados',
        ),
        pw.Divider(color: color),
        for (final e in porCategoria.entries) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            e.key,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          for (final l in e.value)
            fila(
              l.quantity > 1 ? '${l.optionName} × ${l.quantity}' : l.optionName,
              dom.formatoMxn(l.amount),
            ),
        ],
        pw.Divider(),
        fila('Subtotal', dom.formatoMxn(q.subtotal)),
        for (final a in q.adjustments) fila(a.name, dom.formatoMxn(a.amount)),
        fila('IVA', dom.formatoMxn(q.iva)),
        fila('Total', dom.formatoMxn(q.total), fuerte: true),
        pw.SizedBox(height: 16),
        pw.Text(
          'Precios en pesos mexicanos. Cotización vigente por 15 días.',
          style: const pw.TextStyle(fontSize: 9),
        ),
      ],
    ),
  );
  return doc.save();
}
