import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';

/// Margen de un evento: ingreso sin IVA contra costos registrados o, si no
/// hay ninguno, el costo estimado de las opciones (CLAUDE.md sección 9).
({int cost, bool costIsReal, int margin, double marginPercent}) calcularMargen({
  required int ingreso,
  required List<int> costosRegistrados,
  required int costoEstimado,
}) {
  final real = costosRegistrados.isNotEmpty;
  final costo = real
      ? costosRegistrados.fold<int>(0, (s, c) => s + c)
      : costoEstimado;
  final margen = ingreso - costo;
  return (
    cost: costo,
    costIsReal: real,
    margin: margen,
    marginPercent: ingreso == 0 ? 0 : margen * 100 / ingreso,
  );
}

/// Costos y rentabilidad por evento. Es información financiera: solo el admin
/// (CLAUDE.md secciones 4 y 9).
class RentabilidadEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('rentabilidad') && ctx.veDinero);
    return ctx;
  }

  /// Una fila por evento con cotización aceptada, el más reciente primero.
  Future<List<RentabilidadEvento>> reporte(Session session) async {
    final ctx = await _admin(session);
    final aceptadas = await Quote.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCotizacion.aceptada),
      orderByList: (t) => [t.version.desc()],
    );
    // La versión más reciente aceptada de cada evento.
    final porEvento = <UuidValue, Quote>{};
    for (final q in aceptadas) {
      porEvento.putIfAbsent(q.eventId, () => q);
    }
    if (porEvento.isEmpty) return [];

    final eventos = await Event.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) & t.id.inSet(porEvento.keys.toSet()),
      include: Event.include(client: EventClient.include()),
      orderByList: (t) => [t.date.desc()],
    );
    final costos = await EventCost.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
    );
    return [
      for (final e in eventos)
        _fila(
          e,
          porEvento[e.id]!,
          [
            for (final c in costos)
              if (c.eventId == e.id) c.amount,
          ],
        ),
    ];
  }

  /// Ingreso y costo estimado por categoría, sumando la versión aceptada más
  /// reciente de cada evento. Los costos reales no se reparten por categoría.
  Future<List<RentabilidadCategoria>> porCategoria(Session session) async {
    final ctx = await _admin(session);
    final aceptadas = await Quote.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCotizacion.aceptada),
      orderByList: (t) => [t.version.desc()],
    );
    final ultimas = <UuidValue, Quote>{};
    for (final q in aceptadas) {
      ultimas.putIfAbsent(q.eventId, () => q);
    }
    if (ultimas.isEmpty) return [];
    final lineas = await QuoteLine.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.quoteId.inSet({for (final q in ultimas.values) q.id!}),
    );
    final ingreso = <String, int>{};
    final costo = <String, int>{};
    for (final l in lineas) {
      ingreso[l.categoryName] = (ingreso[l.categoryName] ?? 0) + l.amount;
      costo[l.categoryName] = (costo[l.categoryName] ?? 0) + l.totalCost;
    }
    return [
      for (final n in ingreso.keys)
        RentabilidadCategoria(
          name: n,
          income: ingreso[n]!,
          cost: costo[n] ?? 0,
        ),
    ]..sort((a, b) => (b.income - b.cost).compareTo(a.income - a.cost));
  }

  Future<CostosEvento> costos(Session session, UuidValue eventId) async {
    final ctx = await _admin(session);
    await eventoOperable(session, ctx, eventId);
    return _costosDe(session, ctx, eventId);
  }

  Future<CostosEvento> agregarCosto(
    Session session,
    UuidValue eventId,
    String? vendorName,
    String concept,
    String? category,
    int amount,
  ) async {
    final ctx = await _admin(session);
    await eventoOperable(session, ctx, eventId);
    final concepto = concept.trim();
    if (concepto.isEmpty) throw _invalida('Escribe el concepto del costo.');
    if (amount <= 0) throw _invalida('El monto debe ser mayor a cero.');
    String? limpio(String? v) => (v?.trim().isEmpty ?? true) ? null : v!.trim();

    await session.db.transaction((tx) async {
      final costo = await EventCost.db.insertRow(
        session,
        EventCost(
          tenantId: ctx.tenantId,
          eventId: eventId,
          vendorName: limpio(vendorName),
          concept: concepto,
          category: limpio(category),
          amount: amount,
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, costo.id!, 'create', null, {
        'eventId': eventId.toString(),
        'concept': concepto,
        'amount': amount,
      });
    });
    return _costosDe(session, ctx, eventId);
  }

  Future<CostosEvento> marcarCostoPagado(
    Session session,
    UuidValue costId,
    bool paid,
  ) async {
    final ctx = await _admin(session);
    final costo = await _costo(session, ctx, costId);
    if (costo.paid != paid) {
      await session.db.transaction((tx) async {
        await EventCost.db.updateRow(
          session,
          costo.copyWith(paid: paid, updatedAt: DateTime.now().toUtc()),
          transaction: tx,
        );
        await _auditar(
          session,
          ctx,
          tx,
          costo.id!,
          'paid',
          {'paid': costo.paid},
          {'paid': paid},
        );
      });
    }
    return _costosDe(session, ctx, costo.eventId);
  }

  Future<CostosEvento> eliminarCosto(Session session, UuidValue costId) async {
    final ctx = await _admin(session);
    final costo = await _costo(session, ctx, costId);
    await session.db.transaction((tx) async {
      await EventCost.db.deleteRow(session, costo, transaction: tx);
      await _auditar(
        session,
        ctx,
        tx,
        costo.id!,
        'delete',
        {'concept': costo.concept, 'amount': costo.amount},
        null,
      );
    });
    return _costosDe(session, ctx, costo.eventId);
  }

  RentabilidadEvento _fila(Event e, Quote q, List<int> costos) {
    final m = calcularMargen(
      ingreso: q.base,
      costosRegistrados: costos,
      costoEstimado: q.estimatedCost,
    );
    return RentabilidadEvento(
      eventId: e.id!,
      clientName: e.client?.name ?? '',
      type: e.type,
      date: e.date,
      status: e.status,
      income: q.base,
      cost: m.cost,
      costIsReal: m.costIsReal,
      margin: m.margin,
      marginPercent: m.marginPercent,
    );
  }

  Future<CostosEvento> _costosDe(
    Session session,
    ContextoEquipo ctx,
    UuidValue eventId,
  ) async {
    final lista = await EventCost.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.createdAt.asc()],
    );
    final aceptada = await Quote.db.findFirstRow(
      session,
      where: (t) =>
          t.eventId.equals(eventId) &
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCotizacion.aceptada),
      orderByList: (t) => [t.version.desc()],
    );
    final m = calcularMargen(
      ingreso: aceptada?.base ?? 0,
      costosRegistrados: [for (final c in lista) c.amount],
      costoEstimado: aceptada?.estimatedCost ?? 0,
    );
    return CostosEvento(
      costs: lista,
      income: aceptada?.base ?? 0,
      cost: m.cost,
      costIsReal: m.costIsReal,
      margin: m.margin,
      marginPercent: m.marginPercent,
    );
  }

  Future<EventCost> _costo(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final c = await EventCost.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (c == null) {
      throw AetherException(code: 'not_found', message: 'El costo no existe.');
    }
    await eventoOperable(session, ctx, c.eventId);
    return c;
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
    entity: 'event_cost',
    entityId: id,
    action: action,
    before: before,
    after: after,
    transaction: tx,
  );

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);
}
