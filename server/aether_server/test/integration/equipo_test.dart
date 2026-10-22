import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given team accounts', (sessionBuilder, endpoints) {
    TestSessionBuilder conCuenta(UuidValue authUserId) =>
        sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUserId.toString(),
            {},
          ),
        );

    test(
      'when an invited person logs in for the first time then the account is linked by verified email',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'vincular');
        final invitada = await AppUser.db.insertRow(
          session,
          AppUser(
            tenantId: e.tenant.id!,
            email: 'lucia@vincular.mx',
            name: 'Lucía',
            role: Role.coordinador,
          ),
        );
        final authUser = await const AuthUsers().create(session);
        await EmailAccount.db.insertRow(
          session,
          EmailAccount(
            authUserId: authUser.id,
            email: 'lucia@vincular.mx',
            passwordHash: 'x',
          ),
        );

        final yo = await endpoints.equipo.yo(conCuenta(authUser.id));

        expect(yo.id, invitada.id);
        expect(yo.authUserId, authUser.id);
        expect(yo.tenantId, e.tenant.id);
      },
    );

    test(
      'when someone logs in without an invitation then they get no access',
      () async {
        final session = sessionBuilder.build();
        final authUser = await const AuthUsers().create(session);
        await EmailAccount.db.insertRow(
          session,
          EmailAccount(
            authUserId: authUser.id,
            email: 'extrano@correo.mx',
            passwordHash: 'x',
          ),
        );

        await expectLater(
          () => endpoints.equipo.yo(conCuenta(authUser.id)),
          errorDeNegocio('not_invited'),
        );
      },
    );

    test(
      'when the admin invites someone then only admins can do it and emails are unique',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'invitar');

        final invitado = await endpoints.equipo.invitar(
          como(sessionBuilder, e.admin),
          '  Pedro@Invitar.MX ',
          'Pedro',
          Role.coordinador,
        );
        expect(invitado.email, 'pedro@invitar.mx');
        expect(invitado.tenantId, e.tenant.id);
        expect(invitado.authUserId, isNull);

        await expectLater(
          () => endpoints.equipo.invitar(
            como(sessionBuilder, e.coordinador),
            'otra@invitar.mx',
            'Otra',
            Role.coordinador,
          ),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          () => endpoints.equipo.invitar(
            como(sessionBuilder, e.admin),
            'pedro@invitar.mx',
            'Pedro',
            Role.adminPlaneador,
          ),
          errorDeNegocio('already_exists'),
        );
        await expectLater(
          () => endpoints.equipo.invitar(
            como(sessionBuilder, e.admin),
            'jefe@invitar.mx',
            'Jefe',
            Role.superAdmin,
          ),
          errorDeNegocio('invalid_request'),
        );
      },
    );

    test(
      'when the admin deactivates someone then that person loses access',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'desactivar');

        await endpoints.equipo.desactivar(
          como(sessionBuilder, e.admin),
          e.coordinador.id!,
        );

        await expectLater(
          () => endpoints.equipo.yo(como(sessionBuilder, e.coordinador)),
          errorDeNegocio('not_invited'),
        );
        await expectLater(
          () => endpoints.equipo.desactivar(
            como(sessionBuilder, e.admin),
            e.admin.id!,
          ),
          errorDeNegocio('invalid_request'),
        );
      },
    );

    test(
      'when the super admin creates a tenant then its first admin is invited',
      () async {
        final session = sessionBuilder.build();
        final superAdmin = await AppUser.db.insertRow(
          session,
          AppUser(
            authUserId: const Uuid().v4obj(),
            email: 'soporte@aether.mx',
            name: 'Aether',
            role: Role.superAdmin,
          ),
        );

        final tenant = await endpoints.tenantAdmin.crearTenant(
          como(sessionBuilder, superAdmin),
          'Bodas Felices',
          'Bodas-Felices',
          'dueña@bodasfelices.mx',
          'Mariana',
        );

        expect(tenant.subdomain, 'bodas-felices');
        final admin = await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('dueña@bodasfelices.mx'),
        );
        expect(admin!.tenantId, tenant.id);
        expect(admin.role, Role.adminPlaneador);

        final e = await Escenario.sembrar(session, 'no-es-aether');
        await expectLater(
          () => endpoints.tenantAdmin.crearTenant(
            como(sessionBuilder, e.admin),
            'Otro',
            'otro-tenant',
            'x@otro.mx',
            'X',
          ),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          () => endpoints.quote.calcular(
            como(sessionBuilder, superAdmin),
            e.solicitud(),
          ),
          errorDeNegocio('forbidden'),
        );
      },
    );
  });
}
