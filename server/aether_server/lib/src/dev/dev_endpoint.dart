import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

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
      return admin.authUserId!;
    });

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUserId,
      method: 'dev',
    );
  }
}
