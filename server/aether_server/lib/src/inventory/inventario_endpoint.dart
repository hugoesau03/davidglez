import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import 'inventario.dart';

/// Inventario de mobiliario (CLAUDE.md sección 9). Solo el admin.
class InventarioEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) =>
      requerirEquipo(session, roles: {Role.adminPlaneador});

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

  /// Crea (sin [itemId]) o edita un artículo.
  Future<InventoryItem> guardar(
    Session session,
    UuidValue? itemId,
    String name,
    String? category,
    int total,
    int cost,
    int inMaintenance,
    bool active,
  ) async {
    final ctx = await _admin(session);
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
