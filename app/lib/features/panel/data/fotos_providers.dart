import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:aether_client/aether_client.dart';

import '../../../shared/servidor.dart';

/// Una foto elegida en el dispositivo, lista para subir.
typedef FotoElegida = ({String nombre, Uint8List bytes});

/// Abre la galería (o el explorador en web) para elegir hasta [maximo] fotos.
/// Vacía si la persona cancela. Los tests lo reemplazan.
final elegirFotosProvider =
    Provider<Future<List<FotoElegida>> Function(int maximo)>(
      (ref) => (maximo) async {
        final elegidas = await ImagePicker().pickMultiImage(
          // Se reducen en el dispositivo para que suban rápido por celular.
          maxWidth: 2000,
          maxHeight: 2000,
          imageQuality: 85,
          limit: maximo > 1 ? maximo : null,
        );
        return [
          for (final f in elegidas.take(maximo))
            (nombre: f.name, bytes: await f.readAsBytes()),
        ];
      },
    );

/// Sube una foto del catálogo (opción) y devuelve su link público. Los tests
/// lo reemplazan.
final subirFotoProvider = Provider<Future<String> Function(FotoElegida foto)>(
  (ref) =>
      (foto) => _subir(foto, 'opcion'),
);

/// Sube la foto de un artículo del inventario y devuelve su link público.
/// Los tests lo reemplazan.
final subirFotoArticuloProvider =
    Provider<Future<String> Function(FotoElegida foto)>(
      (ref) =>
          (foto) => _subir(foto, 'articulo'),
    );

/// Sube el logo del planeador y devuelve su link público. Los tests lo
/// reemplazan.
final subirLogoProvider = Provider<Future<String> Function(FotoElegida foto)>(
  (ref) =>
      (foto) => _subir(foto, 'logo'),
);

/// Abre la galería para elegir el logo; nulo si se cancela. Los tests lo
/// reemplazan.
final elegirLogoProvider = Provider<Future<FotoElegida?> Function()>(
  (ref) => () async {
    final f = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      // Un logo no necesita más; se conserva la transparencia del PNG.
      maxWidth: 1024,
      maxHeight: 1024,
    );
    return f == null ? null : (nombre: f.name, bytes: await f.readAsBytes());
  },
);

/// Pide permiso al servidor, sube directo al almacenamiento y confirma.
Future<String> _subir(FotoElegida foto, String uso) async {
  final permiso = await client.fotos.prepararSubida(
    foto.nombre,
    foto.bytes.length,
    uso,
  );
  final subida = await FileUploader(
    permiso.uploadDescription,
  ).uploadByteData(ByteData.sublistView(foto.bytes));
  if (!subida) {
    throw const FotoNoSubida();
  }
  return client.fotos.confirmarSubida(permiso.path);
}

class FotoNoSubida implements Exception {
  const FotoNoSubida();
}
