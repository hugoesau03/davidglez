import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../audit/auditoria.dart';

void _validarGeometria(
  String forma,
  double ancho,
  double alto,
  double x,
  double y, {
  bool texto = false,
}) {
  if (!({'redonda', 'rectangular', 'cuadrada'}.contains(forma) ||
          (texto && forma == 'texto')) ||
      !ancho.isFinite ||
      !alto.isFinite ||
      ancho < 80 ||
      alto < 60 ||
      ancho > 800 ||
      alto > 800 ||
      (forma == 'cuadrada' && ancho != alto) ||
      !x.isFinite ||
      !y.isFinite ||
      x < 0 ||
      y < 0 ||
      x > 3500 ||
      y > 3500) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Revisa la forma, el tamaño y la posición.',
    );
  }
}

Future<List<ElementoMapa>> listarElementosMapa(Session session, Event evento) =>
    ElementoMapa.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
      orderBy: (t) => t.id,
    );

Future<void> cambiarElementoMapa(
  Session session,
  Event evento,
  Actor actor,
  UuidValue id,
  ElementoMapa? cambio,
) async {
  if (cambio != null) {
    _validarGeometria(
      cambio.shape,
      cambio.width,
      cambio.height,
      cambio.x,
      cambio.y,
      texto: true,
    );
    if (cambio.label.length > 120 ||
        (cambio.shape == 'texto' && cambio.label.isEmpty)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Revisa el texto del elemento.',
      );
    }
  }
  await session.db.transaction((tx) async {
    await _bloquear(session, evento, tx);
    final anterior = await ElementoMapa.db.findFirstRow(
      session,
      transaction: tx,
      where: (t) =>
          t.id.equals(id) &
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId),
    );
    if (cambio == null) {
      if (anterior == null)
        throw AetherException(
          code: 'not_found',
          message: 'El elemento no existe.',
        );
      await ElementoMapa.db.deleteRow(session, anterior, transaction: tx);
    } else if (anterior == null) {
      await ElementoMapa.db.insertRow(session, cambio, transaction: tx);
    } else {
      await ElementoMapa.db.updateRow(session, cambio, transaction: tx);
    }
    final elemento = cambio ?? anterior!;
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'elemento_mapa',
      entityId: id,
      action: cambio == null
          ? 'delete'
          : anterior == null
          ? 'create'
          : 'update',
      after: {
        'eventId': evento.id.toString(),
        'label': elemento.label,
        'shape': elemento.shape,
      },
      transaction: tx,
    );
  });
}

Future<void> guardarElementoMapa(
  Session session,
  Event evento,
  Actor actor,
  UuidValue id,
  String shape,
  String label,
  double x,
  double y,
  double width,
  double height,
) => cambiarElementoMapa(
  session,
  evento,
  actor,
  id,
  ElementoMapa(
    id: id,
    tenantId: evento.tenantId,
    eventId: evento.id!,
    shape: shape,
    label: label.trim(),
    x: x,
    y: y,
    width: width,
    height: height,
  ),
);

Future<void> _bloquear(Session s, Event e, Transaction tx) async {
  await Event.db.findById(
    s,
    e.id!,
    transaction: tx,
    lockMode: LockMode.forUpdate,
  );
}

Future<List<MesaEvento>> listarMesasDeEvento(
  Session session,
  Event evento,
) async {
  final eventId = evento.id!;
  return session.db.transaction((tx) async {
    await _bloquear(session, evento, tx);
    final mesas = await MesaEvento.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(evento.tenantId) & t.eventId.equals(eventId),
      transaction: tx,
    );
    final invitados = await Guest.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(evento.tenantId) & t.eventId.equals(eventId),
      transaction: tx,
    );
    // Las asignaciones anteriores aparecen en el plano al abrirlo por primera vez.
    final etiquetas = {
      for (final g in invitados)
        if (g.tableLabel?.trim().isNotEmpty ?? false) g.tableLabel!,
    };
    final nuevas =
        etiquetas.difference(mesas.map((m) => m.label).toSet()).toList()
          ..sort();
    for (final label in nuevas) {
      final indice = mesas.length;
      mesas.add(
        await MesaEvento.db.insertRow(
          session,
          MesaEvento(
            tenantId: evento.tenantId,
            eventId: eventId,
            label: label,
            x: 40.0 + (indice % 7) * 210,
            y: 40.0 + (indice ~/ 7) * 180,
          ),
          transaction: tx,
        ),
      );
    }
    mesas.sort((a, b) => a.label.compareTo(b.label));
    return mesas;
  });
}

