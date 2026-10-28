import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

/// Lee un CSV (comas, comillas dobles escapadas con `""`) a filas de texto.
List<List<String>> csvAFilas(String csv) {
  final filas = <List<String>>[];
  var fila = <String>[];
  final celda = StringBuffer();
  var entreComillas = false;
  var hayAlgo = false;
  void cerrarCelda() {
    fila.add(celda.toString());
    celda.clear();
  }

  void cerrarFila() {
    cerrarCelda();
    filas.add(fila);
    fila = <String>[];
    hayAlgo = false;
  }

  for (var i = 0; i < csv.length; i++) {
    final c = csv[i];
    if (entreComillas) {
      if (c == '"') {
        if (i + 1 < csv.length && csv[i + 1] == '"') {
          celda.write('"');
          i++;
        } else {
          entreComillas = false;
        }
      } else {
        celda.write(c);
      }
    } else if (c == '"') {
      entreComillas = true;
      hayAlgo = true;
    } else if (c == ',') {
      cerrarCelda();
      hayAlgo = true;
    } else if (c == '\n') {
      cerrarFila();
    } else if (c != '\r') {
      celda.write(c);
      hayAlgo = true;
    }
  }
  if (hayAlgo || celda.isNotEmpty) cerrarFila();
  return filas;
}

String _escapar(String v) => v
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

/// Letra de columna de Excel: 0 → A, 25 → Z, 26 → AA.
String columnaExcel(int i) {
  var n = i;
  var s = '';
  do {
    s = String.fromCharCode(65 + n % 26) + s;
    n = n ~/ 26 - 1;
  } while (n >= 0);
  return s;
}

/// Un `.xlsx` con una hoja. Los números se guardan como número y el resto
/// como texto, para que Excel pueda sumar y ordenar. La primera fila va en
/// negritas.
Uint8List generarXlsx(List<List<String>> filas, {String hoja = 'Datos'}) {
  final datos = StringBuffer();
  for (var r = 0; r < filas.length; r++) {
    datos.write('<row r="${r + 1}">');
    for (var c = 0; c < filas[r].length; c++) {
      final ref = '${columnaExcel(c)}${r + 1}';
      final v = filas[r][c];
      final estilo = r == 0 ? ' s="1"' : '';
      final numero = r > 0 && RegExp(r'^-?\d+(\.\d+)?$').hasMatch(v);
      if (numero) {
        datos.write('<c r="$ref"$estilo><v>$v</v></c>');
      } else {
        datos.write(
          '<c r="$ref" t="inlineStr"$estilo>'
          '<is><t xml:space="preserve">${_escapar(v)}</t></is></c>',
        );
      }
    }
    datos.write('</row>');
  }

  const cabecera = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
  final archivos = <String, String>{
    '[Content_Types].xml':
        '$cabecera<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
        '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
        '</Types>',
    '_rels/.rels':
        '$cabecera<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
        '</Relationships>',
    'xl/workbook.xml':
        '$cabecera<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
        'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        '<sheets><sheet name="${_escapar(hoja)}" sheetId="1" r:id="rId1"/></sheets></workbook>',
    'xl/_rels/workbook.xml.rels':
        '$cabecera<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
        '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
        '</Relationships>',
    'xl/styles.xml':
        '$cabecera<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
        '<fonts count="2"><font><sz val="11"/><name val="Calibri"/></font>'
        '<font><b/><sz val="11"/><name val="Calibri"/></font></fonts>'
        '<fills count="2"><fill><patternFill patternType="none"/></fill>'
        '<fill><patternFill patternType="gray125"/></fill></fills>'
        '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
        '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
        '<cellXfs count="2"><xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
        '<xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/></cellXfs>'
        '</styleSheet>',
    'xl/worksheets/sheet1.xml':
        '$cabecera<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
        '<sheetData>$datos</sheetData></worksheet>',
  };

  final zip = Archive();
  archivos.forEach((nombre, contenido) {
    final bytes = utf8.encode(contenido);
    zip.addFile(ArchiveFile(nombre, bytes.length, bytes));
  });
  return Uint8List.fromList(ZipEncoder().encode(zip));
}
