import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../inventory/inventario.dart';

/// Resumen del tablero del planeador.
class TableroEndpoint extends Endpoint {
  static const _cuantosProximos = 5;

  @override
  bool get requireLogin => true;

  /// Indicadores y próximos eventos del tenant de la sesión. El coordinador
  /// solo cuenta sus eventos asignados y no recibe montos.
  Future<TableroResumen> resumen(Session session) async {
    final ctx = await requerirEquipo(session);
    final soloAsignados = !ctx.veTodosLosClientes;

    Expression<dynamic> delEquipo(EventTable t) => ctx.filtroEventos(t);

    Future<int> contar(Set<EstadoEvento> estados) => Event.db.count(
      session,
      where: (t) => delEquipo(t) & t.status.inSet(estados),
    );

    final ahora = DateTime.now().toUtc();
    final hoy = DateTime.utc(ahora.year, ahora.month, ahora.day);

    final proximos = await Event.db.find(
      session,
      where: (t) =>
          delEquipo(t) &
          (t.date >= hoy) &
          t.status.notInSet({EstadoEvento.perdido, EstadoEvento.realizado}),
      orderBy: (t) => t.date,
      limit: _cuantosProximos,
      include: Event.include(client: EventClient.include()),
    );

    return TableroResumen(
      activeEvents: await contar({
        EstadoEvento.confirmado,
        EstadoEvento.enPlaneacion,
      }),
      prospects: await contar({EstadoEvento.prospecto}),
      completedEvents: await contar({EstadoEvento.realizado}),
      monthRevenue: ctx.veCostos
          ? await _ingresosDelMes(session, ctx.tenantId, ahora)
          : null,
      pendingChanges: await _cambiosPendientes(session, ctx, soloAsignados),
      overduePayments: ctx.veCostos
          ? await _pagosVencidos(session, ctx.tenantId, hoy)
          : null,
      inventoryShortages: ctx.veCostos
          ? await _faltantes(session, ctx.tenantId, hoy)
          : null,
      upcoming: [
        for (final e in proximos)
          ProximoEvento(
            id: e.id!,
            type: e.type,
            date: e.date,
            clientName: e.client?.name ?? '',
            status: e.status,
            guests: await _invitados(session, ctx.tenantId, e.id!),
          ),
      ],
    );
  }

  Future<int> _cambiosPendientes(
    Session session,
    ContextoEquipo ctx,
    bool soloAsignados,
  ) async {
    final pendientes = await QuoteChangeRequest.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(ctx.tenantId) &
          t.status.equals(EstadoCambio.pendiente),
    );
    if (!soloAsignados || pendientes.isEmpty) return pendientes.length;
    final mios = await Event.db.find(session, where: ctx.filtroEventos);
    final ids = mios.map((e) => e.id).toSet();
    return pendientes.where((c) => ids.contains(c.eventId)).length;
  }

  /// Artículos con disponible negativo en alguna fecha reservada de los
  /// próximos 90 días.
  Future<int> _faltantes(
    Session session,
    UuidValue tenantId,
    DateTime hoy,
  ) async {
    final limite = hoy.add(const Duration(days: 90));
    final reservas = await InventoryReservation.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(tenantId) &
          (t.returnDate >= hoy) &
          (t.outDate <= limite),
    );
    if (reservas.isEmpty) return 0;
    final articulos = {
      for (final i in await InventoryItem.db.find(
        session,
        where: (t) => t.tenantId.equals(tenantId) & t.active.equals(true),
      ))
        i.id!: i,
    };
    final cortos = <UuidValue>{};
    for (final r in reservas) {
      final articulo = articulos[r.itemId];
      if (articulo == null) continue;
      // Basta mirar los días de inicio de cada reserva: el máximo de uso
      // simultáneo ocurre cuando empieza alguna.
      if (disponibilidadEn(articulo, reservas, r.outDate).available < 0) {
        cortos.add(r.itemId);
      }
    }
    return cortos.length;
  }

  Future<int> _pagosVencidos(
    Session session,
    UuidValue tenantId,
    DateTime hoy,
  ) async {
    final vencidos = await EventPayment.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(tenantId) &
          t.status.equals(EstadoPago.pendiente) &
          (t.dueDate < hoy),
    );
    return vencidos.fold<int>(0, (s, p) => s + p.amount);
  }

  Future<int> _ingresosDelMes(
    Session session,
    UuidValue tenantId,
    DateTime ahora,
  ) async {
    final inicioMes = DateTime.utc(ahora.year, ahora.month);
    final aceptadas = await Quote.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(tenantId) &
          t.status.equals(EstadoCotizacion.aceptada) &
          (t.acceptedAt >= inicioMes),
    );
    final extras = await ExtraEvento.db.find(
      session,
      where: (t) =>
          t.tenantId.equals(tenantId) &
          t.status.equals(EstadoExtra.aceptado) &
          (t.updatedAt >= inicioMes),
    );
    return extras.fold<int>(
      aceptadas.fold<int>(0, (suma, q) => suma + q.total),
      (suma, e) => suma + e.amount!,
    );
  }

  Future<int?> _invitados(
    Session session,
    UuidValue tenantId,
    UuidValue eventId,
  ) async {
    final ultima = await Quote.db.findFirstRow(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(tenantId),
      orderByList: (t) => [t.version.desc()],
    );
    return ultima?.guests;
  }
}
