import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';
import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher error(String code) =>
    throwsA(isA<AetherException>().having((e) => e.code, 'code', code));

void main() {
  withServerpod('Mapa de mesas', (sesiones, endpoints) {
    test(
      'el cliente ve y asigna invitados de su evento y respeta el cierre del módulo',
      () async {
        final s = sesiones.build();
        final e = await Escenario.sembrar(s, 'mesas-portal');
        final admin = como(sesiones, e.admin);
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);
        await endpoints.quote.aceptar(admin, borrador.quote.id!);
        final link = await endpoints.equipo.generarLinkPortal(
          admin,
          e.evento.id!,
        );
        final g = await Guest.db.insertRow(
          s,
          Guest(
            tenantId: e.tenant.id!,
            eventId: e.evento.id!,
            name: 'Familia',
            seatsAssigned: 3,
          ),
        );
        final figuraId = const Uuid().v4obj();
        await endpoints.portal.guardarElementoMapaPortal(
          sesiones,
          link.token,
          figuraId,
          'rectangular',
          '',
          40,
          40,
          180,
          90,
        );
        expect(await endpoints.portal.mesas(sesiones, link.token), isEmpty);
        final figura = (await endpoints.mesas.elementos(
          admin,
          e.evento.id!,
        )).single;
        expect(
          (figura.id, figura.shape, figura.label, figura.width),
          (figuraId, 'rectangular', '', 180),
        );
        await endpoints.mesas.eliminarElemento(admin, e.evento.id!, figuraId);
        final m = await endpoints.mesas.guardar(
          admin,
          e.evento.id!,
          const Uuid().v4obj(),
          '1',
          10,
          40,
          40,
        );
        expect(
          (await endpoints.portal.mesas(sesiones, link.token)).single.id,
          m.id,
        );
        await endpoints.portal.asignarMesa(sesiones, link.token, g.id!, m.id);
        expect((await Guest.db.findById(s, g.id!))!.tableLabel, '1');
        await endpoints.portal.guardarMesa(
          sesiones,
          link.token,
          m.id!,
          '1',
          10,
          70,
          80,
          shape: 'cuadrada',
          width: 200,
          height: 200,
        );
        final editada = (await endpoints.mesas.listar(
          admin,
          e.evento.id!,
        )).single;
        expect(
          (editada.shape, editada.width, editada.height, editada.x),
          ('cuadrada', 200, 200, 70),
        );
        final textoId = const Uuid().v4obj();
        await endpoints.portal.guardarElementoMapaPortal(
          sesiones,
          link.token,
          textoId,
          'texto',
          'Entrada',
          90,
          300,
          150,
          60,
        );
        expect(
          (await endpoints.mesas.elementos(admin, e.evento.id!)).single.label,
          'Entrada',
        );
        expect(
          (await endpoints.portal.elementosMapa(
            sesiones,
            link.token,
          )).single.id,
          textoId,
        );
        final otro = await Escenario.sembrar(s, 'mesas-portal-otro');
        final invitadoAjeno = await Guest.db.insertRow(
          s,
          Guest(
            tenantId: otro.tenant.id!,
            eventId: otro.evento.id!,
            name: 'Ajeno',
          ),
        );
        await expectLater(
          () => endpoints.portal.asignarMesa(
            sesiones,
            link.token,
            invitadoAjeno.id!,
            m.id,
          ),
          error('not_found'),
        );
        final ajena = await endpoints.mesas.guardar(
          como(sesiones, otro.admin),
          otro.evento.id!,
          const Uuid().v4obj(),
          '2',
          10,
          40,
          40,
        );
        await expectLater(
          () => endpoints.portal.asignarMesa(
            sesiones,
            link.token,
            g.id!,
            ajena.id,
          ),
          error('not_found'),
        );
        await EventModule.db.insertRow(
          s,
          EventModule(
            tenantId: e.tenant.id!,
            eventId: e.evento.id!,
            module: ModuloPortal.invitados,
            closesAt: DateTime.utc(2020),
          ),
        );
        expect(
          await endpoints.portal.mesas(sesiones, link.token),
          hasLength(1),
        );
        await expectLater(
          () => endpoints.portal.asignarMesa(sesiones, link.token, g.id!, null),
          error('module_closed'),
        );
        await expectLater(
          () => endpoints.portal.guardarMesa(
            sesiones,
            link.token,
            m.id!,
            '1',
            10,
            40,
            40,
          ),
          error('module_closed'),
        );
        await expectLater(
          () => endpoints.portal.eliminarElementoMapaPortal(
            sesiones,
            link.token,
            textoId,
          ),
          error('module_closed'),
        );
        final cambios = await endpoints.portal.historialMesas(
          sesiones,
          link.token,
        );
        expect(
          cambios.any((c) => c.description.contains('Sin mesa → Mesa 1')),
          isTrue,
        );
        expect(cambios.any((c) => c.author == 'Ana López'), isTrue);
        expect(cambios.any((c) => c.description.contains('mesa 2')), isFalse);
      },
    );

    test(
      'reconoce asignaciones previas, guarda posiciones y mueve invitados sin cambiar otros datos',
      () async {
        final s = sesiones.build();
        final e = await Escenario.sembrar(s, 'mapa-mesas');
        final admin = como(sesiones, e.admin);
        final g = await Guest.db.insertRow(
          s,
          Guest(
            tenantId: e.tenant.id!,
            eventId: e.evento.id!,
            name: 'Familia López',
            seatsAssigned: 4,
            tableLabel: '1',
            personalMessage: 'Bienvenidos',
          ),
        );
        final inicial = await endpoints.mesas.listar(admin, e.evento.id!);
        expect(inicial.single.label, '1');
        expect(await endpoints.mesas.listar(admin, e.evento.id!), hasLength(1));
        final nueva = await endpoints.mesas.guardar(
          admin,
          e.evento.id!,
          const Uuid().v4obj(),
          '2',
          8,
          250,
          200,
        );
        await endpoints.mesas.asignar(admin, e.evento.id!, g.id!, nueva.id);
        final actualizado = (await Guest.db.findById(s, g.id!))!;
        expect(actualizado.tableLabel, '2');
        expect(actualizado.seatsAssigned, 4);
        expect(actualizado.personalMessage, 'Bienvenidos');
        await expectLater(
          () => endpoints.mesas.eliminar(admin, e.evento.id!, nueva.id!),
          error('invalid_request'),
        );
        await endpoints.mesas.guardar(
          admin,
          e.evento.id!,
          nueva.id!,
          '2',
          10,
          400,
          350,
        );
        expect(
          (await endpoints.mesas.listar(
            admin,
            e.evento.id!,
          )).where((m) => m.id == nueva.id).single.x,
          400,
        );
        await endpoints.mesas.asignar(admin, e.evento.id!, g.id!, null);
        expect((await Guest.db.findById(s, g.id!))!.tableLabel, isNull);
        await endpoints.mesas.eliminar(admin, e.evento.id!, nueva.id!);
        final historial = await endpoints.mesas.historial(admin, e.evento.id!);
        expect(historial.first.description, 'Se eliminó la mesa 2.');
        expect(
          historial.any((c) => c.description.contains('Familia López')),
          isTrue,
        );
        expect(
          historial.any((c) => c.description.contains('Capacidad 8 → 10')),
          isTrue,
        );
        expect(historial.every((c) => c.author == e.admin.name), isTrue);
        final otro = await Escenario.sembrar(s, 'mapa-otro');
        final ajeno = como(sesiones, otro.admin);
        await expectLater(
          () => endpoints.mesas.listar(ajeno, e.evento.id!),
          error('not_found'),
        );
        await expectLater(
          () => endpoints.mesas.asignar(
            admin,
            e.evento.id!,
            g.id!,
            const Uuid().v4obj(),
          ),
          error('not_found'),
        );
        await expectLater(
          () => endpoints.mesas.guardar(
            admin,
            e.evento.id!,
            const Uuid().v4obj(),
            '1',
            10,
            0,
            0,
          ),
          error('invalid_request'),
        );
      },
    );
  });
}
