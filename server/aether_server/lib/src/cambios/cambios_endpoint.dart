import 'dart:convert';

import 'package:dominio/dominio.dart' as dom;

import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../notificaciones/notificar.dart';
import '../quoting/cotizaciones.dart';
import 'extras.dart';
import 'inspiracion.dart';

/// Texto legible de lo que eligió el cliente, para que el planeador lo revise
/// sin abrir el cotizador.
String describirPropuesta(int invitados, QuoteResult resultado) {
  final partes = [
    '$invitados invitados',
    for (final l in resultado.lines)
      l.quantity > 1 && l.unit != UnidadCobro.invitado
          ? '${l.optionName} × ${l.quantity}'
          : l.optionName,
  ];
  return partes.join(' · ');
}

PortalCambio _paraCliente(QuoteChangeRequest c) {
  final propuesta = QuoteCalculationRequest.fromJson(
    jsonDecode(c.proposal) as Map<String, dynamic>,
  );
  return PortalCambio(
    description: c.description,
    total: c.total,
    createdAt: c.createdAt,
    lockedCategoryIds: [],
    // Sin ajustes manuales: esos solo los pone el planeador.
    proposal: propuesta.copyWith(manualAdjustments: null),
  );
}

/// La selección más reciente reemplaza la solicitud de la cotización base.
Future<PortalCambio> proponerCambio(
  Session session,
  Event evento,
  QuoteCalculationRequest request,
) async {
  const cotizaciones = Cotizaciones();
  final solicitud = cotizaciones.paraEvento(evento, request);
  // El servidor recalcula: nunca se confía en un total del cliente.
  final resultado = await cotizaciones.calcular(
    session,
    evento.tenantId,
    solicitud,
    veCostos: false,
  );
  if (resultado.lines.isEmpty) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Elige al menos una opción para enviar tu cotización.',
    );
  }
  final seleccionadas = {
    for (final l in resultado.lines) l.optionId.toString(),
  };
  for (final id in {
    ...?solicitud.customizationNotes?.keys,
    ...?solicitud.inspirationPhotos?.keys,
  }) {
    if (!seleccionadas.contains(id) ||
        (solicitud.customizationNotes?[id]?.length ?? 0) > 1500) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Revisa los productos que quieres personalizar.',
      );
    }
    await validarInspiracion(
      session,
      evento,
      solicitud.inspirationPhotos?[id] ?? [],
    );
  }
  final etiquetas = {
    for (final l in resultado.lines.where((l) => l.acceptsBudget))
      l.optionId.toString(): l.optionName,
  };
  final presupuestos = <String, int>{};
  for (final e in etiquetas.entries) {
    final valor = solicitud.customerBudgets?[e.key];
    if (valor == null || valor <= 0 || valor > 2147483647) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Indica tu presupuesto total para ${e.value}.',
      );
    }
    presupuestos[e.key] = valor;
  }
  final descripcion = [
    describirPropuesta(solicitud.guests, resultado),
    for (final l in resultado.lines)
      if ((solicitud.customizationNotes?[l.optionId.toString()]?.isNotEmpty ??
              false) ||
          (solicitud.inspirationPhotos?[l.optionId.toString()]?.isNotEmpty ??
              false))
        'Personalización de ${l.optionName}: ${solicitud.customizationNotes?[l.optionId.toString()] ?? "Ver fotos de inspiración"}',
    for (final e in presupuestos.entries)
      'Presupuesto para ${etiquetas[e.key]}: ${dom.formatoMxn(e.value)}',
  ].join(' · ');

  final propuesta = await session.db.transaction((tx) async {
    await bloquearEventoFinanciero(session, evento, tx);
    if (await ultimaBaseAceptada(session, evento, tx: tx) != null) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Tu cotización base ya está aceptada. Solicita un extra.',
      );
    }
    final anteriores = await QuoteChangeRequest.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.status.equals(EstadoCambio.pendiente),
      transaction: tx,
    );
    final ahora = DateTime.now().toUtc();
    for (final a in anteriores) {
      await QuoteChangeRequest.db.updateRow(
        session,
        a.copyWith(status: EstadoCambio.reemplazado, updatedAt: ahora),
        transaction: tx,
      );
    }
    final cambio = await QuoteChangeRequest.db.insertRow(
      session,
      QuoteChangeRequest(
        tenantId: evento.tenantId,
        eventId: evento.id!,
        proposal: jsonEncode(
          solicitud.copyWith(customerBudgets: presupuestos).toJson(),
        ),
        budgetLabels: etiquetas,
        description: descripcion,
        total: resultado.total,
      ),
      transaction: tx,
    );
    await registrarAuditoria(
      session,
      tenantId: evento.tenantId,
      actor: const Actor.cliente(),
      entity: 'quote_change_request',
      entityId: cambio.id!,
      action: 'create',
      after: {'description': descripcion, 'total': resultado.total},
      transaction: tx,
    );
    return _paraCliente(cambio);
  });
  final cliente = await EventClient.db.findById(session, evento.clientId);
  await notificar(
    session,
    tenantId: evento.tenantId,
    eventId: evento.id,
    tipo: 'cambio_cliente',
    titulo: '${cliente?.name ?? 'Tu cliente'} mandó un cambio a su cotización',
    cuerpo: descripcion,
  );
  return propuesta;
}

