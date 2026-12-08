import 'package:aether_server/src/events/tipos_evento.dart';
import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

RegistroProspecto _registro(String tipo) => RegistroProspecto(
  name: 'Hugo Romo',
  phone: '449 437 7422',
  type: tipo,
  date: DateTime.now().toUtc().add(const Duration(days: 200)),
  guests: 100,
);

void main() {
  test('claveDeNombre quita acentos y espacios', () {
    expect(claveDeNombre(' Baby Shower '), 'baby_shower');
    expect(claveDeNombre('Graduación'), 'graduacion');
    expect(claveDeNombre('XV años!'), 'xv_anos');
  });

  withServerpod('Given configurable event types', (sessionBuilder, endpoints) {
    test(
      'el admin guarda un color válido dentro de su propio catálogo',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'tipo-color');
        final admin = como(sessionBuilder, e.admin);
        final tipo = (await endpoints.tiposEvento.listar(admin)).first;
        final cambio = await endpoints.tiposEvento.cambiarColor(
          admin,
          tipo.id!,
          '#123abc',
        );
        expect(cambio.color, '#123ABC');
        expect(
          (await endpoints.tiposEvento.listar(admin)).first.color,
          '#123ABC',
        );
        await expectLater(
          () => endpoints.tiposEvento.cambiarColor(admin, tipo.id!, 'rojo'),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.tiposEvento.cambiarColor(
            como(sessionBuilder, e.coordinador),
            tipo.id!,
            '#123ABC',
          ),
          _lanza('forbidden'),
        );
      },
    );

    test(
      'when a planner lists types for the first time then the six base types are created in order',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tipos-base');
        final tipos = await endpoints.tiposEvento.listar(
          como(sessionBuilder, e.coordinador),
        );
        expect(tipos.map((t) => t.key), [
          'boda',
          'xv_anos',
          'bautizo',
          'primera_comunion',
          'empresarial',
          'renta',
        ]);
        expect(tipos.every((t) => t.active), isTrue);
      },
    );

    test(
      'when the admin adds, renames and reorders then the event uses the new name',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tipos-crear');
        final admin = como(sessionBuilder, e.admin);

        final nuevo = await endpoints.tiposEvento.crear(admin, 'Baby shower');
        expect(nuevo.key, 'baby_shower');
        await expectLater(
          endpoints.tiposEvento.crear(admin, 'baby  SHOWER'),
          _lanza('invalid_request'),
        );

        final boda = (await endpoints.tiposEvento.listar(
          admin,
        )).firstWhere((t) => t.key == 'boda');
        await endpoints.tiposEvento.renombrar(admin, boda.id!, 'Bodas');

        final ids = [
          for (final t in await endpoints.tiposEvento.listar(admin)) t.id!,
        ];
        final orden = await endpoints.tiposEvento.ordenar(admin, [
          ...ids.reversed,
        ]);
        expect(orden.first.key, 'baby_shower');

        // Un evento nuevo con el tipo agregado.
        await endpoints.eventos.crear(
          admin,
          NuevoEvento(
            clientName: 'Sofía',
            type: 'baby_shower',
            date: DateTime(2027, 3, 1),
            status: EstadoEvento.prospecto,
          ),
        );
        expect(
          await nombreDeTipo(session, e.tenant.id!, 'boda'),
          'Bodas',
        );
        final historial = await AuditLog.db.find(
          session,
          where: (a) =>
              a.tenantId.equals(e.tenant.id!) & a.entity.equals('event_type'),
        );
        expect(
          historial.map((a) => a.action).toSet(),
          {'create', 'rename', 'reorder'},
        );
      },
    );

    test(
      'when a type is deactivated then new events and registrations reject it but old events keep it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'tipos-inactivo');
        final admin = como(sessionBuilder, e.admin);
        final boda = (await endpoints.tiposEvento.listar(
          admin,
        )).firstWhere((t) => t.key == 'boda');

        await endpoints.tiposEvento.cambiarActivo(admin, boda.id!, false);

        await expectLater(
          endpoints.eventos.crear(
            admin,
            NuevoEvento(
              clientName: 'Luis',
              type: 'boda',
              date: DateTime(2027, 5, 8),
              status: EstadoEvento.prospecto,
            ),
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          endpoints.registro.registrar(
            sessionBuilder,
            e.tenant.subdomain,
            _registro('boda'),
          ),
          _lanza('invalid_request'),
        );
        // El evento que ya era boda la conserva.
        final detalle = await endpoints.eventos.detalle(admin, e.evento.id!);
        expect(detalle.type, 'boda');
        // El registro ya no la ofrece.
        final info = await endpoints.registro.marca(
          sessionBuilder,
          e.tenant.subdomain,
        );
        expect(info.eventTypes!.map((t) => t.key), isNot(contains('boda')));
      },
    );

    test('when a type is unknown then the event is rejected', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'tipos-desconocido');
      await expectLater(
        endpoints.eventos.crear(
          como(sessionBuilder, e.admin),
          NuevoEvento(
            clientName: 'Luis',
            type: 'cumpleanos',
            date: DateTime(2027, 5, 8),
            status: EstadoEvento.prospecto,
          ),
        ),
        _lanza('invalid_request'),
      );
    });

    test('when a user is not admin then they cannot change types', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'tipos-coordinador');
      await expectLater(
        endpoints.tiposEvento.crear(
          como(sessionBuilder, e.coordinador),
          'Graduación',
        ),
        _lanza('forbidden'),
      );
    });

    test(
      'when two planners edit types then each one sees only their own',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'tipos-a');
        final b = await Escenario.sembrar(session, 'tipos-b');
        await endpoints.tiposEvento.crear(
          como(sessionBuilder, a.admin),
          'Graduación',
        );
        final deB = await endpoints.tiposEvento.listar(
          como(sessionBuilder, b.admin),
        );
        expect(deB.map((t) => t.key), isNot(contains('graduacion')));

        final deA = await endpoints.tiposEvento.listar(
          como(sessionBuilder, a.admin),
        );
        final graduacion = deA.firstWhere((t) => t.key == 'graduacion');
        await expectLater(
          endpoints.tiposEvento.renombrar(
            como(sessionBuilder, b.admin),
            graduacion.id!,
            'Otra',
          ),
          _lanza('not_found'),
        );
      },
    );

    test('when it would leave none active then it is refused', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'tipos-ultimo');
      final admin = como(sessionBuilder, e.admin);
      final tipos = await endpoints.tiposEvento.listar(admin);
      for (final t in tipos.skip(1)) {
        await endpoints.tiposEvento.cambiarActivo(admin, t.id!, false);
      }
      await expectLater(
        endpoints.tiposEvento.cambiarActivo(admin, tipos.first.id!, false),
        _lanza('invalid_request'),
      );
    });
  });
}
