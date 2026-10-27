import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/inventory/inventario.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

void main() {
  test(
    'disponibilidadEn resta mantenimiento y reservas que cubren la fecha',
    () {
      final id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
      final item = InventoryItem(
        id: id,
        tenantId: id,
        name: 'Silla',
        total: 100,
        inMaintenance: 10,
      );
      InventoryReservation r(int cantidad, DateTime salida, DateTime regreso) =>
          InventoryReservation(
            tenantId: id,
            itemId: id,
            eventId: id,
            quantity: cantidad,
            outDate: salida,
            returnDate: regreso,
          );

      final d = disponibilidadEn(item, [
        r(30, DateTime.utc(2027, 5, 9), DateTime.utc(2027, 5, 11)),
        r(80, DateTime.utc(2027, 6, 1), DateTime.utc(2027, 6, 3)),
      ], DateTime.utc(2027, 5, 10));

      expect(d.reserved, 30);
      expect(d.available, 60);
      expect(
        disponibilidadEn(item, [
          r(100, DateTime.utc(2027, 5, 10), DateTime.utc(2027, 5, 10)),
        ], DateTime.utc(2027, 5, 10)).available,
        -10,
      );
    },
  );

  withServerpod('Given the inventory', (sessionBuilder, endpoints) {
    test(
      'when the admin saves items then they list with availability',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'inv');
        final admin = como(sessionBuilder, e.admin);

        final silla = await endpoints.inventario.guardar(
          admin,
          null,
          ' Silla Tiffany ',
          'Sillas',
          200,
          5000,
          0,
          true,
        );
        await endpoints.inventario.guardar(
          admin,
          silla.id,
          'Silla Tiffany',
          'Sillas',
          200,
          5000,
          20,
          true,
        );

        final lista = await endpoints.inventario.listar(
          admin,
          DateTime.utc(2027, 5, 10),
        );
        expect(lista.single.item.name, 'Silla Tiffany');
        expect(lista.single.available, 180);
      },
    );

    test(
      'when data is not valid or the role is not admin then it is blocked',
      () async {
        final e = await Escenario.sembrar(sessionBuilder.build(), 'inv-mal');
        final admin = como(sessionBuilder, e.admin);

        await expectLater(
          () => endpoints.inventario.guardar(
            admin,
            null,
            'Mesa',
            null,
            10,
            0,
            11,
            true,
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.inventario.listar(
            como(sessionBuilder, e.coordinador),
            DateTime.utc(2027),
          ),
          _lanza('forbidden'),
        );
      },
    );

    test(
      'when the event is confirmed then it reserves the quoted pieces',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'inv-reserva');
        final admin = como(sessionBuilder, e.admin);
        final silla = await endpoints.inventario.guardar(
          admin,
          null,
          'Silla',
          null,
          80,
          0,
          0,
          true,
        );
        await QuoteOption.db.updateRow(
          session,
          e.opcion.copyWith(inventoryItemId: silla.id),
        );
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);

        await endpoints.eventos.cambiarEtapa(
          admin,
          e.evento.id!,
          EstadoEvento.confirmado,
          null,
        );

        final fechaEvento = e.evento.date;
        final lista = await endpoints.inventario.listar(admin, fechaEvento);
        expect(lista.single.reserved, 100);
        expect(lista.single.available, -20);
      },
    );

    test(
      'when another tenant lists then it sees nothing of the others',
      () async {
        final session = sessionBuilder.build();
        final a = await Escenario.sembrar(session, 'inv-a');
        final b = await Escenario.sembrar(session, 'inv-b');
        await endpoints.inventario.guardar(
          como(sessionBuilder, a.admin),
          null,
          'Mesa',
          null,
          10,
          0,
          0,
          true,
        );

        expect(
          await endpoints.inventario.listar(
            como(sessionBuilder, b.admin),
            DateTime.utc(2027),
          ),
          isEmpty,
        );
      },
    );

    test(
      'when an event has reservations then the load list names them and renting out adds a cost',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'inv-carga');
        final admin = como(sessionBuilder, e.admin);
        final silla = await endpoints.inventario.guardar(
          admin,
          null,
          'Silla',
          null,
          80,
          0,
          0,
          true,
        );
        await QuoteOption.db.updateRow(
          session,
          e.opcion.copyWith(inventoryItemId: silla.id),
        );
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        await endpoints.quote.enviar(admin, borrador.quote.id!);
        await endpoints.eventos.cambiarEtapa(
          admin,
          e.evento.id!,
          EstadoEvento.confirmado,
          null,
        );

        final carga = await endpoints.inventario.listaDeCarga(
          admin,
          e.evento.id!,
        );
        expect(carga.single.itemName, 'Silla');
        expect(carga.single.quantity, 100);
        expect(carga.single.returnDate.isAfter(carga.single.outDate), isTrue);

        final costo = await endpoints.inventario.rentarFuera(
          admin,
          e.evento.id!,
          silla.id!,
          20,
          300000,
          ' Renta Total ',
        );
        expect(costo.concept, 'Renta externa: Silla × 20');
        expect(costo.vendorName, 'Renta Total');
        final costos = await endpoints.rentabilidad.costos(admin, e.evento.id!);
        expect(costos.costs.single.amount, 300000);

        await expectLater(
          () => endpoints.inventario.rentarFuera(
            admin,
            e.evento.id!,
            silla.id!,
            0,
            100,
            null,
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.inventario.listaDeCarga(
            como(sessionBuilder, e.coordinador),
            e.evento.id!,
          ),
          _lanza('forbidden'),
        );
      },
    );
  });
}
