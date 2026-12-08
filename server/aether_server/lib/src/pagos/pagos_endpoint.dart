import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../cambios/extras.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../tenants/ajustes_endpoint.dart'
    show metodosDePagoBase, planDePagosBase;
import '../whatsapp/cola_whatsapp.dart';
import 'plan_base.dart';

/// Totales del plan de pagos. [hoy] llega como parámetro para que sea una
/// función pura (los vencidos son los pendientes con fecha anterior a hoy).
ResumenPagos resumirPagos(List<EventPayment> pagos, DateTime hoy) {
  final dia = dom.fechaParaServidor(hoy);
  var planeado = 0;
  var pagado = 0;
  var vencido = 0;
  for (final p in pagos) {
    planeado += p.amount;
    if (p.status == EstadoPago.pagado) {
      pagado += p.amount;
    } else if (p.dueDate.toUtc().isBefore(dia)) {
      vencido += p.amount;
    }
  }
  return ResumenPagos(
    payments: ordenarPagos(pagos),
    planned: planeado,
    paid: pagado,
    pending: planeado - pagado,
    overdue: vencido,
  );
}

/// Por fecha límite; a igualdad, por orden de creación.
List<EventPayment> ordenarPagos(List<EventPayment> pagos) {
  final lista = [...pagos];
  lista.sort((a, b) {
    final porFecha = a.dueDate.compareTo(b.dueDate);
    return porFecha != 0 ? porFecha : a.createdAt.compareTo(b.createdAt);
  });
  return lista;
}

