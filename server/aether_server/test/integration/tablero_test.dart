import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Future<Event> _evento(
  Session session,
  Escenario e,
  EstadoEvento estado,
  DateTime fecha, {
  UuidValue? coordinador,
}) => Event.db.insertRow(
  session,
  Event(
    tenantId: e.tenant.id!,
    clientId: e.evento.clientId,
    type: 'xv_anos',
    date: fecha,
    status: estado,
    coordinatorUserId: coordinador,
  ),
);

void main() {
  withServerpod('Given the dashboard', (sessionBuilder, endpoints) {
    test(
      'when an admin opens it then indicators count real events and accepted quotes this month',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tablero');
        final futuro = DateTime.now().toUtc().add(const Duration(days: 60));
        final pasado = DateTime.now().toUtc().subtract(
          const Duration(days: 30),
        );
        await _evento(session, e, EstadoEvento.confirmado, futuro);
        await _evento(session, e, EstadoEvento.enPlaneacion, futuro);
        await _evento(session, e, EstadoEvento.realizado, pasado);
        await _evento(session, e, EstadoEvento.perdido, futuro);

        final admin = como(sessionBuilder, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);
        final aceptada = await endpoints.quote.aceptar(
          admin,
          borrador.quote.id!,
        );

        final resumen = await endpoints.tablero.resumen(admin);

        expect(resumen.activeEvents, 2);
        expect(
          resumen.prospects,
          0,
        ); // el del escenario pasó a cotizado al enviar
        expect(resumen.completedEvents, 1);
        expect(resumen.monthRevenue, aceptada.quote.total);
        expect(
          resumen.upcoming.map((p) => p.status),
          isNot(contains(EstadoEvento.perdido)),
        );
        expect(
          resumen.upcoming.map((p) => p.status),
          isNot(contains(EstadoEvento.realizado)),
        );
        final delEscenario = resumen.upcoming.firstWhere(
          (p) => p.id == e.evento.id,
        );
        expect(delEscenario.guests, 100);
        expect(delEscenario.clientName, 'Ana López');
      },
    );

    test(
      'when a coordinator opens it then only assigned events count and there is no revenue',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tablero-coord');
        final futuro = DateTime.now().toUtc().add(const Duration(days: 60));
        await _evento(
          session,
          e,
          EstadoEvento.confirmado,
          futuro,
          coordinador: e.coordinador.id,
        );
        await _evento(
          session,
          e,
          EstadoEvento.confirmado,
          futuro,
          coordinador: e.otroCoordinador.id,
        );

        final resumen = await endpoints.tablero.resumen(
          como(sessionBuilder, e.coordinador),
        );

        expect(resumen.activeEvents, 1);
        expect(resumen.prospects, 1);
        expect(resumen.monthRevenue, isNull);
        expect(resumen.upcoming, hasLength(2));
      },
    );
  });
}
