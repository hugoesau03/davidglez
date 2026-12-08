import 'package:aether_server/src/archivos/fotos_endpoint.dart';
import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';
import 'dart:typed_data';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String code) =>
    throwsA(isA<AetherException>().having((e) => e.code, 'code', code));

void main() {
  withServerpod('Given the option photo upload', (sessionBuilder, endpoints) {
    test(
      'el cliente adjunta inspiración del propio evento y se conserva en la oferta',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'inspiracion');
        final admin = como(sessionBuilder, e.admin);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final permiso = await endpoints.portal.prepararFotoInspiracion(
          sessionBuilder,
          link.token,
          'referencia.jpg',
          3,
        );
        expect(
          permiso.path,
          startsWith(
            'tenants/${e.tenant.id}/eventos/${e.evento.id}/inspiracion/',
          ),
        );
        await session.storage.storeFile(
          storageId: 'public',
          path: permiso.path,
          byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
        );
        final url = await endpoints.portal.confirmarFotoInspiracion(
          sessionBuilder,
          link.token,
          permiso.path,
        );
        final id = e.opcion.id.toString();
        await endpoints.portal.enviarCambio(
          sessionBuilder,
          link.token,
          e.solicitud().copyWith(
            customizationNotes: {id: 'Colores marfil'},
            inspirationPhotos: {
              id: [url],
            },
          ),
        );
        final cambio = (await endpoints.cambios.pendientes(
          admin,
          e.evento.id!,
        )).single;
        final oferta = await endpoints.cambios.aprobar(admin, cambio.id!);
        expect(oferta.quote.customizationNotes?[id], 'Colores marfil');
        expect(oferta.quote.inspirationPhotos?[id], [url]);
        await expectLater(
          () => endpoints.portal.enviarCambio(
            sessionBuilder,
            link.token,
            e.solicitud().copyWith(
              inspirationPhotos: {
                id: ['https://otro.test/foto.jpg'],
              },
            ),
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.portal.prepararFotoInspiracion(
            sessionBuilder,
            link.token,
            'x.pdf',
            3,
          ),
          _lanza('invalid_request'),
        );
        final otro = await Escenario.sembrar(session, 'inspiracion-otro');
        final otroLink = await endpoints.equipo.generarLinkPortal(
          como(sessionBuilder, otro.admin),
          otro.evento.id!,
        );
        await expectLater(
          () => endpoints.portal.confirmarFotoInspiracion(
            sessionBuilder,
            otroLink.token,
            permiso.path,
          ),
          _lanza('invalid_request'),
        );
      },
    );

    test(
      'when the admin prepares a photo then it goes inside their tenant folder',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'foto-ok');

        final permiso = await endpoints.fotos.prepararSubida(
          como(sessionBuilder, e.admin),
          'Mesa Imperial.JPG',
          200000,
          'opcion',
        );

        expect(
          permiso.path,
          matches(
            RegExp('^tenants/${e.tenant.id}/opciones/[0-9a-f-]+\\.jpg\$'),
          ),
        );
        expect(permiso.uploadDescription, isNotEmpty);
      },
    );

    test(
      'when the file is not an image or too big then it is rejected',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'foto-mal');
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          () => endpoints.fotos.prepararSubida(
            admin,
            'menu.pdf',
            1000,
            'opcion',
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.fotos.prepararSubida(
            admin,
            'mesa.png',
            FotosEndpoint.maximoBytes + 1,
            'opcion',
          ),
          _lanza('invalid_request'),
        );
      },
    );

    test('when the use is a logo then it goes to the logo folder', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'foto-logo');
      final admin = como(sessionBuilder, e.admin);

      final permiso = await endpoints.fotos.prepararSubida(
        admin,
        'logo.png',
        1000,
        'logo',
      );
      expect(permiso.path, startsWith('tenants/${e.tenant.id}/logo/'));
      await expectLater(
        () => endpoints.fotos.prepararSubida(admin, 'x.png', 1000, 'otra'),
        _lanza('invalid_request'),
      );
    });

    test('when a coordinator tries to upload then it is forbidden', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'foto-coord');

      await expectLater(
        () => endpoints.fotos.prepararSubida(
          como(sessionBuilder, e.coordinador),
          'mesa.png',
          1000,
          'opcion',
        ),
        throwsA(anything),
      );
    });

    test(
      'when confirming a path of another tenant or not uploaded then it is rejected',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'foto-uno');
        final otro = await Escenario.sembrar(
          sessionBuilder.build(),
          'foto-otro',
        );
        final permiso = await endpoints.fotos.prepararSubida(
          como(sessionBuilder, e.admin),
          'mesa.webp',
          1000,
          'opcion',
        );

        await expectLater(
          () => endpoints.fotos.confirmarSubida(
            como(sessionBuilder, otro.admin),
            permiso.path,
          ),
          _lanza('forbidden'),
        );
        await expectLater(
          () => endpoints.fotos.confirmarSubida(
            como(sessionBuilder, e.admin),
            permiso.path,
          ),
          _lanza('invalid_request'),
        );
      },
    );
  });
}
