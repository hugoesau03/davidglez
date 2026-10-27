import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Valida una regla de precio; devuelve el mensaje de error o nulo si es válida.
String? validarRegla(PricingRule r) {
  if (r.name.trim().isEmpty) return 'Escribe el nombre de la regla.';
  switch (r.type) {
    case TipoPricingRule.recargoPorcentaje:
    case TipoPricingRule.descuentoPorcentaje:
      final p = r.percentageValue;
      if (p == null || p <= 0 || p > 1) {
        return 'El porcentaje debe estar entre 1 % y 100 %.';
      }
    case TipoPricingRule.descuentoFijo:
    case TipoPricingRule.minimoCompra:
      final f = r.fixedValue;
      if (f == null || f <= 0) return 'El monto debe ser mayor a cero.';
  }
  final dias = r.weekdays;
  if (dias != null && dias.any((d) => d < 1 || d > 7)) {
    return 'Los días de la semana deben ir de lunes (1) a domingo (7).';
  }
  if (r.validFrom != null &&
      r.validUntil != null &&
      r.validUntil!.isBefore(r.validFrom!)) {
    return 'La vigencia termina antes de empezar.';
  }
  return null;
}

/// Reglas de precio del planeador: recargos por día o temporada, descuentos
/// con vigencia y mínimos de compra (CLAUDE.md sección 6). Solo el admin.
class ReglasEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) =>
      requerirEquipo(session, roles: {Role.adminPlaneador});

  Future<List<PricingRule>> listar(Session session) async {
    final ctx = await _admin(session);
    return PricingRule.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.orderIndex.asc(), t.createdAt.asc()],
    );
  }

  /// Crea (sin id) o edita una regla. El tenant sale de la sesión.
  Future<PricingRule> guardar(Session session, PricingRule regla) async {
    final ctx = await _admin(session);
    final error = validarRegla(regla);
    if (error != null) {
      throw AetherException(code: 'invalid_request', message: error);
    }
    final limpia = regla.copyWith(
      tenantId: ctx.tenantId,
      name: regla.name.trim(),
    );

    return session.db.transaction((tx) async {
      if (regla.id == null) {
        final nueva = await PricingRule.db.insertRow(
          session,
          limpia,
          transaction: tx,
        );
        await _auditar(session, ctx, tx, nueva.id!, 'create', null, {
          'name': nueva.name,
          'type': nueva.type.name,
        });
        return nueva;
      }
      final actual = await PricingRule.db.findFirstRow(
        session,
        where: (t) => t.id.equals(regla.id!) & t.tenantId.equals(ctx.tenantId),
        transaction: tx,
      );
      if (actual == null) {
        throw AetherException(
          code: 'not_found',
          message: 'La regla no existe.',
        );
      }
      final editada = await PricingRule.db.updateRow(
        session,
        limpia.copyWith(
          createdAt: actual.createdAt,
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
        {'name': actual.name, 'active': actual.active},
        {'name': editada.name, 'active': editada.active},
      );
      return editada;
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
    entity: 'pricing_rule',
    entityId: id,
    action: action,
    before: before,
    after: after,
    transaction: tx,
  );
}
