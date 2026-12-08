import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/notificaciones/notificar.dart';
import 'package:aether_server/src/notificaciones/pagos_vencidos.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the team notifications', (sessionBuilder, endpoints) {
    test(
      'when a prospect registers then admins are notified, not users who cannot see it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'notif-prospecto');

        await endpoints.registro.registrar(
          sessionBuilder,
          e.tenant.subdomain,
          RegistroProspecto(
            name: 'Hugo Romo',
            phone: '449 437 7422',
            type: 'boda',
            date: DateTime.now().toUtc().add(const Duration(days: 200)),
            guests: 200,
          ),
        );

        final delAdmin = await endpoints.notificaciones.listar(
          como(sessionBuilder, e.admin),
        );
        expect(delAdmin.single.kind, 'nuevo_prospecto');
        expect(delAdmin.single.title, 'Nuevo prospecto: Hugo Romo');
        expect(delAdmin.single.body, startsWith('Boda · '));
        expect(delAdmin.single.body, endsWith('· 200 invitados'));
        // Sin asignar: el coordinador (solo sus eventos) no la recibe.
        expect(
          await endpoints.notificaciones.listar(
            como(sessionBuilder, e.coordinador),
          ),
          isEmpty,
        );
      },
    );

    test('when read one or all then the unread count goes down', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'notif-leer');
      final admin = como(sessionBuilder, e.admin);
      for (final t in ['uno', 'dos', 'tres']) {
        await notificar(
          session,
          tenantId: e.tenant.id!,
          tipo: 'prueba',
          titulo: t,
          cuerpo: '',
        );
      }

      expect(await endpoints.notificaciones.noLeidas(admin), 3);
      final lista = await endpoints.notificaciones.listar(admin);
      expect(lista.first.title, 'tres', reason: 'la más reciente primero');
      await endpoints.notificaciones.marcarLeida(admin, lista.first.id!);
      expect(await endpoints.notificaciones.noLeidas(admin), 2);
      await endpoints.notificaciones.marcarTodas(admin);
      expect(await endpoints.notificaciones.noLeidas(admin), 0);

      // Otro usuario no puede marcar las ajenas.
      final otra = await endpoints.notificaciones.listar(
        como(sessionBuilder, e.coordinador),
      );
      expect(otra.every((n) => n.userId == e.coordinador.id), isTrue);
    });

    test(
      'when a payment is overdue then only who sees money is told, once',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'notif-pago');
        await EventPayment.db.insertRow(
          session,
          EventPayment(
            tenantId: e.tenant.id!,
            eventId: e.evento.id!,
            concept: 'Anticipo',
            amount: 500000,
            dueDate: DateTime.utc(2026, 1, 10),
          ),
        );

        await avisarPagosVencidos(session, DateTime.utc(2026, 2, 1));
        await avisarPagosVencidos(session, DateTime.utc(2026, 2, 2));

        final delAdmin = await endpoints.notificaciones.listar(
          como(sessionBuilder, e.admin),
        );
        expect(delAdmin, hasLength(1), reason: 'no se repite');
        expect(delAdmin.single.title, 'Pago vencido: Ana López');
        expect(delAdmin.single.body, contains(r'$5,000.00'));
        // El coordinador ve el evento (asignado) pero no dinero.
        expect(
          await endpoints.notificaciones.listar(
            como(sessionBuilder, e.coordinador),
          ),
          isEmpty,
        );
      },
    );

    test(
      'when another tenant reads notifications then it sees none of ours',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'notif-uno');
        final otro = await Escenario.sembrar(session, 'notif-otro');
        await notificar(
          session,
          tenantId: e.tenant.id!,
          tipo: 'prueba',
          titulo: 'privada',
          cuerpo: '',
        );

        expect(
          await endpoints.notificaciones.listar(
            como(sessionBuilder, otro.admin),
          ),
          isEmpty,
        );
      },
    );
  });
}
