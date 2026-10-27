import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Quién usa el panel: nombre para el saludo y rol para el menú.
final yoProvider = FutureProvider<AppUser>((ref) => client.equipo.yo());

final tableroProvider = FutureProvider.autoDispose<TableroResumen>(
  (ref) => client.tablero.resumen(),
);

final eventosProvider = FutureProvider.autoDispose<List<EventSummary>>(
  (ref) => client.eventos.listar(),
);

/// Clientes filtrados por el texto del buscador ('' = todos).
final clientesProvider = FutureProvider.autoDispose
    .family<List<ClienteResumen>, String>(
      (ref, busqueda) =>
          client.clientes.listar(busqueda.isEmpty ? null : busqueda),
    );

/// Alta manual de un evento; los tests lo reemplazan por uno falso.
final crearEventoProvider =
    Provider<Future<EventSummary> Function(NuevoEvento)>(
      (ref) => (datos) async {
        final creado = await client.eventos.crear(datos);
        ref.invalidate(eventosProvider);
        return creado;
      },
    );

final eventoDetalleProvider = FutureProvider.autoDispose
    .family<EventDetail, UuidValue>((ref, id) => client.eventos.detalle(id));

/// Genera el link del portal del cliente (revoca el anterior).
final generarLinkPortalProvider =
    Provider<Future<PortalLink> Function(UuidValue)>(
      (ref) =>
          (id) => client.equipo.generarLinkPortal(id),
    );

/// Cambio de etapa de un evento; los tests lo reemplazan por uno falso.
final cambiarEtapaProvider =
    Provider<Future<EventDetail> Function(UuidValue, EstadoEvento, String?)>(
      (ref) => (id, hacia, motivo) async {
        final detalle = await client.eventos.cambiarEtapa(id, hacia, motivo);
        ref.invalidate(eventosProvider);
        ref.invalidate(eventoDetalleProvider(id));
        return detalle;
      },
    );
