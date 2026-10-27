import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// El evento del cliente según el token de su link. Un token vencido o
/// revocado llega como `AetherException(invalid_link)`.
final portalEventoProvider = FutureProvider.autoDispose
    .family<PortalEvent, String>((ref, token) => client.portal.miEvento(token));

/// El formulario de cotización del evento, sin costos ni opciones inactivas.
final portalFormularioProvider = FutureProvider.autoDispose
    .family<FormularioCompleto, String>(
      (ref, token) => client.portal.formulario(token),
    );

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
