import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/whatsapp/cola_whatsapp.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

class _Falso implements EnviadorWhatsapp {
  _Falso({this.falla = false});

  final bool falla;
  final enviados = <String>[];

  @override
  Future<String> enviar({
    required String telefono,
    required String plantilla,
    required List<String> parametros,
  }) async {
    if (falla) throw StateError('sin red');
    enviados.add('$telefono:$plantilla:${parametros.first}');
    return 'wamid.${enviados.length}';
  }
}

void main() {
  test('esperaReintento crece 1, 2, 4, 8 minutos', () {
    expect(
      [for (var i = 1; i <= 4; i++) esperaReintento(i).inMinutes],
      [1, 2, 4, 8],
    );
  });

  withServerpod('Given the WhatsApp queue', (sessionBuilder, endpoints) {
    Future<Escenario> conInvitados(String sub) async {
      final e = await Escenario.sembrar(sessionBuilder.build(), sub);
      await endpoints.invitados.agregar(
        como(sessionBuilder, e.admin),
        e.evento.id!,
        [
          NuevoInvitado(name: 'Ana', phone: '5512345678', seats: 2),
          NuevoInvitado(name: 'Beto', seats: 1),
        ],
      );
      return e;
    }

    test(
      'when invitations are queued then only guests with phone are queued and repeating does not duplicate',
      () async {
        final session = sessionBuilder.build();
        final e = await conInvitados('wa-encola');
        final admin = como(sessionBuilder, e.admin);

        expect(
          await endpoints.invitados.enviarInvitaciones(admin, e.evento.id!),
          1,
        );
        expect(
          await endpoints.invitados.enviarInvitaciones(admin, e.evento.id!),
          0,
        );

        final cola = await WhatsappMessage.db.find(session);
        expect(cola, hasLength(1));
        expect(cola.single.toPhone, '+525512345678');
        expect(cola.single.status, EstadoMensaje.encolado);
        final lista = await endpoints.invitados.listar(admin, e.evento.id!);
        expect(
          lista.firstWhere((i) => i.guest.name == 'Ana').guest.rsvp,
          EstadoRsvp.enviado,
        );
      },
    );

    test(
      'when the queue runs then messages go out with the provider id',
      () async {
        final session = sessionBuilder.build();
        final e = await conInvitados('wa-envia');
        await endpoints.invitados.enviarInvitaciones(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );
        final falso = _Falso();

        expect(await procesarColaWhatsapp(session, falso, DateTime.now()), 1);
        expect(
          falso.enviados.single,
          startsWith('+525512345678:invitacion_evento:Ana'),
        );
        final m = (await WhatsappMessage.db.find(session)).single;
        expect(m.status, EstadoMensaje.enviado);
        expect(m.providerMessageId, 'wamid.1');
        expect(await procesarColaWhatsapp(session, falso, DateTime.now()), 0);
      },
    );

    test(
      'when sending fails then it retries later and ends as failed',
      () async {
        final session = sessionBuilder.build();
        final e = await conInvitados('wa-falla');
        await endpoints.invitados.enviarInvitaciones(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        );
        final roto = _Falso(falla: true);
        var ahora = DateTime.now();

        expect(await procesarColaWhatsapp(session, roto, ahora), 0);
        var m = (await WhatsappMessage.db.find(session)).single;
        expect(m.status, EstadoMensaje.encolado);
        expect(m.attempts, 1);
        expect(m.lastError, contains('sin red'));

        // Antes de la espera no se reintenta.
        await procesarColaWhatsapp(session, roto, ahora);
        expect((await WhatsappMessage.db.find(session)).single.attempts, 1);

        for (var i = 0; i < maxIntentosWhatsapp; i++) {
          ahora = ahora.add(const Duration(hours: 1));
          await procesarColaWhatsapp(session, roto, ahora);
        }
        m = (await WhatsappMessage.db.find(session)).single;
        expect(m.status, EstadoMensaje.fallido);
        expect(m.attempts, maxIntentosWhatsapp);
      },
    );

    test('when a guest opted out then no invitation is queued', () async {
      final session = sessionBuilder.build();
      final e = await conInvitados('wa-baja');
      final ana = (await Guest.db.find(session)).firstWhere(
        (g) => g.name == 'Ana',
      );
      await Guest.db.updateRow(session, ana.copyWith(optOut: true));

      expect(
        await endpoints.invitados.enviarInvitaciones(
          como(sessionBuilder, e.admin),
          e.evento.id!,
        ),
        0,
      );
    });
  });
}
