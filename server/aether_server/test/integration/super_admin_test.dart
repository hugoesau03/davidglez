import 'package:aether_server/src/auth/super_admin.dart';
import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Future<AppUser> _aether(Session session, String correo) async {
  final u = await asegurarSuperAdmin(session, correo);
  return AppUser.db.updateRow(
    session,
    u.copyWith(authUserId: const Uuid().v4obj()),
  );
}

void main() {
  withServerpod('Given the Aether super admin panel', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when the super admin lists planners then each comes with its users and events',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'sa-lista');
        final aether = como(
          sessionBuilder,
          await _aether(session, 'a@aether.mx'),
        );

        final lista = await endpoints.tenantAdmin.listarPlaneadores(aether);
        final suyo = lista.singleWhere((p) => p.tenant.id == e.tenant.id);

        expect(suyo.usuarios, 3);
        expect(suyo.usuariosActivos, 3);
        expect(suyo.eventos, 1);
        expect(suyo.correoAdmin, e.admin.email);
      },
    );

    test(
      'when the super admin invites and deactivates a user then it is audited',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'sa-usuarios');
        final aether = como(
          sessionBuilder,
          await _aether(session, 'b@aether.mx'),
        );

        final invitado = await endpoints.tenantAdmin.invitarUsuario(
          aether,
          e.tenant.id!,
          'Nuevo@Correo.mx',
          'Nuevo',
          Role.coordinador,
        );
        expect(invitado.email, 'nuevo@correo.mx');
        expect(invitado.tenantId, e.tenant.id);

        final apagado = await endpoints.tenantAdmin.cambiarAcceso(
          aether,
          e.coordinador.id!,
          false,
        );
        expect(apagado.active, isFalse);
        expect(
          (await endpoints.tenantAdmin.usuariosDe(
            aether,
            e.tenant.id!,
          )).map((u) => u.email),
          contains('nuevo@correo.mx'),
        );
        final log = await AuditLog.db.find(
          session,
          where: (t) =>
              t.tenantId.equals(e.tenant.id!) & t.entity.equals('app_user'),
        );
        expect(log.map((l) => l.action), containsAll(['invite', 'deactivate']));
      },
    );

    test(
      'when a planner admin uses the super admin panel then it is forbidden',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'sa-prohibido');
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          endpoints.tenantAdmin.listarPlaneadores(admin),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          endpoints.tenantAdmin.cambiarAcceso(admin, e.coordinador.id!, false),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          endpoints.tenantAdmin.usuariosDe(admin, e.tenant.id!),
          errorDeNegocio('forbidden'),
        );
      },
    );

    test(
      'when the super admin email belongs to a planner user then it is not taken over',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'sa-correo');

        await expectLater(
          asegurarSuperAdmin(session, e.admin.email),
          errorDeNegocio('already_exists'),
        );
        final igual = await asegurarSuperAdmin(session, 'c@aether.mx');
        expect((await asegurarSuperAdmin(session, 'C@aether.mx')).id, igual.id);
        expect(igual.tenantId, isNull);
        expect(igual.role, Role.superAdmin);
      },
    );
  });
}
