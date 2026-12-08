import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../tenants/ajustes_endpoint.dart' show esLinkWeb;
import 'inventario.dart';

/// Inventario de mobiliario (CLAUDE.md sección 9). Solo el admin.
class InventarioEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('inventario'));
    return ctx;
  }

  /// Artículos activos con su disponibilidad en [fecha].
  Future<List<DisponibilidadArticulo>> listar(
    Session session,
    DateTime fecha,
  ) async {
    final ctx = await _admin(session);
    final items = await InventoryItem.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId) & t.active.equals(true),
      orderByList: (t) => [t.name.asc()],
    );
    final reservas = await InventoryReservation.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
    );
    return [for (final i in items) disponibilidadEn(i, reservas, fecha)];
  }

  /// Lo que sale y regresa en un evento: sus reservas con el nombre del
  /// artículo.
  Future<List<CargaArticulo>> listaDeCarga(
    Session session,
    UuidValue eventId,
  ) async {
    final ctx = await _admin(session);
    await eventoOperable(session, ctx, eventId);
    final reservas = await InventoryReservation.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.tenantId.equals(ctx.tenantId),
    );
    if (reservas.isEmpty) return [];
    final articulos = {
      for (final i in await InventoryItem.db.find(
        session,
        where: (t) => t.tenantId.equals(ctx.tenantId),
      ))
        i.id!: i,
    };
    return [
      for (final r in reservas)
        CargaArticulo(
          itemId: r.itemId,
          itemName: articulos[r.itemId]?.name ?? 'Artículo',
          quantity: r.quantity,
          outDate: r.outDate,
          returnDate: r.returnDate,
        ),
    ]..sort((a, b) => a.itemName.compareTo(b.itemName));
  }

  /// Registra una renta externa para cubrir un faltante: se suma a los costos
  /// del evento (CLAUDE.md sección 9). [totalCost] va en centavos, sin IVA.
  Future<EventCost> rentarFuera(
    Session session,
    UuidValue eventId,
    UuidValue itemId,
    int quantity,
    int totalCost,
    String? vendorName,
  ) async {
    final ctx = await _admin(session);
    ctx.exigir(ctx.veDinero);
    await eventoOperable(session, ctx, eventId);
    if (quantity < 1) throw _invalida('Indica cuántas piezas rentas.');
    if (totalCost <= 0) throw _invalida('El costo debe ser mayor a cero.');
    final articulo = await InventoryItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(itemId) & t.tenantId.equals(ctx.tenantId),
    );
    if (articulo == null) {
      throw AetherException(
        code: 'not_found',
        message: 'El artículo no existe.',
      );
    }
    return session.db.transaction((tx) async {
      final costo = await EventCost.db.insertRow(
        session,
        EventCost(
          tenantId: ctx.tenantId,
          eventId: eventId,
          vendorName: (vendorName?.trim().isEmpty ?? true)
              ? null
              : vendorName!.trim(),
          concept: 'Renta externa: ${articulo.name} × $quantity',
          category: 'Renta externa',
          amount: totalCost,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_cost',
        entityId: costo.id!,
        action: 'create',
        after: {
          'eventId': eventId.toString(),
          'concept': costo.concept,
          'amount': totalCost,
        },
        transaction: tx,
      );
      return costo;
    });
  }

  /// Crea (sin [itemId]) o edita un artículo.
  Future<InventoryItem> guardar(
    Session session,
    UuidValue? itemId,
    String name,
    String? category,
    int total,
    int cost,
    int inMaintenance,
    bool active, [
    String? photoUrl,
  ]) async {
    final ctx = await _admin(session);
    final foto = photoUrl?.trim() ?? '';
    if (foto.isNotEmpty && !esLinkWeb(foto)) {
      throw _invalida('La foto debe ser un link que empiece con https://.');
    }
    final nombre = name.trim();
    if (nombre.isEmpty) throw _invalida('Escribe el nombre del artículo.');
    if (total < 0 || cost < 0 || inMaintenance < 0) {
      throw _invalida('Las cantidades no pueden ser negativas.');
    }
    if (inMaintenance > total) {
      throw _invalida('Hay más piezas en mantenimiento que en total.');
    }
    final categoria = (category?.trim().isEmpty ?? true)
        ? null
        : category!.trim();

    return session.db.transaction((tx) async {
      if (itemId == null) {
        final nuevo = await InventoryItem.db.insertRow(
          session,
          InventoryItem(
            tenantId: ctx.tenantId,
            name: nombre,
            category: categoria,
            total: total,
            cost: cost,
            inMaintenance: inMaintenance,
            active: active,
            photoUrl: foto.isEmpty ? null : foto,
          ),
          transaction: tx,
        );
        await _auditar(session, ctx, tx, nuevo.id!, 'create', null, {
          'name': nombre,
          'total': total,
        });
        return nuevo;
      }
      final actual = await InventoryItem.db.findFirstRow(
        session,
        where: (t) => t.id.equals(itemId) & t.tenantId.equals(ctx.tenantId),
        transaction: tx,
      );
      if (actual == null) {
        throw AetherException(
          code: 'not_found',
          message: 'El artículo no existe.',
        );
      }
      final editado = await InventoryItem.db.updateRow(
        session,
        actual.copyWith(
          name: nombre,
          category: categoria,
          total: total,
          cost: cost,
          inMaintenance: inMaintenance,
          active: active,
          photoUrl: foto.isEmpty ? null : foto,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditar(
        session,
        ctx,
        tx,
        actual.id!,
        'update',
        {'name': actual.name, 'total': actual.total, 'active': actual.active},
        {'name': nombre, 'total': total, 'active': active},
      );
      return editado;
    });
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
    entity: 'inventory_item',
    entityId: id,
    action: action,
    before: before,
    after: after,
    transaction: tx,
  );

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);
}
