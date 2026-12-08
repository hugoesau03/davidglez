import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Subida de fotos del catálogo (opciones de cotización). La app pide permiso,
/// sube el archivo directo al almacenamiento público y luego confirma; el
/// servidor nunca recibe la foto dentro de la petición (ver CLAUDE.md
/// sección 2: archivos en almacenamiento con URL).
class FotosEndpoint extends Endpoint {
  static const _almacen = 'public';
  static const maximoBytes = 8 * 1024 * 1024;
  static const _extensiones = {'jpg', 'jpeg', 'png', 'webp'};

  /// Para qué es la foto y en qué carpeta del tenant queda.
  static const _carpetas = {
    'opcion': 'opciones',
    'logo': 'logo',
    'articulo': 'inventario',
  };

  @override
  bool get requireLogin => true;

  /// Reserva un lugar para la foto [nombre] de [bytes] bytes, dentro de la
  /// carpeta del tenant. [uso] es "opcion" (catálogo), "logo" (marca) o
  /// "articulo" (inventario). Cada uso pide su permiso.
  Future<FotoPorSubir> prepararSubida(
    Session session,
    String nombre,
    int bytes,
    String uso,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(_puede(ctx, uso));
    final carpeta = _carpetas[uso];
    if (carpeta == null) {
      throw AetherException(
        code: 'invalid_request',
        message: 'No reconocemos para qué es la foto.',
      );
    }
    final punto = nombre.lastIndexOf('.');
    final extension = punto < 0
        ? ''
        : nombre.substring(punto + 1).toLowerCase();
    if (!_extensiones.contains(extension)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Sube la foto en JPG, PNG o WEBP.',
      );
    }
    if (bytes <= 0 || bytes > maximoBytes) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Cada foto puede pesar hasta 8 MB.',
      );
    }
    final path =
        'tenants/${ctx.tenantId}/$carpeta/${const Uuid().v4()}.$extension';
    final descripcion = await session.storage.createUploadDescription(
      storageId: _almacen,
      path: path,
      options: UploadOptions(
        maxFileSize: maximoBytes,
        contentLength: bytes,
        preventOverwrite: true,
      ),
    );
    return FotoPorSubir(path: path, uploadDescription: descripcion);
  }

  /// Logo: solo el admin. Inventario: quien tiene esa sección. Catálogo:
  /// quien tiene la sección del catálogo.
  bool _puede(ContextoEquipo ctx, String uso) => switch (uso) {
    'logo' => ctx.esAdmin,
    'articulo' => ctx.tieneSeccion('inventario'),
    _ => ctx.tieneSeccion('formularios'),
  };

  /// Confirma que la foto en [path] ya se subió y devuelve su link público.
  Future<String> confirmarSubida(Session session, String path) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(
      _puede(
        ctx,
        path.contains('/logo/')
            ? 'logo'
            : path.contains('/inventario/')
            ? 'articulo'
            : 'opcion',
      ),
    );
    // Solo se confirman fotos de la carpeta del propio tenant.
    final propia = _carpetas.values.any(
      (c) => path.startsWith('tenants/${ctx.tenantId}/$c/'),
    );
    if (!propia || path.contains('..')) {
      throw AetherException(
        code: 'forbidden',
        message: 'No tienes permiso para esta foto.',
      );
    }
    final subida = await session.storage.verifyUpload(
      storageId: _almacen,
      path: path,
    );
    if (!subida) {
      throw AetherException(
        code: 'invalid_request',
        message: 'La foto no terminó de subir. Intenta de nuevo.',
      );
    }
    final url = await session.storage.publicDownloadUrl(
      storageId: _almacen,
      path: path,
    );
    return url.toString();
  }
}