/// Plan de pagos de un evento (P7, ver CLAUDE.md sección 8). Es información
/// financiera: solo el admin la ve y la edita.
class PagosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Ver pagos exige ver dinero; [cambiar], además, registrar pagos.
  Future<ContextoEquipo> _admin(Session session, {bool cambiar = true}) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.veDinero && (!cambiar || ctx.permisos.registrarPagos));
    return ctx;
  }

  Future<ResumenPagos> resumen(Session session, UuidValue eventId) async {
    final ctx = await _admin(session, cambiar: false);
    await eventoOperable(session, ctx, eventId);
    return _resumen(session, ctx, eventId);
  }

  Future<ResumenPagos> agregar(
    Session session,
    UuidValue eventId,
    String concept,
    int amount,
    DateTime dueDate,
  ) async {
    final ctx = await _admin(session);
    await eventoOperable(session, ctx, eventId);
    final concepto = concept.trim();
    if (concepto.isEmpty) {
      throw _invalida('Escribe el concepto del pago.');
    }
    if (amount <= 0) throw _invalida('El monto debe ser mayor a cero.');

    await session.db.transaction((tx) async {
      final pago = await EventPayment.db.insertRow(
        session,
        EventPayment(
          tenantId: ctx.tenantId,
          eventId: eventId,
          concept: concepto,
          amount: amount,
          dueDate: dom.fechaParaServidor(dueDate.toUtc()),
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, pago.id!, 'create', null, {
        'eventId': eventId.toString(),
        'concept': concepto,
        'amount': amount,
      });
    });
    return _resumen(session, ctx, eventId);
  }

  /// Crea el plan de pagos con la plantilla del planeador (P23) sobre el total
  /// de la última cotización aceptada o enviada. Solo si el evento aún no
  /// tiene pagos, para no duplicar.
  Future<ResumenPagos> generarPlanBase(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await _admin(session);
    final evento = await eventoOperable(session, ctx, eventId);
    await session.db.transaction((tx) async {
      await bloquearEventoFinanciero(session, evento, tx);
      final existentes = await EventPayment.db.count(
        session,
        transaction: tx,
        where: (t) =>
            t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      );
      if (existentes > 0) {
        throw _invalida('Este evento ya tiene un plan de pagos.');
      }
      final quote = await ultimaBaseAceptada(session, evento, tx: tx);
      if (quote == null) {
        throw _invalida('Primero acepta la cotización para repartir el total.');
      }
      final extras = await listarExtras(session, evento, tx: tx);
      final total = extras
          .where((e) => e.status == EstadoExtra.aceptado)
          .fold(quote.total, (suma, e) => suma + e.amount!);
      final tenant = (await Tenant.db.findById(
        session,
        ctx.tenantId,
        transaction: tx,
      ))!;
      final partes = repartirPlanDePagos(
        total: total,
        porcentajes: tenant.paymentPlanTemplate ?? planDePagosBase,
        hoy: DateTime.now().toUtc(),
        fechaEvento: evento.date,
      );
      for (var i = 0; i < partes.length; i++) {
        final concepto = partes.length == 1
            ? 'Pago único'
            : i == 0
            ? 'Anticipo'
            : i == partes.length - 1
            ? 'Liquidación'
            : 'Pago ${i + 1}';
        final pago = await EventPayment.db.insertRow(
          session,
          EventPayment(
            tenantId: ctx.tenantId,
            eventId: eventId,
            concept: concepto,
            amount: partes[i].monto,
            dueDate: partes[i].vence,
          ),
          transaction: tx,
        );
        await _auditar(session, ctx, tx, pago.id!, 'create', null, {
          'eventId': eventId.toString(),
          'amount': partes[i].monto,
          'fromTemplate': true,
        });
      }
    });
    return _resumen(session, ctx, eventId);
  }

  /// Recordatorio de pago por WhatsApp al cliente. Solo para pagos pendientes.
  Future<void> enviarRecordatorio(Session session, UuidValue paymentId) async {
    final ctx = await _admin(session);
    final pago = await _pago(session, ctx, paymentId);
    if (pago.status == EstadoPago.pagado) {
      throw _invalida('Este pago ya está registrado.');
    }
    final evento = (await Event.db.findById(session, pago.eventId))!;
    final cliente = await EventClient.db.findById(session, evento.clientId);
    final telefono = cliente?.phone;
    if (cliente == null || telefono == null || telefono.isEmpty) {
      throw _invalida('El cliente no tiene WhatsApp registrado.');
    }
    await session.db.transaction((tx) async {
      await encolarWhatsapp(
        session,
        tenantId: ctx.tenantId,
        telefono: telefono,
        plantilla: 'recordatorio_pago',
        parametros: [
          cliente.name,
          pago.concept,
          (pago.amount / 100).toStringAsFixed(2),
          '${pago.dueDate.day.toString().padLeft(2, '0')}/'
              '${pago.dueDate.month.toString().padLeft(2, '0')}/${pago.dueDate.year}',
        ],
        eventId: evento.id,
        transaction: tx,
      );
      await _auditar(session, ctx, tx, pago.id!, 'reminder_queued', null, {
        'concept': pago.concept,
      });
    });
  }

  /// Registra que el cliente pagó. Por defecto, hoy.
  Future<ResumenPagos> registrarPago(
    Session session,
    UuidValue paymentId,
    String method,
    DateTime? paidAt,
  ) async {
    final ctx = await _admin(session);
    final pago = await _pago(session, ctx, paymentId);
    if (pago.status == EstadoPago.pagado) {
      throw AetherException(
        code: 'invalid_transition',
        message: 'Este pago ya está registrado.',
      );
    }
    final metodo = method.trim().toLowerCase();
    if (metodo.isEmpty) throw _invalida('Indica cómo pagó el cliente.');
    final tenant = (await Tenant.db.findById(session, ctx.tenantId))!;
    final aceptados = tenant.paymentMethods ?? metodosDePagoBase;
    if (!aceptados.contains(metodo)) {
      throw _invalida('Ese método de pago no está aceptado: $metodo.');
    }

    final fecha = (paidAt ?? DateTime.now()).toUtc();
    await session.db.transaction((tx) async {
      await EventPayment.db.updateRow(
        session,
        pago.copyWith(
          status: EstadoPago.pagado,
          method: metodo,
          paidAt: fecha,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditar(
        session,
        ctx,
        tx,
        pago.id!,
        'paid',
        {'status': pago.status.name},
        {'status': 'pagado', 'method': metodo, 'amount': pago.amount},
      );
    });
    return _resumen(session, ctx, pago.eventId);
  }

  /// Quita un pago que aún no se ha cobrado (un pagado no se borra).
  Future<ResumenPagos> eliminar(Session session, UuidValue paymentId) async {
    final ctx = await _admin(session);
    final pago = await _pago(session, ctx, paymentId);
    if (pago.status == EstadoPago.pagado) {
      throw _invalida('Un pago registrado no se puede eliminar.');
    }
    await session.db.transaction((tx) async {
      await EventPayment.db.deleteRow(session, pago, transaction: tx);
      await _auditar(
        session,
        ctx,
        tx,
        pago.id!,
        'delete',
        {'concept': pago.concept, 'amount': pago.amount},
        null,
      );
    });
    return _resumen(session, ctx, pago.eventId);
  }

  Future<ResumenPagos> _resumen(
    Session session,
    ContextoEquipo ctx,
    UuidValue eventId,
  ) async => resumirPagos(
    await EventPayment.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
    ),
    DateTime.now(),
  );

  Future<EventPayment> _pago(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final p = await EventPayment.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (p == null) {
      throw AetherException(code: 'not_found', message: 'El pago no existe.');
    }
    await eventoOperable(session, ctx, p.eventId);
    return p;
  }

  Future<void> _auditar(
    Session session,
    ContextoEquipo ctx,
    Transaction tx,
    UuidValue id,
    String action,
    Map<String, Object?>? before,
    Map<String, Object?>? after,
  ) => registrarAuditoria(
    session,
    tenantId: ctx.tenantId,
    actor: Actor.equipo(ctx.userId),
    entity: 'event_payment',
    entityId: id,
    action: action,
    before: before,
    after: after,
    transaction: tx,
  );

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);
}
