import 'dart:typed_data';
import '../../panel/data/fotos_providers.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/servidor.dart';
import '../../../shared/en_vivo.dart';

/// El evento del cliente según el token de su link. Un token vencido o
/// revocado llega como `AetherException(invalid_link)`.
final portalEventoProvider = FutureProvider.autoDispose
    .family<PortalEvent, String>((ref, token) {
      // Lo que aprueba o cambia el planeador aparece sin recargar.
      refrescarEnVivo(ref);
      return client.portal.miEvento(token);
    });

typedef GuardarExtra =
    Future<void> Function(
      UuidValue id,
      int revision,
      EstadoExtra accion,
      String servicio,
      String detalle,
      int? monto,
      List<String>? fotos,
    );

final guardarExtraPortalProvider = Provider.family<GuardarExtra, String>(
  (ref, token) =>
      (id, revision, accion, servicio, detalle, monto, fotos) async {
        await client.portal.cambiarExtra(
          token,
          id,
          revision,
          accion,
          servicio,
          detalle,
          monto,
          fotos: fotos,
        );
        ref.invalidate(portalEventoProvider(token));
      },
);

/// El formulario de cotización del evento, sin costos ni opciones inactivas.
final portalFormularioProvider = FutureProvider.autoDispose
    .family<FormularioCompleto, String>((ref, token) {
      refrescarEnVivo(ref);
      return client.portal.formulario(token);
    });

/// Precio oficial en vivo: lo calcula el servidor con el mismo cotizador que
/// usará al enviar (ver CLAUDE.md sección 1, principio 3). Los tests lo
/// reemplazan por uno falso.
final calcularPortalProvider =
    Provider<Future<QuoteResult> Function(String, QuoteCalculationRequest)>(
      (ref) =>
          (token, solicitud) => client.portal.calcular(token, solicitud),
    );

/// Envía la cotización armada como propuesta para que el planeador la apruebe.
/// Refresca el portal para mostrar que quedó en revisión.
final enviarCambioPortalProvider =
    Provider<Future<PortalCambio> Function(String, QuoteCalculationRequest)>(
      (ref) => (token, solicitud) async {
        final cambio = await client.portal.enviarCambio(token, solicitud);
        ref.invalidate(portalEventoProvider(token));
        return cambio;
      },
    );

/// El cliente acepta (`true`) o rechaza (`false`) la cotización enviada.
final responderCotizacionProvider =
    Provider<Future<void> Function(String, UuidValue, bool)>(
      (ref) => (token, quoteId, acepta) async {
        if (acepta) {
          await client.portal.aceptar(token, quoteId);
        } else {
          await client.portal.rechazar(token, quoteId);
        }
        ref.invalidate(portalEventoProvider(token));
      },
    );

/// Invitados que el cliente cargó para su evento.
final portalInvitadosProvider = FutureProvider.autoDispose
    .family<List<InvitadoInfo>, String>(
      (ref, token) => client.portal.invitados(token),
    );

final agregarInvitadosPortalProvider =
    Provider<Future<void> Function(String, List<NuevoInvitado>)>(
      (ref) => (token, nuevos) async {
        await client.portal.agregarInvitados(token, nuevos);
        ref.invalidate(portalInvitadosProvider(token));
      },
    );

/// Abre un link fuera de la app (WhatsApp, mapas, calendario). Los tests lo
/// reemplazan por uno falso.
final abrirUrlProvider = Provider<Future<void> Function(Uri)>(
  (ref) => (uri) async {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  },
);

/// El cliente abrió sus avisos: quedan leídos.
final marcarAvisosLeidosProvider = Provider<Future<void> Function(String)>(
  (ref) => (token) async {
    await client.portal.marcarAvisosLeidos(token);
    ref.invalidate(portalEventoProvider(token));
  },
);

/// Confirma (`true`) o pide reagendar (`false`) la próxima cita.
final responderCitaProvider =
    Provider<Future<void> Function(String, UuidValue, bool)>(
      (ref) => (token, citaId, confirma) async {
        await client.portal.responderCita(token, citaId, confirma);
        ref.invalidate(portalEventoProvider(token));
      },
    );

/// Operaciones de la lista de invitados del cliente (C4).
class GestionInvitadosPortal {
  GestionInvitadosPortal(this._ref);

  final Ref _ref;

  void _refrescar(String token) {
    _ref.invalidate(portalInvitadosProvider(token));
    _ref.invalidate(portalEventoProvider(token));
  }

  Future<void> actualizar(
    String token,
    UuidValue id,
    String nombre,
    String? telefono,
    int lugares,
    String? mesa, [
    String? mensaje,
  ]) async {
    await client.portal.actualizarInvitado(
      token,
      id,
      nombre,
      telefono,
      lugares,
      mesa,
      mensaje,
    );
    _refrescar(token);
  }

  Future<void> eliminar(String token, UuidValue id) async {
    await client.portal.eliminarInvitado(token, id);
    _refrescar(token);
  }

  Future<void> personalizarInvitacion(
    String token,
    String? mensaje,
    String? vestimenta,
    List<String> regalos,
  ) async {
    await client.portal.personalizarInvitacion(
      token,
      mensaje,
      vestimenta,
      regalos,
    );
    _refrescar(token);
  }

  Future<int> enviarInvitaciones(String token) async {
    final n = await client.portal.enviarInvitaciones(token);
    _refrescar(token);
    return n;
  }

  Future<int> recordarPendientes(String token) async {
    final n = await client.portal.recordarPendientes(token);
    _refrescar(token);
    return n;
  }
}

final gestionInvitadosPortalProvider = Provider<GestionInvitadosPortal>(
  GestionInvitadosPortal.new,
);

Future<String> subirInspiracion(String token, FotoElegida foto) async {
  final permiso = await client.portal.prepararFotoInspiracion(
    token,
    foto.nombre,
    foto.bytes.length,
  );
  final subida = await FileUploader(
    permiso.uploadDescription,
  ).uploadByteData(ByteData.sublistView(foto.bytes));
  if (!subida) throw const FotoNoSubida();
  return client.portal.confirmarFotoInspiracion(token, permiso.path);
}
