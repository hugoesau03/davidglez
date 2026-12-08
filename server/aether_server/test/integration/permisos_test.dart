import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

PermisosUsuario _permisos({
  List<String> secciones = const ['eventos', 'agenda', 'clientes', 'checkin'],
  List<String>? tipos,
  bool todos = false,
  bool dinero = false,
  bool editar = false,
  bool cotizar = true,
  bool pagos = false,
  bool citas = true,
}) => PermisosUsuario(
  secciones: secciones,
  tiposEvento: tipos,
  todosLosEventos: todos,
  verDinero: dinero,
  editarEventos: editar,
  enviarCotizaciones: cotizar,
  registrarPagos: pagos,
  agendarCitas: citas,
);

void main() {
  withServerpod('Given per-user permissions', (sessionBuilder, endpoints) {
    test(
      'when a user may see all events then unassigned ones appear, filtered by type',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perm-todos');
        final admin = como(sessionBuilder, e.admin);
        // Otro evento sin asignar, de otro tipo.
        await endpoints.eventos.crear(
          admin,
          NuevoEvento(
            clientName: 'Luis',
            type: 'bautizo',
            date: DateTime(2027, 5, 8),
            status: EstadoEvento.prospecto,
          ),
        );
        final otro = como(sessionBuilder, e.otroCoordinador);

        // Por omisión: solo sus asignados (ninguno).
        expect(await endpoints.eventos.listar(otro), isEmpty);

        await endpoints.equipo.cambiarPermisos(
          admin,
          e.otroCoordinador.id!,
          _permisos(todos: true),
        );
        expect(await endpoints.eventos.listar(otro), hasLength(2));

        await endpoints.equipo.cambiarPermisos(
          admin,
          e.otroCoordinador.id!,
          _permisos(todos: true, tipos: ['boda']),
        );
        final bodas = await endpoints.eventos.listar(otro);
        expect(bodas.map((x) => x.type), ['boda']);
        expect(bodas.single.quotedTotal, isNull, reason: 'no ve dinero');
      },
    );

    test('when a type is not allowed then its event is forbidden', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'perm-tipo');
      await endpoints.equipo.cambiarPermisos(
        como(sessionBuilder, e.admin),
        e.coordinador.id!,
        _permisos(tipos: ['xv_anos']),
      );

      await expectLater(
        endpoints.eventos.detalle(
          como(sessionBuilder, e.coordinador),
          e.evento.id!,
        ),
        errorDeNegocio('forbidden'),
      );
    });

    test(
      'when money and payments are granted then the user can record payments',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perm-pagos');
        final coord = como(sessionBuilder, e.coordinador);
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          endpoints.pagos.resumen(coord, e.evento.id!),
          errorDeNegocio('forbidden'),
        );

        await endpoints.equipo.cambiarPermisos(
          admin,
          e.coordinador.id!,
          _permisos(dinero: true),
        );
        await endpoints.pagos.resumen(coord, e.evento.id!);
        await expectLater(
          endpoints.pagos.agregar(
            coord,
            e.evento.id!,
            'Anticipo',
            500000,
            DateTime.utc(2027, 1, 10),
          ),
          errorDeNegocio('forbidden'),
        );

        await endpoints.equipo.cambiarPermisos(
          admin,
          e.coordinador.id!,
          _permisos(dinero: true, pagos: true),
        );
        final plan = await endpoints.pagos.agregar(
          coord,
          e.evento.id!,
          'Anticipo',
          500000,
          DateTime.utc(2027, 1, 10),
        );
        expect(plan.payments, hasLength(1));
      },
    );

    test(
      'when editing events is granted then the user can create them',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perm-editar');
        final coord = como(sessionBuilder, e.coordinador);
        final nuevo = NuevoEvento(
          clientName: 'Sofía',
          type: 'boda',
          date: DateTime(2027, 6, 1),
          status: EstadoEvento.prospecto,
        );

        await expectLater(
          endpoints.eventos.crear(coord, nuevo),
          errorDeNegocio('forbidden'),
        );
        await endpoints.equipo.cambiarPermisos(
          como(sessionBuilder, e.admin),
          e.coordinador.id!,
          _permisos(editar: true),
        );
        expect(
          (await endpoints.eventos.crear(coord, nuevo)).clientName,
          'Sofía',
        );
      },
    );

    test(
      'when a section is removed then its endpoints are forbidden',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perm-secciones');
        final coord = como(sessionBuilder, e.coordinador);
        await endpoints.equipo.cambiarPermisos(
          como(sessionBuilder, e.admin),
          e.coordinador.id!,
          _permisos(secciones: ['eventos']),
        );

        await expectLater(
          endpoints.clientes.listar(coord, null),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          endpoints.citas.listar(
            coord,
            DateTime.utc(2027, 1, 1),
            DateTime.utc(2027, 2, 1),
          ),
          errorDeNegocio('forbidden'),
        );
        await expectLater(
          endpoints.checkin.lista(coord, e.evento.id!),
          errorDeNegocio('forbidden'),
        );
      },
    );

    test(
      'when permissions are invalid or not set by an admin then they are rejected',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'perm-validar');
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          endpoints.equipo.cambiarPermisos(
            admin,
            e.coordinador.id!,
            _permisos(pagos: true),
          ),
          errorDeNegocio('invalid_request'),
        );
        await expectLater(
          endpoints.equipo.cambiarPermisos(
            admin,
            e.coordinador.id!,
            _permisos(secciones: ['configuracion']),
          ),
          errorDeNegocio('invalid_request'),
        );
        await expectLater(
          endpoints.equipo.cambiarPermisos(admin, e.admin.id!, _permisos()),
          errorDeNegocio('invalid_request'),
        );
        await expectLater(
          endpoints.equipo.cambiarPermisos(
            como(sessionBuilder, e.coordinador),
            e.otroCoordinador.id!,
            _permisos(todos: true),
          ),
          errorDeNegocio('forbidden'),
        );

        await endpoints.equipo.cambiarPermisos(
          admin,
          e.coordinador.id!,
          _permisos(secciones: ['agenda', 'eventos', 'agenda']),
        );
        final guardado = await AppUser.db.findById(session, e.coordinador.id!);
        expect(guardado!.permissions!.secciones, ['eventos', 'agenda']);
        final log = await AuditLog.db.find(
          session,
          where: (t) => t.action.equals('change_permissions'),
        );
        expect(log, hasLength(1));
      },
    );
  });
}
