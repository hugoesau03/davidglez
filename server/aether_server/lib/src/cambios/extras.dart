import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../notificaciones/notificar.dart';
import 'inspiracion.dart';

Future<Quote?> ultimaBaseAceptada(Session s, Event e, {Transaction? tx}) =>
    Quote.db.findFirstRow(
      s,
      where: (t) =>
          t.tenantId.equals(e.tenantId) &
          t.eventId.equals(e.id!) &
          t.status.equals(EstadoCotizacion.aceptada),
      orderByList: (t) => [t.version.desc()],
      transaction: tx,
    );

Future<List<ExtraEvento>> listarExtras(Session s, Event e, {Transaction? tx}) =>
    ExtraEvento.db.find(
      s,
      where: (t) => t.eventId.equals(e.id!) & t.tenantId.equals(e.tenantId),
      orderByList: (t) => [t.updatedAt.desc()],
      transaction: tx,
    );

Future<Event?> bloquearEventoFinanciero(Session s, Event e, Transaction tx) =>
    Event.db.findFirstRow(
      s,
      where: (t) => t.id.equals(e.id!) & t.tenantId.equals(e.tenantId),
      transaction: tx,
      lockMode: LockMode.forUpdate,
    );

AetherException _error(String mensaje) =>
    AetherException(code: 'invalid_request', message: mensaje);

String _servicio(String nombre) =>
    nombre.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

Future<ExtraEvento> guardarExtra(
  Session session,
  Event evento,
  UuidValue id,
  int revision,
  EstadoExtra accion,
  String servicio,
  String detalle,
  int? monto, {
  UuidValue? usuario,
  List<String>? fotos,
}) async {
  final equipo = usuario != null;
  final propuesta =
      accion == EstadoExtra.ofertado || accion == EstadoExtra.solicitado;
  final nombre = servicio.trim();
  final alcance = detalle.trim();
  if (propuesta &&
      (nombre.isEmpty ||
          nombre.length > 120 ||
          alcance.isEmpty ||
          alcance.length > 1500)) {
    throw _error('Indica el servicio y qué incluye la propuesta.');
  }
  if (propuesta &&
      ((monto != null && (monto <= 0 || monto > 2147483647)) ||
          (equipo && monto == null))) {
    throw _error('Revisa el importe del extra.');
  }
  if (fotos != null) await validarInspiracion(session, evento, fotos);
  final guardado = await session.db.transaction((tx) async {
    await bloquearEventoFinanciero(session, evento, tx);
    final lista = await listarExtras(session, evento, tx: tx);
    final previo = lista.where((e) => e.id == id).firstOrNull;
    if ((accion == EstadoExtra.aceptado ||
            (accion == EstadoExtra.ofertado && previo == null)) &&
        await ultimaBaseAceptada(session, evento, tx: tx) == null) {
      throw _error('Primero acepta la cotización base.');
    }
    if ((previo?.revision ?? 0) != revision) {
      throw _error('Esta propuesta cambió. Revisa la versión más reciente.');
    }
    final cerrado =
        previo?.status == EstadoExtra.aceptado ||
        previo?.status == EstadoExtra.rechazado;
    final permitido = switch (accion) {
      EstadoExtra.ofertado => equipo,
      EstadoExtra.solicitado => !equipo,
      EstadoExtra.aceptado => !equipo && previo?.status == EstadoExtra.ofertado,
      EstadoExtra.rechazado => previo != null,
    };
    if (cerrado || !permitido) {
      throw _error('Esta acción no está disponible para la propuesta.');
    }
    final ahora = DateTime.now().toUtc();
    final extra =
        previo ??
        ExtraEvento(
          id: id,
          tenantId: evento.tenantId,
          eventId: evento.id!,
          service: nombre,
          detail: alcance,
          status: accion,
          history: [],
        );
    final importe = accion == EstadoExtra.aceptado ? extra.amount : monto;
    final registro =
        '${equipo ? "Planeador" : "Cliente"} · ${accion.name}'
        '${importe == null ? "" : " · ${dom.formatoMxn(importe)}"}'
        '${propuesta ? " · $alcance" : ""}';
    final actualizado = extra.copyWith(
      status: accion,
      revision: revision + 1,
      updatedAt: ahora,
      detail: propuesta ? alcance : extra.detail,
      budget: accion == EstadoExtra.solicitado ? monto : extra.budget,
      amount: accion == EstadoExtra.ofertado
          ? monto
          : accion == EstadoExtra.solicitado
          ? null
          : extra.amount,
      inspirationPhotos: propuesta
          ? fotos ?? extra.inspirationPhotos
          : extra.inspirationPhotos,
      history: [...extra.history, registro],
    );
    final resultado = previo == null
        ? await ExtraEvento.db.insertRow(session, actualizado, transaction: tx)
        : await ExtraEvento.db.updateRow(session, actualizado, transaction: tx);
    if (accion == EstadoExtra.aceptado) {
      for (final otro in lista.where(
        (e) =>
            e.id != id &&
            e.status == EstadoExtra.ofertado &&
            _servicio(e.service) == _servicio(extra.service),
      )) {
        await ExtraEvento.db.updateRow(
          session,
          otro.copyWith(
            status: EstadoExtra.solicitado,
            revision: otro.revision + 1,
            amount: null,
            updatedAt: ahora,
            history: [
              ...otro.history,
              'Requiere revisión porque se aceptó otra oferta de este servicio.',
            ],
          ),
          transaction: tx,
        );
      }
      if (await EventPayment.db.count(
            session,
            where: (t) =>
                t.eventId.equals(evento.id!) &
                t.tenantId.equals(evento.tenantId),
            transaction: tx,
          ) >
          0) {
        await EventPayment.db.insertRow(
          session,
          EventPayment(
            tenantId: evento.tenantId,
            eventId: evento.id!,
            concept: 'Extra · ${extra.service}',
            amount: extra.amount!,
            dueDate: dom.fechaParaServidor(evento.date),
          ),
          transaction: tx,
        );
      }
    }
    if (equipo) {
      await Announcement.db.insertRow(
        session,
        Announcement(
          tenantId: evento.tenantId,
          eventId: evento.id!,
          title: 'Propuesta de extra · ${extra.service}',
          body: registro,
          createdByUserId: usuario,
          createdAt: ahora,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
    }
    return resultado;
  });
  if (!equipo) {
    await notificar(
      session,
      tenantId: evento.tenantId,
      eventId: evento.id,
      tipo: 'cambio_cliente',
      titulo: 'Extra · ${guardado.service}',
      cuerpo: guardado.history.last,
    );
  }
  return guardado;
}
