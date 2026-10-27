import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/tasks/tareas_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test('ordenarPendientes pone primero lo que falta, por fecha límite', () {
    final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
    EventTask t(String titulo, {DateTime? vence, bool done = false}) =>
        EventTask(
          tenantId: id,
          eventId: id,
          title: titulo,
          dueDate: vence,
          done: done,
        );

    final r = ordenarPendientes([
      t('hecho', done: true, vence: DateTime.utc(2026, 11)),
      t('sin fecha'),
      t('tarde', vence: DateTime.utc(2026, 12)),
      t('pronto', vence: DateTime.utc(2026, 11)),
    ]);

    expect(r.map((x) => x.title), ['pronto', 'tarde', 'sin fecha', 'hecho']);
  });

  withServerpod('Given event tasks', (sessionBuilder, endpoints) {
    test(
      'when the planner adds and completes a task then the client sees it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tareas');
        final admin = como(sessionBuilder, e.admin);

        final tarea = await endpoints.tareas.crear(
          admin,
          e.evento.id!,
          ' Elegir el menú ',
          DateTime.utc(2026, 11, 5, 18),
        );
        expect(tarea.title, 'Elegir el menú');
        expect(tarea.dueDate, DateTime.utc(2026, 11, 5));

        final hecha = await endpoints.tareas.marcar(admin, tarea.id!, true);
        expect(hecha.done, isTrue);
        expect(hecha.doneAt, isNotNull);

        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.tasks.single.title, 'Elegir el menú');
        expect(portal.tasks.single.done, isTrue);

        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entity.equals('event_task'),
        );
        expect(auditoria.map((a) => a.action).toSet(), {'create', 'complete'});
      },
    );

    test('when the title is empty then it is rejected', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'tareas-vacia');

      await expectLater(
        () => endpoints.tareas.crear(
          como(sessionBuilder, e.admin),
          e.evento.id!,
          ' ',
          null,
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when a coordinator touches an unassigned event then it is forbidden',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'tareas-ajeno',
        );

        await expectLater(
          () => endpoints.tareas.crear(
            como(sessionBuilder, e.otroCoordinador),
            e.evento.id!,
            'Algo',
            null,
          ),
          _lanza('forbidden'),
        );
      },
    );

    test('when a task is deleted then it disappears', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'tareas-borrar',
      );
      final admin = como(sessionBuilder, e.admin);
      final tarea = await endpoints.tareas.crear(
        admin,
        e.evento.id!,
        'Algo',
        null,
      );

      await endpoints.tareas.eliminar(admin, tarea.id!);

      expect(await endpoints.tareas.listar(admin, e.evento.id!), isEmpty);
    });

    test('when another tenant touches a task then it is not found', () async {
      final session = sessionBuilder.build();
      final a = await Escenario.sembrar(session, 'tareas-a');
      final b = await Escenario.sembrar(session, 'tareas-b');
      final tarea = await endpoints.tareas.crear(
        como(sessionBuilder, a.admin),
        a.evento.id!,
        'Algo',
        null,
      );

      await expectLater(
        () => endpoints.tareas.marcar(
          como(sessionBuilder, b.admin),
          tarea.id!,
          true,
        ),
        _lanza('not_found'),
      );
      await expectLater(
        () => endpoints.tareas.eliminar(
          como(sessionBuilder, b.admin),
          tarea.id!,
        ),
        _lanza('not_found'),
      );
    });
  });
}
