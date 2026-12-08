@TestOn('browser')
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:aether_app/shared/widgets/acciones_recibo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:printing/printing_web.dart';

@JS('document')
external JSObject get _documento;

void main() {
  PrintingPlugin.registerWith(webPluginRegistrar);

  testWidgets('descargar el recibo activa un enlace PDF en el documento', (
    tester,
  ) async {
    String? url;
    final escuchar = ((JSObject evento) {
      final destino = evento.getProperty<JSObject?>('target'.toJS);
      if (destino?.getProperty<JSString?>('download'.toJS)?.toDart !=
          'recibo-anticipo.pdf') {
        return;
      }
      url = destino!.getProperty<JSString>('href'.toJS).toDart;
      evento.callMethod<JSAny?>('preventDefault'.toJS);
    }).toJS;
    _documento.callMethod<JSAny?>(
      'addEventListener'.toJS,
      'click'.toJS,
      escuchar,
    );
    addTearDown(() {
      _documento.callMethod<JSAny?>(
        'removeEventListener'.toJS,
        'click'.toJS,
        escuchar,
      );
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AccionesRecibo(
            concepto: 'Anticipo',
            generarPdf: () async => Uint8List.fromList('%PDF-1.7'.codeUnits),
          ),
        ),
      ),
    );
    await tester.tap(find.byTooltip('Opciones del recibo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descargar recibo'));
    await tester.pumpAndSettle();

    expect(url, startsWith('blob:'));
  });
}
