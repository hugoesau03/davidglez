import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../features/panel/presentation/etiquetas_evento.dart';
import 'pdf_cotizacion.dart';

/// Genera el PDF de la cotización y abre el diálogo de guardar o compartir
/// (funciona en web, Android e iOS).
Future<void> compartirPdfCotizacion({
  required String planeador,
  required String tipoEvento,
  required DateTime fechaEvento,
  required QuoteDetail detalle,
  int? colorPrimario,
}) async {
  final bytes = await generarPdfCotizacion(
    planeador: planeador,
    tipoEvento: etiquetaTipoEvento(tipoEvento),
    fechaEvento: fechaEvento,
    detalle: detalle,
    color: colorPrimario == null
        ? const PdfColor.fromInt(0xFF6D28D9)
        : PdfColor.fromInt(colorPrimario),
  );
  await Printing.sharePdf(
    bytes: bytes,
    filename:
        'cotizacion-v${detalle.quote.version}-${dom.formatoFechaEvento(fechaEvento).replaceAll(' ', '-')}.pdf',
  );
}
