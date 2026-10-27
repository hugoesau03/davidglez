import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';

final _colorHex = RegExp(r'^#[0-9a-fA-F]{6}$');

/// Marca del planeador (ver CLAUDE.md sección 10). Solo el admin la edita; el
/// tenant sale siempre de la sesión.
class MarcaEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<MarcaTenant> obtener(Session session) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    return _aMarca(await _tenant(session, ctx));
  }

  Future<MarcaTenant> guardar(Session session, MarcaTenant marca) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});

    final nombre = marca.name.trim();
    if (nombre.isEmpty) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Escribe el nombre comercial.',
      );
    }
    final primario = _color(marca.primaryColor);
    final secundario = _color(marca.secondaryColor);

    final actual = await _tenant(session, ctx);
    return session.db.transaction((tx) async {
      final nuevo = await Tenant.db.updateRow(
        session,
        actual.copyWith(
          name: nombre,
          primaryColor: primario,
          secondaryColor: secundario,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'tenant',
        entityId: actual.id!,
        action: 'branding_update',
        before: {
          'name': actual.name,
          'primaryColor': actual.primaryColor,
          'secondaryColor': actual.secondaryColor,
        },
        after: {
          'name': nombre,
          'primaryColor': primario,
          'secondaryColor': secundario,
        },
        transaction: tx,
      );
      return _aMarca(nuevo);
    });
  }

  /// "#RRGGBB" en mayúsculas, o nulo si no se eligió color.
  String? _color(String? valor) {
    final v = valor?.trim();
    if (v == null || v.isEmpty) return null;
    if (!_colorHex.hasMatch(v)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Los colores deben ser como #C2185B.',
      );
    }
    return v.toUpperCase();
  }

  Future<Tenant> _tenant(Session session, ContextoEquipo ctx) async =>
      (await Tenant.db.findById(session, ctx.tenantId))!;

  MarcaTenant _aMarca(Tenant t) => MarcaTenant(
    name: t.name,
    subdomain: t.subdomain,
    logoUrl: t.logoUrl,
    primaryColor: t.primaryColor,
    secondaryColor: t.secondaryColor,
  );
}
