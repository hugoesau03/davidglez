import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  withServerpod('Given the planner branding', (sessionBuilder, endpoints) {
    test(
      'when an admin saves the brand then the registration page uses it and the change is audited',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'marca');
        final admin = como(sessionBuilder, e.admin);

        final guardada = await endpoints.marca.guardar(
          admin,
          MarcaTenant(
            name: ' Eventos Aurora ',
            subdomain: 'ignorado',
            primaryColor: '#c2185b',
            secondaryColor: '',
          ),
        );

        expect(guardada.name, 'Eventos Aurora');
        expect(guardada.primaryColor, '#C2185B');
        expect(guardada.secondaryColor, isNull);
        expect(guardada.subdomain, e.tenant.subdomain);
        final publica = await endpoints.registro.marca(
          sessionBuilder,
          e.tenant.subdomain,
        );
        expect(publica.tenantName, 'Eventos Aurora');
        expect(publica.primaryColor, '#C2185B');
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.action.equals('branding_update'),
        );
        expect(auditoria, hasLength(1));
      },
    );

    test('when a color is not #RRGGBB then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'marca-color');

      await expectLater(
        () => endpoints.marca.guardar(
          como(sessionBuilder, e.admin),
          MarcaTenant(name: 'X', subdomain: 'x', primaryColor: 'rojo'),
        ),
        _lanza('invalid_request'),
      );
    });

    test('when the name is empty then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'marca-nombre');

      await expectLater(
        () => endpoints.marca.guardar(
          como(sessionBuilder, e.admin),
          MarcaTenant(name: ' ', subdomain: 'x'),
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when a coordinator reads or saves the brand then it is forbidden',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'marca-coord',
        );
        final coord = como(sessionBuilder, e.coordinador);

        await expectLater(
          () => endpoints.marca.obtener(coord),
          _lanza('forbidden'),
        );
        await expectLater(
          () => endpoints.marca.guardar(
            coord,
            MarcaTenant(name: 'X', subdomain: 'x'),
          ),
          _lanza('forbidden'),
        );
      },
    );

    test(
      'when an admin saves a logo then the portal, registration and panel use it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'marca-logo');
        final admin = como(sessionBuilder, e.admin);
        const logo = 'https://cdn.aether.mx/tenants/x/logo/abc.png';

        await endpoints.marca.guardar(
          admin,
          MarcaTenant(
            name: 'Aurora',
            subdomain: '',
            logoUrl: ' $logo ',
            logoOnLightUrl: '$logo?claro',
          ),
        );

        expect((await endpoints.marca.obtener(admin)).logoUrl, logo);
        expect(
          (await endpoints.marca.obtener(admin)).logoOnLightUrl,
          '$logo?claro',
        );
        expect(
          (await endpoints.registro.marca(
            sessionBuilder,
            e.tenant.subdomain,
          )).logoUrl,
          logo,
        );
        // El coordinador ve la marca en su menú aunque no pueda editarla.
        expect(
          (await endpoints.marca.paraPanel(
            como(sessionBuilder, e.coordinador),
          )).logoUrl,
          logo,
        );

        await endpoints.marca.guardar(
          admin,
          MarcaTenant(name: 'Aurora', subdomain: '', logoUrl: ''),
        );
        expect((await endpoints.marca.obtener(admin)).logoUrl, isNull);
        await expectLater(
          () => endpoints.marca.guardar(
            admin,
            MarcaTenant(name: 'Aurora', subdomain: '', logoUrl: 'logo.png'),
          ),
          _lanza('invalid_request'),
        );
      },
    );

    test(
      'when admins of two tenants save then each keeps its own brand',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'marca-a');
        final b = await Escenario.sembrar(session, 'marca-b');

        await endpoints.marca.guardar(
          como(sessionBuilder, a.admin),
          MarcaTenant(name: 'Solo A', subdomain: ''),
        );

        final deB = await endpoints.marca.obtener(
          como(sessionBuilder, b.admin),
        );
        expect(deB.name, b.tenant.name);
      },
    );
  });
}
