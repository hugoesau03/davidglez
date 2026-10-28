import 'dart:convert';

import 'package:aether_app/shared/xlsx.dart';
import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('csvAFilas lee comillas, comas y saltos dentro de comillas', () {
    final f = csvAFilas('a,b\n"Ana, ""la"" mejor",12.50\n"x\ny",\n');
    expect(f, [
      ['a', 'b'],
      ['Ana, "la" mejor', '12.50'],
      ['x\ny', ''],
    ]);
    expect(csvAFilas(''), isEmpty);
  });

  test('columnaExcel cuenta como Excel', () {
    expect(columnaExcel(0), 'A');
    expect(columnaExcel(25), 'Z');
    expect(columnaExcel(26), 'AA');
    expect(columnaExcel(27), 'AB');
  });

  test('generarXlsx arma un zip válido con texto, números y negritas', () {
    final bytes = generarXlsx([
      ['Cliente', 'Monto'],
      ['Ana & Luis <ok>', '1234.50'],
    ], hoja: 'Eventos');
    final zip = ZipDecoder().decodeBytes(bytes);
    final nombres = zip.files.map((f) => f.name).toSet();
    expect(
      nombres,
      containsAll([
        '[Content_Types].xml',
        'xl/workbook.xml',
        'xl/worksheets/sheet1.xml',
        'xl/styles.xml',
      ]),
    );
    final hoja = utf8.decode(zip.findFile('xl/worksheets/sheet1.xml')!.content);
    expect(hoja, contains('Ana &amp; Luis &lt;ok&gt;'));
    expect(hoja, contains('<c r="B2"><v>1234.50</v></c>'));
    expect(hoja, contains('r="A1" t="inlineStr" s="1"'));
    expect(
      utf8.decode(zip.findFile('xl/workbook.xml')!.content),
      contains('name="Eventos"'),
    );
  });
}
