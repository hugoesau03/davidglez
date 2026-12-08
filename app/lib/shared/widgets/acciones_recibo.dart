import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

enum _AccionRecibo { descargar, compartir }

class AccionesRecibo extends StatefulWidget {
  const AccionesRecibo({
    super.key,
    required this.concepto,
    required this.generarPdf,
  });

  final String concepto;
  final Future<Uint8List> Function() generarPdf;

  @override
  State<AccionesRecibo> createState() => _AccionesReciboState();
}

class _AccionesReciboState extends State<AccionesRecibo> {
  bool _ocupado = false;

  Future<void> _ejecutar(_AccionRecibo accion) async {
    const mimeType = 'application/pdf';
    final concepto = widget.concepto.trim().toLowerCase().replaceAll(
      RegExp(r'[^a-z0-9áéíóúüñ]+'),
      '-',
    );
    final archivo = 'recibo-$concepto.pdf';
    final caja = context.findRenderObject() as RenderBox?;
    final origen = caja == null
        ? null
        : caja.localToGlobal(Offset.zero) & caja.size;
    setState(() => _ocupado = true);
    try {
      final bytes = await widget.generarPdf();
      if (!mounted) return;
      switch (accion) {
        case _AccionRecibo.descargar:
          if (kIsWeb) {
            // En web, Printing descarga el PDF desde un enlace en el documento.
            final descargado = await Printing.sharePdf(
              bytes: bytes,
              filename: archivo,
            );
            if (!descargado && mounted) _mostrarError(accion);
          } else {
            await FilePicker.saveFile(
              fileName: archivo,
              bytes: bytes,
              mimeType: mimeType,
            );
          }
        case _AccionRecibo.compartir:
          final resultado = await SharePlus.instance.share(
            ShareParams(
              files: [XFile.fromData(bytes, mimeType: mimeType, name: archivo)],
              fileNameOverrides: [archivo],
              sharePositionOrigin: origen,
              downloadFallbackEnabled: false,
            ),
          );
          if (resultado.status == ShareResultStatus.unavailable && mounted) {
            _mostrarError(accion);
          }
      }
    } on Object {
      if (mounted) _mostrarError(accion);
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  void _mostrarError(_AccionRecibo accion) {
    final mensaje = switch (accion) {
      _AccionRecibo.descargar => 'No pudimos descargar el recibo.',
      _AccionRecibo.compartir =>
        'No pudimos compartir el recibo desde aquí. Puedes descargarlo y adjuntarlo.',
    };
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) => PopupMenuButton<_AccionRecibo>(
    tooltip: 'Opciones del recibo',
    icon: const Icon(Icons.receipt_long_outlined),
    enabled: !_ocupado,
    onSelected: _ejecutar,
    itemBuilder: (_) => const [
      PopupMenuItem(
        value: _AccionRecibo.descargar,
        child: Text('Descargar recibo'),
      ),
      PopupMenuItem(
        value: _AccionRecibo.compartir,
        child: Text('Compartir recibo'),
      ),
    ],
  );
}
