import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../registro/revalidar_sitio.dart';
import '../tenants/ajustes_endpoint.dart' show esLinkWeb;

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

  /// Nombre, logo y colores para el menú del panel. Lo ve todo el equipo
  /// (también el coordinador); solo el admin la edita.
  Future<MarcaTenant> paraPanel(Session session) async {
    final ctx = await requerirEquipo(session);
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
    final logoUrl = _logo(marca.logoUrl);
    final logoClaro = _logo(marca.logoOnLightUrl);

    final actual = await _tenant(session, ctx);
    final guardada = await session.db.transaction((tx) async {
      final nuevo = await Tenant.db.updateRow(
        session,
        actual.copyWith(
          name: nombre,
          logoUrl: logoUrl,
          logoOnLightUrl: logoClaro,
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
          'logoUrl': actual.logoUrl,
          'logoOnLightUrl': actual.logoOnLightUrl,
          'primaryColor': actual.primaryColor,
          'secondaryColor': actual.secondaryColor,
        },
        after: {
          'name': nombre,
          'logoUrl': logoUrl,
          'logoOnLightUrl': logoClaro,
          'primaryColor': primario,
          'secondaryColor': secundario,
        },
        transaction: tx,
      );
      return _aMarca(nuevo);
    });
    await revalidarSitio(session, ctx.tenantId);
    return guardada;
  }

  /// Link limpio del logo, o nulo si no hay.
  String? _logo(String? valor) {
    final v = valor?.trim();
    if (v == null || v.isEmpty) return null;
    if (!esLinkWeb(v)) {
      throw AetherException(
        code: 'invalid_request',
        message: 'El logo debe ser una imagen subida o un link web.',
      );
    }
    return v;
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
    logoOnLightUrl: t.logoOnLightUrl,
    primaryColor: t.primaryColor,
    secondaryColor: t.secondaryColor,
  );
}
