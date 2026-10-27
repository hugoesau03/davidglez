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

final avisosProvider = FutureProvider.autoDispose
    .family<List<Announcement>, UuidValue>(
      (ref, eventoId) => client.avisos.listar(eventoId),
    );

/// Publica un aviso; los tests lo reemplazan por uno falso.
final crearAvisoProvider =
    Provider<Future<Announcement> Function(UuidValue, String, String)>(
      (ref) => (eventoId, titulo, mensaje) async {
        final aviso = await client.avisos.crear(eventoId, titulo, mensaje);
        ref.invalidate(avisosProvider(eventoId));
        return aviso;
      },
    );

/// Elimina un aviso del evento [eventoId].
final eliminarAvisoProvider =
    Provider<Future<void> Function(UuidValue, UuidValue)>(
      (ref) => (eventoId, avisoId) async {
        await client.avisos.eliminar(avisoId);
        ref.invalidate(avisosProvider(eventoId));
      },
    );

final tareasProvider = FutureProvider.autoDispose
    .family<List<EventTask>, UuidValue>(
      (ref, eventoId) => client.tareas.listar(eventoId),
    );

/// Agrega un pendiente (con fecha límite opcional).
final crearTareaProvider =
    Provider<Future<EventTask> Function(UuidValue, String, DateTime?)>(
      (ref) => (eventoId, titulo, vence) async {
        final tarea = await client.tareas.crear(eventoId, titulo, vence);
        ref.invalidate(tareasProvider(eventoId));
        return tarea;
      },
    );

/// Marca o desmarca un pendiente del evento [eventoId].
final marcarTareaProvider =
    Provider<Future<void> Function(UuidValue, UuidValue, bool)>(
      (ref) => (eventoId, tareaId, hecha) async {
        await client.tareas.marcar(tareaId, hecha);
        ref.invalidate(tareasProvider(eventoId));
      },
    );

final eliminarTareaProvider =
    Provider<Future<void> Function(UuidValue, UuidValue)>(
      (ref) => (eventoId, tareaId) async {
        await client.tareas.eliminar(tareaId);
        ref.invalidate(tareasProvider(eventoId));
      },
    );

final marcaProvider = FutureProvider.autoDispose<MarcaTenant>(
  (ref) => client.marca.obtener(),
);

/// Guarda la marca del planeador; los tests lo reemplazan por uno falso.
final guardarMarcaProvider =
    Provider<Future<MarcaTenant> Function(MarcaTenant)>(
      (ref) => (marca) async {
        final guardada = await client.marca.guardar(marca);
        ref.invalidate(marcaProvider);
        return guardada;
      },
    );
