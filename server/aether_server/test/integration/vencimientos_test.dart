import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/quoting/vencimientos.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given sent quotes', (sessionBuilder, endpoints) {
    test(
      'when a sent quote is older than its validity then it expires and the event is lost',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'vence');
        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);

        // Aún vigente: nada cambia.
        expect(await vencerCotizaciones(session, DateTime.now()), 0);

        final pasados = DateTime.now().add(
          const Duration(days: diasVigenciaCotizacion + 1),
        );
        expect(await vencerCotizaciones(session, pasados), 1);

        final q = await Quote.db.findById(session, enviada.quote.id!);
        expect(q!.status, EstadoCotizacion.vencida);
        final evento = await Event.db.findById(session, e.evento.id!);
        expect(evento!.status, EstadoEvento.perdido);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.actor.equals('system'),
        );
        expect(auditoria.map((a) => a.entity).toSet(), {'quote', 'event'});

        // Idempotente.
        expect(await vencerCotizaciones(session, pasados), 0);

        final reabierta = await endpoints.quote.reabrir(admin, q.id!);
        expect(reabierta.quote.status, EstadoCotizacion.enviada);
        expect(reabierta.quote.version, enviada.quote.version);
        expect(reabierta.quote.total, enviada.quote.total);
        expect(
          reabierta.lines.map((l) => l.id),
          enviada.lines.map((l) => l.id),
        );
        expect(reabierta.quote.sentAt, isNotNull);
        expect(
          reabierta.quote.sentAt!.isBefore(enviada.quote.sentAt!),
          isFalse,
        );
        expect(
          (await Event.db.findById(session, e.evento.id!))!.status,
          EstadoEvento.cotizado,
        );
        expect(await vencerCotizaciones(session, DateTime.now()), 0);
      },
    );

    test(
      'when the event still has an accepted quote then it is not lost',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'vence-aceptada');
        final admin = como(sessionBuilder, e.admin);
        final v1 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, v1.quote.id!);
        await endpoints.quote.aceptar(admin, v1.quote.id!);
        final v2 = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 120),
        );
        await endpoints.quote.enviar(admin, v2.quote.id!);

        final pasados = DateTime.now().add(
          const Duration(days: diasVigenciaCotizacion + 1),
        );
        expect(await vencerCotizaciones(session, pasados), 1);

        final evento = await Event.db.findById(session, e.evento.id!);
        expect(evento!.status, EstadoEvento.cotizado);
      },
    );
  });
}
