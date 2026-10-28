import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../portal/portal_tokens.dart';

/// Atajos solo para desarrollo local. Fuera del modo `development` todo
/// aquí se rechaza.
class DevEndpoint extends Endpoint {
  static const _correoDemo = 'admin@demo.mx';

  /// Inicia sesión como el admin del planeador demo, creándolo si no existe.
  Future<AuthSuccess> entrarComoDemo(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw AetherException(
        code: 'forbidden',
        message: 'Solo disponible en desarrollo.',
      );
    }

    final authUserId = await session.db.transaction((tx) async {
      final tenant =
          await Tenant.db.findFirstRow(
            session,
            where: (t) => t.subdomain.equals('demo'),
            transaction: tx,
          ) ??
          await Tenant.db.insertRow(
            session,
            Tenant(name: 'Planeador Demo', subdomain: 'demo'),
            transaction: tx,
          );

      var admin =
          await AppUser.db.findFirstRow(
            session,
            where: (t) => t.email.equals(_correoDemo),
            transaction: tx,
          ) ??
          await AppUser.db.insertRow(
            session,
            AppUser(
              tenantId: tenant.id!,
              email: _correoDemo,
              name: 'Admin Demo',
              role: Role.adminPlaneador,
            ),
            transaction: tx,
          );

      if (admin.authUserId == null) {
        final authUser = await const AuthUsers().create(
          session,
          transaction: tx,
        );
        admin = await AppUser.db.updateRow(
          session,
          admin.copyWith(authUserId: authUser.id, active: true),
          transaction: tx,
        );
      }
      await _sembrarEventosDemo(session, tenant.id!, tx);
      return admin.authUserId!;
    });

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUserId,
      method: 'dev',
    );
  }

  /// Link del portal del primer evento del planeador demo, para probar la
  /// vista del cliente sin pedirle el link a nadie. Cada llamada genera uno
  /// nuevo (el anterior deja de servir).
  Future<PortalLink> entrarComoClienteDemo(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw AetherException(
        code: 'forbidden',
        message: 'Solo disponible en desarrollo.',
      );
    }
    final tenant = await Tenant.db.findFirstRow(
      session,
      where: (t) => t.subdomain.equals('demo'),
    );
    final evento = tenant == null
        ? null
        : await Event.db.findFirstRow(
            session,
            where: (t) => t.tenantId.equals(tenant.id!),
            orderByList: (t) => [t.date.asc()],
          );
    if (evento == null) {
      throw AetherException(
        code: 'not_found',
        message: 'Primero entra como demo para crear los eventos de ejemplo.',
      );
    }
    final link = emitirLinkDePortal(session, evento.date);
    await Event.db.updateRow(
      session,
      evento.copyWith(
        portalTokenHash: link.hash,
        portalTokenExpiresAt: link.expiresAt,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return PortalLink(
      eventId: evento.id!,
      token: link.token,
      expiresAt: link.expiresAt,
    );
  }

  Future<void> _sembrarEventosDemo(
    Session session,
    UuidValue tenantId,
    Transaction tx,
  ) async {
    final yaHay = await Event.db.count(
      session,
      where: (t) => t.tenantId.equals(tenantId),
      transaction: tx,
    );
    if (yaHay > 0) return;

    final ejemplos = [
      (
        'Ana y Luis',
        'boda',
        DateTime.utc(2026, 12, 12),
        'Hacienda San Gabriel',
        EstadoEvento.confirmado,
      ),
      (
        'Familia Ramírez',
        'xv_anos',
        DateTime.utc(2027, 2, 20),
        'Salón Los Arcos',
        EstadoEvento.cotizado,
      ),
      (
        'Empresa Norte',
        'empresarial',
        DateTime.utc(2027, 4, 5),
        null,
        EstadoEvento.prospecto,
      ),
    ];
    for (final (cliente, tipo, fecha, lugar, estado) in ejemplos) {
      final c = await EventClient.db.insertRow(
        session,
        EventClient(tenantId: tenantId, name: cliente, origin: 'demo'),
        transaction: tx,
      );
      await Event.db.insertRow(
        session,
        Event(
          tenantId: tenantId,
          clientId: c.id!,
          type: tipo,
          date: fecha,
          place: lugar,
          status: estado,
        ),
        transaction: tx,
      );
    }
  }
}
