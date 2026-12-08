import 'package:serverpod/serverpod.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../audit/auditoria.dart';
import 'mesas_servicio.dart';
import 'historial_mesas.dart';

class MesasEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<Event> _evento(Session s, UuidValue id) async =>
      eventoOperable(s, await requerirEquipo(s), id);

  Future<List<MesaEvento>> listar(Session session, UuidValue eventId) async =>
      listarMesasDeEvento(session, await _evento(session, eventId));

  Future<List<CambioMapa>> historial(
    Session session,
    UuidValue eventId,
  ) async => historialDeMesas(session, await _evento(session, eventId));

  Future<MesaEvento> guardar(
    Session session,
    UuidValue eventId,
    UuidValue id,
    String label,
    int capacity,
    double x,
    double y, {
    String? shape,
    double? width,
    double? height,
  }) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return guardarMesaDeEvento(
      session,
      evento,
      Actor.equipo(ctx.userId),
      id,
      label,
      capacity,
      x,
      y,
      shape: shape,
      width: width,
      height: height,
    );
  }

  Future<void> asignar(
    Session session,
    UuidValue eventId,
    UuidValue guestId,
    UuidValue? mesaId,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return asignarMesaDeEvento(
      session,
      evento,
      guestId,
      mesaId,
      Actor.equipo(ctx.userId),
    );
  }

  Future<List<ElementoMapa>> elementos(
    Session session,
    UuidValue eventId,
  ) async => listarElementosMapa(session, await _evento(session, eventId));

  Future<void> guardarElemento(
    Session session,
    UuidValue eventId,
    UuidValue id,
    String shape,
    String label,
    double x,
    double y,
    double width,
    double height,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    await guardarElementoMapa(
      session,
      evento,
      Actor.equipo(ctx.userId),
      id,
      shape,
      label,
      x,
      y,
      width,
      height,
    );
  }

  Future<void> eliminarElemento(
    Session session,
    UuidValue eventId,
    UuidValue id,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    await cambiarElementoMapa(
      session,
      evento,
      Actor.equipo(ctx.userId),
      id,
      null,
    );
  }

  Future<void> eliminar(
    Session session,
    UuidValue eventId,
    UuidValue mesaId,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);
    return eliminarMesaDeEvento(
      session,
      evento,
      Actor.equipo(ctx.userId),
      mesaId,
    );
  }
}
