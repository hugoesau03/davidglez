import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import 'tipos_evento.dart';
import '../inventory/inventario.dart';
import '../tasks/checklist_base.dart';
import 'eventos.dart';

const _etapasIniciales = {
  EstadoEvento.prospecto,
  EstadoEvento.cotizado,
  EstadoEvento.confirmado,
};

/// Eventos del planeador para el panel (ver CLAUDE.md sección 8).
class EventosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Eventos del tenant de la sesión, del más próximo al más lejano. El
  /// coordinador solo ve los que tiene asignados.
  Future<List<EventSummary>> listar(Session session) async {
    final ctx = await requerirEquipo(session);

    final eventos = await Event.db.find(
      session,
      where: ctx.filtroEventos,
      orderBy: (t) => t.date,
      include: Event.include(client: EventClient.include()),
    );

    final cotizado = <UuidValue, int>{};
    final pagado = <UuidValue, int>{};
    if (ctx.veCostos && eventos.isNotEmpty) {
      final quotes = await Quote.db.find(
        session,
        where: (t) =>
            t.tenantId.equals(ctx.tenantId) &
            t.status.inSet({
              EstadoCotizacion.aceptada,
              EstadoCotizacion.enviada,
            }),
        orderByList: (t) => [t.version.asc()],
      );
      // La versión más reciente; una aceptada manda sobre una enviada.
      final aceptadas = <UuidValue>{};
      for (final q in quotes) {
        if (aceptadas.contains(q.eventId) &&
            q.status != EstadoCotizacion.aceptada) {
          continue;
        }
        if (q.status == EstadoCotizacion.aceptada) aceptadas.add(q.eventId);
        cotizado[q.eventId] = q.total;
      }
      for (final extra in await ExtraEvento.db.find(
        session,
        where: (t) =>
            t.tenantId.equals(ctx.tenantId) &
            t.status.equals(EstadoExtra.aceptado),
      )) {
        if (aceptadas.contains(extra.eventId)) {
          cotizado[extra.eventId] = cotizado[extra.eventId]! + extra.amount!;
        }
      }
      for (final p in await EventPayment.db.find(
        session,
        where: (t) =>
            t.tenantId.equals(ctx.tenantId) &
            t.status.equals(EstadoPago.pagado),
      )) {
        pagado[p.eventId] = (pagado[p.eventId] ?? 0) + p.amount;
      }
    }
    final coordinadores = {
      for (final u in await AppUser.db.find(
        session,
        where: (t) => t.tenantId.equals(ctx.tenantId),
      ))
        u.id!: u.name,
    };

    return [
      for (final e in eventos)
        EventSummary(
          id: e.id!,
          type: e.type,
          date: e.date,
          place: e.place,
          status: e.status,
          clientName: e.client?.name ?? '',
          clientPhone: e.client?.phone,
          guests: e.guests,
          coordinatorId: e.coordinatorUserId,
          coordinatorName: coordinadores[e.coordinatorUserId],
          quotedTotal: ctx.veCostos ? cotizado[e.id] : null,
          paidAmount: ctx.veCostos ? (pagado[e.id] ?? 0) : null,
        ),
    ];
  }

  /// Alta manual de un evento (y de su cliente) desde el panel. Solo el admin:
  /// el coordinador opera únicamente eventos ya asignados.
  Future<EventSummary> crear(Session session, NuevoEvento datos) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.editarEventos);

    final nombre = datos.clientName.trim();
    final tipo = datos.type.trim();
    if (nombre.isEmpty || tipo.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Faltan el nombre del cliente o el tipo de evento.',
      );
    }
    await exigirTipoValido(session, ctx.tenantId, tipo);
    if (!_etapasIniciales.contains(datos.status)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'La etapa inicial debe ser Prospecto, Cotizado o Confirmado.',
      );
    }
    final coordinadorId = datos.coordinatorUserId;
    if (coordinadorId != null) {
      final coordinador = await AppUser.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(coordinadorId) & t.tenantId.equals(ctx.tenantId),
      );
      if (coordinador == null) {
        throw AetherException(
          code: 'invalid_request',
          message: 'El coordinador no existe.',
        );
      }
    }

    final formularioId = await formularioParaTipo(session, ctx.tenantId, tipo);
    final telefono = datos.clientPhone?.trim();
    final fecha = DateTime.utc(
      datos.date.year,
      datos.date.month,
      datos.date.day,
    );

    return session.db.transaction((tx) async {
      final cliente = await EventClient.db.insertRow(
        session,
        EventClient(
          tenantId: ctx.tenantId,
          name: nombre,
          phone: telefono == null || telefono.isEmpty ? null : telefono,
          origin: 'manual',
        ),
        transaction: tx,
      );
      final evento = await Event.db.insertRow(
        session,
        Event(
          tenantId: ctx.tenantId,
          clientId: cliente.id!,
          type: tipo,
          date: fecha,
          place: datos.place?.trim(),
          status: datos.status,
          coordinatorUserId: coordinadorId,
          quoteFormId: formularioId,
        ),
        transaction: tx,
      );
      await crearChecklistBase(
        session,
        (await Tenant.db.findById(session, ctx.tenantId, transaction: tx))!,
        evento,
        tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'create',
        after: {
          'type': tipo,
          'date': fecha.toIso8601String(),
          'status': datos.status.name,
        },
        transaction: tx,
      );
      return EventSummary(
        id: evento.id!,
        type: evento.type,
        date: evento.date,
        place: evento.place,
        status: evento.status,
        clientName: cliente.name,
      );
    });
  }

  /// Datos del expediente de un evento. El coordinador solo abre los suyos.
  Future<EventDetail> detalle(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    final base = await eventoOperable(session, ctx, eventId);

    final evento = await Event.db.findById(
      session,
      base.id!,
      include: Event.include(
        client: EventClient.include(),
        coordinator: AppUser.include(),
        quoteForm: QuoteForm.include(),
      ),
    );
    final cliente = evento!.client;

    return EventDetail(
      id: evento.id!,
      type: evento.type,
      date: evento.date,
      place: evento.place,
      status: evento.status,
      clientId: evento.clientId,
      clientName: cliente?.name ?? '',
      clientPhone: cliente?.phone,
      clientEmail: cliente?.email,
      coordinatorName: evento.coordinator?.name,
      coordinatorId: evento.coordinatorUserId,
      quoteFormName: evento.quoteForm?.name,
      guests: evento.guests,
      notes: evento.notes,
    );
  }

  /// Edita los datos del expediente (P5): lugar, invitados, comentarios,
  /// coordinador y nombre o teléfono del cliente. Solo el admin; la fecha se
  /// cambia aparte porque mueve inventario y calendario.
  Future<EventDetail> actualizar(
    Session session,
    UuidValue eventId,
    String? place,
    int? guests,
    String? notes,
    UuidValue? coordinatorUserId,
    String clientName,
    String? clientPhone,
  ) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.editarEventos);
    final evento = await eventoOperable(session, ctx, eventId);
    final nombre = clientName.trim();
    if (nombre.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Escribe el nombre del cliente.',
      );
    }
    if (guests != null && (guests < 1 || guests > 5000)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Los invitados deben ser de 1 a 5000.',
      );
    }
    final telefono = (clientPhone == null || clientPhone.trim().isEmpty)
        ? null
        : dom.normalizarTelefono(clientPhone);
    if (clientPhone != null &&
        clientPhone.trim().isNotEmpty &&
        telefono == null) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El teléfono no es válido.',
      );
    }
    if (coordinatorUserId != null) {
      final u = await AppUser.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(coordinatorUserId) &
            t.tenantId.equals(ctx.tenantId) &
            t.active.equals(true),
      );
      if (u == null) {
        throw AetherException(
          code: 'invalid_request',
          message: 'El coordinador no existe.',
        );
      }
    }
    String? limpio(String? v) => (v?.trim().isEmpty ?? true) ? null : v!.trim();

    await session.db.transaction((tx) async {
      final cliente = await EventClient.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(evento.clientId) & t.tenantId.equals(ctx.tenantId),
        transaction: tx,
      );
      await Event.db.updateRow(
        session,
        evento.copyWith(
          place: limpio(place),
          guests: guests,
          notes: limpio(notes),
          coordinatorUserId: coordinatorUserId,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      if (cliente != null) {
        await EventClient.db.updateRow(
          session,
          cliente.copyWith(
            name: nombre,
            phone: telefono,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'update',
        before: {
          'place': evento.place,
          'guests': evento.guests,
          'coordinatorUserId': evento.coordinatorUserId?.toString(),
        },
        after: {
          'place': limpio(place),
          'guests': guests,
          'coordinatorUserId': coordinatorUserId?.toString(),
        },
        transaction: tx,
      );
    });
    return detalle(session, eventId);
  }

  /// Mueve el evento a otra etapa si el flujo lo permite (ver CLAUDE.md
  /// sección 5). Para marcarlo como Perdido se exige el motivo.
  Future<EventDetail> cambiarEtapa(
    Session session,
    UuidValue eventId,
    EstadoEvento hacia,
    String? motivo,
  ) async {
    final ctx = await requerirEquipo(session);
    final evento = await eventoOperable(session, ctx, eventId);

    final permitida = dom.puedeCambiarEvento(
      dom.EstadoEvento.values.byName(evento.status.name),
      dom.EstadoEvento.values.byName(hacia.name),
    );
    if (!permitida) {
      throw AetherException(
        code: 'invalid_transition',
        message:
            'Un evento en "${evento.status.name}" no puede pasar a "${hacia.name}".',
      );
    }
    final razon = motivo?.trim();
    if (hacia == EstadoEvento.perdido && (razon == null || razon.isEmpty)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Indica el motivo por el que se perdió el evento.',
      );
    }

    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(status: hacia, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      // Confirmar aparta el inventario; perder el evento lo libera.
      if (hacia == EstadoEvento.confirmado) {
        await reservarInventarioDelEvento(session, evento, tx);
      } else if (hacia == EstadoEvento.perdido) {
        await liberarInventarioDelEvento(session, evento, tx);
      }
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event',
        entityId: evento.id!,
        action: 'status_change',
        before: {'status': evento.status.name},
        after: {
          'status': hacia.name,
          if (hacia == EstadoEvento.perdido) 'reason': razon,
        },
        transaction: tx,
      );
    });
    return detalle(session, eventId);
  }
}
