import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

String carpetaInspiracion(Event evento) =>
    'tenants/${evento.tenantId}/eventos/${evento.id}/inspiracion/';

Future<FotoPorSubir> prepararInspiracion(
  Session session,
  Event evento,
  String nombre,
  int bytes,
) async {
  final extension = nombre.split('.').last.toLowerCase();
  if (!{'jpg', 'jpeg', 'png', 'webp'}.contains(extension) ||
      bytes <= 0 ||
      bytes > 8 * 1024 * 1024) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Sube una foto JPG, PNG o WEBP de hasta 8 MB.',
    );
  }
  final path = '${carpetaInspiracion(evento)}${const Uuid().v4()}.$extension';
  final descripcion = await session.storage.createUploadDescription(
    storageId: 'public',
    path: path,
    options: UploadOptions(
      maxFileSize: 8 * 1024 * 1024,
      contentLength: bytes,
      preventOverwrite: true,
    ),
  );
  return FotoPorSubir(path: path, uploadDescription: descripcion);
}

Future<String> confirmarInspiracion(
  Session session,
  Event evento,
  String path,
) async {
  if (!path.startsWith(carpetaInspiracion(evento)) ||
      path.contains('..') ||
      (!await session.storage.fileExists(storageId: 'public', path: path) &&
          !await session.storage.verifyUpload(
            storageId: 'public',
            path: path,
          ))) {
    throw AetherException(
      code: 'invalid_request',
      message: 'La foto de inspiración no está disponible para este evento.',
    );
  }
  return (await session.storage.publicDownloadUrl(
    storageId: 'public',
    path: path,
  )).toString();
}

Future<void> validarInspiracion(
  Session session,
  Event evento,
  List<String> fotos,
) async {
  if (fotos.length > 10) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Puedes adjuntar hasta 10 fotos por servicio.',
    );
  }
  for (final foto in fotos) {
    final uri = Uri.tryParse(foto);
    final path = uri?.queryParameters['path'];
    if (path == null ||
        await confirmarInspiracion(session, evento, path) != foto) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Adjunta fotos subidas desde este evento.',
      );
    }
  }
}