Future<void> asignarMesaDeEvento(
  Session session,
  Event evento,
  UuidValue guestId,
  UuidValue? mesaId,
  Actor actor,
) async {
  final eventId = evento.id!;
  await session.db.transaction((tx) async {
    await _bloquear(session, evento, tx);
    final mesa = mesaId == null
        ? null
        : await MesaEvento.db.findFirstRow(
            session,
            where: (t) =>
                t.id.equals(mesaId) &
                t.eventId.equals(eventId) &
                t.tenantId.equals(evento.tenantId),
            transaction: tx,
          );
    if (mesaId != null && mesa == null) {
      throw AetherException(code: 'not_found', message: 'La mesa no existe.');
    }
    final invitado = await Guest.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(guestId) &
          t.eventId.equals(eventId) &
          t.tenantId.equals(evento.tenantId),
      transaction: tx,
      lockMode: LockMode.forUpdate,
    );
    if (invitado == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El invitado no existe.',
      );
    }
    await Guest.db.updateRow(
      session,
      invitado.copyWith(
        tableLabel: mesa?.label,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: tx,
    );
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'guest',
      entityId: guestId,
      action: 'assign_table',
      before: {
        'eventId': eventId.toString(),
        'name': invitado.name,
        'table': invitado.tableLabel,
      },
      after: {
        'eventId': eventId.toString(),
        'name': invitado.name,
        'table': mesa?.label,
      },
      transaction: tx,
    );
  });
}

Future<MesaEvento> guardarMesaDeEvento(
  Session session,
  Event evento,
  Actor actor,
  UuidValue id,
  String label,
  int capacity,
  double x,
  double y, {
  String? shape,
  double? width,
  double? height,
}) async {
  final eventId = evento.id!;
  final nombre = label.trim();
  if (nombre.isEmpty ||
      nombre.length > 40 ||
      capacity < 1 ||
      capacity > 100 ||
      !x.isFinite ||
      !y.isFinite ||
      x < 0 ||
      y < 0 ||
      x > 3500 ||
      y > 3500) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Revisa el nombre, la capacidad y la posición de la mesa.',
    );
  }
  return session.db.transaction((tx) async {
    await _bloquear(session, evento, tx);
    final mesas = await MesaEvento.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(evento.tenantId) & t.eventId.equals(eventId),
      transaction: tx,
    );
    final anterior = mesas.where((m) => m.id == id).firstOrNull;
    if (anterior != null && anterior.label != nombre) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Conserva el nombre de esta mesa.',
      );
    }
    if (mesas.any(
      (m) => m.id != id && m.label.toLowerCase() == nombre.toLowerCase(),
    )) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Ya existe una mesa con ese nombre.',
      );
    }
    final forma = shape ?? anterior?.shape ?? 'redonda';
    final ancho = width ?? anterior?.width ?? 170;
    final alto = height ?? anterior?.height ?? 160;
    _validarGeometria(forma, ancho, alto, x, y);
    final mesa = MesaEvento(
      id: id,
      tenantId: evento.tenantId,
      eventId: eventId,
      label: nombre,
      capacity: capacity,
      x: x,
      y: y,
      shape: forma,
      width: ancho,
      height: alto,
    );
    final guardada = anterior == null
        ? await MesaEvento.db.insertRow(session, mesa, transaction: tx)
        : await MesaEvento.db.updateRow(session, mesa, transaction: tx);
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'mesa_evento',
      entityId: id,
      action: anterior == null ? 'create' : 'update',
      before: anterior == null
          ? null
          : {
              'eventId': eventId.toString(),
              'label': anterior.label,
              'capacity': anterior.capacity,
              'x': anterior.x,
              'y': anterior.y,
              'shape': anterior.shape,
              'width': anterior.width,
              'height': anterior.height,
            },
      after: {
        'eventId': eventId.toString(),
        'label': nombre,
        'capacity': capacity,
        'x': x,
        'y': y,
        'shape': forma,
        'width': ancho,
        'height': alto,
      },
      transaction: tx,
    );
    return guardada;
  });
}

Future<void> eliminarMesaDeEvento(
  Session session,
  Event evento,
  Actor actor,
  UuidValue mesaId,
) async {
  final eventId = evento.id!;
  await session.db.transaction((tx) async {
    await _bloquear(session, evento, tx);
    final mesa = await MesaEvento.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(mesaId) &
          t.eventId.equals(eventId) &
          t.tenantId.equals(evento.tenantId),
      transaction: tx,
    );
    if (mesa == null) {
      throw AetherException(code: 'not_found', message: 'La mesa no existe.');
    }
    if (await Guest.db.count(
          session,
          where: (t) =>
              t.eventId.equals(eventId) &
              t.tenantId.equals(evento.tenantId) &
              t.tableLabel.equals(mesa.label),
          transaction: tx,
        ) >
        0) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Mueve los invitados antes de eliminar la mesa.',
      );
    }
    await MesaEvento.db.deleteRow(session, mesa, transaction: tx);
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: actor,
      entity: 'mesa_evento',
      entityId: mesaId,
      action: 'delete',
      before: {
        'eventId': eventId.toString(),
        'label': mesa.label,
        'capacity': mesa.capacity,
      },
      transaction: tx,
    );
  });
}
