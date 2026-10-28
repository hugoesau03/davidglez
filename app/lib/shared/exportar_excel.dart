import 'package:share_plus/share_plus.dart';

import 'xlsx.dart';

/// Convierte un CSV en `.xlsx` y abre el diálogo de guardar o compartir
/// (funciona en web, Android e iOS).
Future<void> compartirExcelDeCsv({
  required String csv,
  required String nombreArchivo,
  String hoja = 'Datos',
}) async {
  final bytes = generarXlsx(csvAFilas(csv), hoja: hoja);
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(
          bytes,
          mimeType:
              'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          name: '$nombreArchivo.xlsx',
        ),
      ],
      fileNameOverrides: ['$nombreArchivo.xlsx'],
    ),
  );
}