/// La propuesta pendiente del evento, si hay una.
Future<PortalCambio?> cambioPendienteDelCliente(
  Session session,
  Event evento,
) async {
  final c = await QuoteChangeRequest.db.findFirstRow(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) &
        t.tenantId.equals(evento.tenantId) &
        t.status.equals(EstadoCambio.pendiente),
  );
  return c == null ? null : _paraCliente(c);
}

/// Propuestas de cambio de cotización, del lado del planeador.
class CambiosEndpoint extends Endpoint {
  static const _cotizaciones = Cotizaciones();

  @override
  bool get requireLogin => true;

  Future<List<ExtraEvento>> extras(Session session, UuidValue eventId) async {
    final ctx = await requerirEquipo(session);
    return listarExtras(session, await eventoOperable(session, ctx, eventId));
  }

  Future<ExtraEvento> cambiarExtra(
    Session session,
    UuidValue eventId,
    UuidValue id,
    int revision,
    EstadoExtra accion,
    String servicio,
    String detalle,
    int? importe, {
    List<String>? fotos,
  }) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    return guardarExtra(
      session,
      await eventoOperable(session, ctx, eventId),
      id,
      revision,
      accion,
      servicio,
      detalle,
      importe,
      usuario: ctx.userId,
      fotos: fotos,
    );
  }

  Future<List<QuoteChangeRequest>> pendientes(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await requerirEquipo(session);
    await eventoOperable(session, ctx, eventId);
    return QuoteChangeRequest.db.find(
      session,
      where: (t) =>
          t.eventId.equals(eventId) &
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCambio.pendiente),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  /// Crea una nueva versión de la cotización con lo que propuso el cliente y
  /// la envía, congelando precios al momento de aprobar.
  Future<QuoteDetail> aprobar(
    Session session,
    UuidValue changeId, {
    Map<String, int>? precios,
  }) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final inicial = await _pendiente(session, ctx, changeId);
    final autorizado = await eventoOperable(session, ctx, inicial.eventId);
    return session.db.transaction((tx) async {
      await bloquearEventoFinanciero(session, autorizado, tx);
      final cambio = await _pendiente(session, ctx, changeId, tx: tx);
      final evento = autorizado;
      if (await ultimaBaseAceptada(session, evento, tx: tx) != null) {
        throw AetherException(
          code: 'invalid_transition',
          message: 'La base ya fue aceptada. Envía una propuesta de extra.',
        );
      }

      final solicitud = QuoteCalculationRequest.fromJson(
        jsonDecode(cambio.proposal) as Map<String, dynamic>,
      );
      final actor = Actor.equipo(ctx.userId);
      final borrador = await _cotizaciones.crear(
        session,
        evento,
        solicitud.copyWith(offeredAmounts: precios),
        transaction: tx,
        actor: actor,
        veCostos: ctx.veCostos,
      );
      final enviada = await _cotizaciones.enviar(
        session,
        ctx.tenantId,
        borrador.quote.id!,
        avisarCliente: true,
        transaction: tx,
        actor: actor,
        veCostos: ctx.veCostos,
      );
      await _cerrar(
        session,
        ctx,
        cambio,
        EstadoCambio.aprobado,
        quoteId: enviada.quote.id,
        tx: tx,
      );
      return enviada;
    });
  }

  Future<void> rechazar(Session session, UuidValue changeId) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.permisos.enviarCotizaciones);
    final cambio = await _pendiente(session, ctx, changeId);
    await eventoOperable(session, ctx, cambio.eventId);
    await _cerrar(session, ctx, cambio, EstadoCambio.rechazado);
  }

  Future<QuoteChangeRequest> _pendiente(
    Session session,
    ContextoEquipo ctx,
    UuidValue id, {
    Transaction? tx,
  }) async {
    final c = await QuoteChangeRequest.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
      transaction: tx,
      lockMode: tx == null ? null : LockMode.forUpdate,
    );
    if (c == null) {
      throw AetherException(code: 'not_found', message: 'El cambio no existe.');
    }
    if (c.status != EstadoCambio.pendiente) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Este cambio ya fue resuelto.',
      );
    }
    return c;
  }

  Future<void> _cerrar(
    Session session,
    ContextoEquipo ctx,
    QuoteChangeRequest cambio,
    EstadoCambio estado, {
    UuidValue? quoteId,
    Transaction? tx,
  }) async {
    final ahora = DateTime.now().toUtc();
    Future<void> cerrar(Transaction tx) async {
      final vigente = await _pendiente(session, ctx, cambio.id!, tx: tx);
      await QuoteChangeRequest.db.updateRow(
        session,
        vigente.copyWith(
          status: estado,
          resolvedByUserId: ctx.userId,
          resolvedAt: ahora,
          quoteId: quoteId,
          updatedAt: ahora,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'quote_change_request',
        entityId: cambio.id!,
        action: estado == EstadoCambio.aprobado ? 'approve' : 'reject',
        before: {'status': cambio.status.name},
        after: {'status': estado.name},
        transaction: tx,
      );
    }

    if (tx == null) {
      await session.db.transaction(cerrar);
    } else {
      await cerrar(tx);
    }
  }
}
