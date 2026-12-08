import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Clientes del planeador para el panel.
class ClientesEndpoint extends Endpoint {
  static const _maximo = 200;

  @override
  bool get requireLogin => true;

  /// Clientes del tenant de la sesión por nombre, con cuántos eventos tienen
  /// y el próximo. [busqueda] filtra por nombre, teléfono o correo. El
  /// coordinador solo ve los clientes de sus eventos asignados.
  Future<List<ClienteResumen>> listar(Session session, String? busqueda) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('clientes'));
    final soloAsignados = !ctx.veTodosLosClientes;

    final eventos = await Event.db.find(
      session,
      where: ctx.filtroEventos,
      orderBy: (t) => t.date,
    );
    final porCliente = <UuidValue, List<Event>>{};
    for (final e in eventos) {
      porCliente.putIfAbsent(e.clientId, () => []).add(e);
    }
    if (soloAsignados && porCliente.isEmpty) return const [];

    final texto = busqueda?.trim() ?? '';
    final patron = '%${_escapar(texto)}%';

    final clientes = await EventClient.db.find(
      session,
      where: (t) {
        Expression<dynamic> filtro = t.tenantId.equals(ctx.tenantId);
        if (soloAsignados) {
          filtro = filtro & t.id.inSet(porCliente.keys.toSet());
        }
        if (texto.isNotEmpty) {
          filtro =
              filtro &
              (t.name.ilike(patron) |
                  t.phone.ilike(patron) |
                  t.email.ilike(patron));
        }
        return filtro;
      },
      orderBy: (t) => t.name,
      limit: _maximo,
    );

    final ahora = DateTime.now().toUtc();
    final hoy = DateTime.utc(ahora.year, ahora.month, ahora.day);

    return [
      for (final c in clientes)
        () {
          final suyos = porCliente[c.id] ?? const <Event>[];
          final proximo = suyos
              .where(
                (e) =>
                    !e.date.isBefore(hoy) &&
                    e.status != EstadoEvento.perdido &&
                    e.status != EstadoEvento.realizado,
              )
              .firstOrNull;
          return ClienteResumen(
            id: c.id!,
            name: c.name,
            phone: c.phone,
            email: c.email,
            origin: c.origin,
            eventCount: suyos.length,
            nextEventDate: proximo?.date,
            nextEventType: proximo?.type,
          );
        }(),
    ];
  }

  /// Perfil del cliente: contacto, eventos y citas. El coordinador solo ve
  /// clientes con algún evento asignado a él.
  Future<ClienteDetalle> detalle(Session session, UuidValue clientId) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('clientes'));
    final cliente = await EventClient.db.findFirstRow(
      session,
      where: (t) => t.id.equals(clientId) & t.tenantId.equals(ctx.tenantId),
    );
    if (cliente == null) throw _noExiste();

    final soloAsignados = !ctx.veTodosLosClientes;
    final eventos = await Event.db.find(
      session,
      where: (t) => ctx.filtroEventos(t) & t.clientId.equals(clientId),
      orderBy: (t) => t.date,
    );
    if (soloAsignados && eventos.isEmpty) throw _noExiste();

    final eventoIds = {for (final e in eventos) e.id!};
    final citas = eventoIds.isEmpty
        ? <Appointment>[]
        : await Appointment.db.find(
            session,
            where: (t) =>
                t.tenantId.equals(ctx.tenantId) & t.eventId.inSet(eventoIds),
            orderBy: (t) => t.startsAt,
          );
    final coordinadores = {
      for (final u in await AppUser.db.find(
        session,
        where: (t) => t.tenantId.equals(ctx.tenantId),
      ))
        u.id!: u.name,
    };

    return ClienteDetalle(
      id: cliente.id!,
      name: cliente.name,
      phone: cliente.phone,
      email: cliente.email,
      origin: cliente.origin,
      utmSource: cliente.utmSource,
      createdAt: cliente.createdAt,
      events: [
        for (final e in eventos)
          EventSummary(
            id: e.id!,
            type: e.type,
            date: e.date,
            place: e.place,
            status: e.status,
            clientName: cliente.name,
            clientPhone: cliente.phone,
            guests: e.guests,
            coordinatorId: e.coordinatorUserId,
            coordinatorName: coordinadores[e.coordinatorUserId],
          ),
      ],
      appointments: citas,
    );
  }

  /// Edita nombre, teléfono y correo del cliente. Solo el admin.
  Future<ClienteDetalle> actualizar(
    Session session,
    UuidValue clientId,
    String name,
    String? phone,
    String? email,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.editarEventos);
    final nombre = name.trim();
    if (nombre.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Escribe el nombre del cliente.',
      );
    }
    final telefonoEscrito = phone?.trim() ?? '';
    final telefono = telefonoEscrito.isEmpty
        ? null
        : dom.normalizarTelefono(telefonoEscrito);
    if (telefonoEscrito.isNotEmpty && telefono == null) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El teléfono no es válido.',
      );
    }
    final correoEscrito = email?.trim() ?? '';
    if (correoEscrito.isNotEmpty &&
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(correoEscrito)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El correo no es válido.',
      );
    }
    final correo = correoEscrito.isEmpty ? null : correoEscrito;

    await session.db.transaction((tx) async {
      final cliente = await EventClient.db.findFirstRow(
        session,
        where: (t) => t.id.equals(clientId) & t.tenantId.equals(ctx.tenantId),
        transaction: tx,
      );
      if (cliente == null) throw _noExiste();
      await EventClient.db.updateRow(
        session,
        cliente.copyWith(
          name: nombre,
          phone: telefono,
          email: correo,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'client',
        entityId: clientId,
        action: 'update',
        before: {
          'name': cliente.name,
          'phone': cliente.phone,
          'email': cliente.email,
        },
        after: {'name': nombre, 'phone': telefono, 'email': correo},
        transaction: tx,
      );
    });
    return detalle(session, clientId);
  }

  AetherException _noExiste() =>
      AetherException(code: 'not_found', message: 'El cliente no existe.');

  String _escapar(String texto) => texto
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');
}
