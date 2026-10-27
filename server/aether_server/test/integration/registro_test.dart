import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/registro/registro_endpoint.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

RegistroProspecto _datos({
  String telefono = '55 1234 5678',
  DateTime? fecha,
  String? correo,
  int? invitados = 120,
}) => RegistroProspecto(
  name: ' Ana López ',
  phone: telefono,
  email: correo,
  type: 'boda',
  date: fecha ?? DateTime.now().toUtc().add(const Duration(days: 90)),
  guests: invitados,
  place: 'Jardín Las Rosas',
  comments: 'Prefiero sábado',
);

void main() {
  withServerpod('Given the public registration link', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when a prospect registers then client and event are created in that tenant and the portal opens with the link',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'registro');

        final link = await endpoints.registro.registrar(
          sessionBuilder,
          e.tenant.subdomain,
          _datos(),
        );

        final evento = await Event.db.findById(session, link.eventId);
        expect(evento!.tenantId, e.tenant.id);
        expect(evento.status, EstadoEvento.prospecto);
        expect(evento.guests, 120);
        expect(evento.notes, 'Prefiero sábado');
        final cliente = await EventClient.db.findById(
          session,
          evento.clientId,
        );
        expect(cliente!.name, 'Ana López');
        expect(cliente.phone, '+525512345678');
        expect(cliente.origin, 'link_registro');

        final detalle = await endpoints.eventos.detalle(
          como(sessionBuilder, e.admin),
          link.eventId,
        );
        expect(detalle.guests, 120);
        expect(detalle.notes, 'Prefiero sábado');

        final portal = await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        );
        expect(portal.eventId, link.eventId);
        final auditoria = await AuditLog.db.find(
          session,
          where: (t) => t.entityId.equals(link.eventId),
        );
        expect(auditoria.single.actor, 'client');
      },
    );

    test(
      'when the brand is requested then it returns the tenant name',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'registro-marca',
        );

        final info = await endpoints.registro.marca(
          sessionBuilder,
          e.tenant.subdomain,
        );

        expect(info.tenantName, e.tenant.name);
      },
    );

    test('when the subdomain does not exist then it is not found', () async {
      await expectLater(
        () => endpoints.registro.marca(sessionBuilder, 'no-existe'),
        _lanza('not_found'),
      );
    });

    test('when the phone is not valid then it is rejected', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'registro-tel',
      );

      await expectLater(
        () => endpoints.registro.registrar(
          sessionBuilder,
          e.tenant.subdomain,
          _datos(telefono: '123'),
        ),
        _lanza('invalid_request'),
      );
    });

    test('when the date already passed then it is rejected', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'registro-pasado',
      );

      await expectLater(
        () => endpoints.registro.registrar(
          sessionBuilder,
          e.tenant.subdomain,
          _datos(fecha: DateTime.utc(2020, 1, 1)),
        ),
        _lanza('invalid_request'),
      );
    });

    test(
      'when the same phone registers too many times in a day then it is limited',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'registro-limite',
        );
        for (var i = 0; i < maxRegistrosPorTelefonoAlDia; i++) {
          await endpoints.registro.registrar(
            sessionBuilder,
            e.tenant.subdomain,
            _datos(),
          );
        }

        await expectLater(
          () => endpoints.registro.registrar(
            sessionBuilder,
            e.tenant.subdomain,
            _datos(),
          ),
          _lanza('rate_limited'),
        );
      },
    );

    test(
      'when the date has a confirmed event then it is reported as taken',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'registro-ocupada');
        await Event.db.updateRow(
          session,
          e.evento.copyWith(status: EstadoEvento.confirmado),
        );

        expect(
          await endpoints.registro.fechaOcupada(
            sessionBuilder,
            e.tenant.subdomain,
            e.evento.date,
          ),
          isTrue,
        );
        expect(
          await endpoints.registro.fechaOcupada(
            sessionBuilder,
            e.tenant.subdomain,
            e.evento.date.add(const Duration(days: 1)),
          ),
          isFalse,
        );
      },
    );

    test(
      'when a form covers the event type then the new event gets it',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'registro-form');
        final form = await QuoteForm.db.insertRow(
          session,
          QuoteForm(
            tenantId: e.tenant.id!,
            name: 'Bodas',
            eventTypes: ['boda'],
          ),
        );

        final link = await endpoints.registro.registrar(
          sessionBuilder,
          e.tenant.subdomain,
          _datos(),
        );
        final manual = await endpoints.eventos.crear(
          como(sessionBuilder, e.admin),
          NuevoEvento(
            clientName: 'Luis',
            type: 'boda',
            date: DateTime.utc(2027, 5, 8),
            status: EstadoEvento.prospecto,
          ),
        );
        final otroTipo = await endpoints.eventos.crear(
          como(sessionBuilder, e.admin),
          NuevoEvento(
            clientName: 'Marta',
            type: 'bautizo',
            date: DateTime.utc(2027, 5, 9),
            status: EstadoEvento.prospecto,
          ),
        );

        expect(
          (await Event.db.findById(session, link.eventId))!.quoteFormId,
          form.id,
        );
        expect(
          (await Event.db.findById(session, manual.id))!.quoteFormId,
          form.id,
        );
        expect(
          (await Event.db.findById(session, otroTipo.id))!.quoteFormId,
          isNull,
        );
      },
    );

    test(
      'when a visitor lists categories then only active options with from-price show',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cat-publicas');
        await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: e.tenant.id!,
            fieldId: e.campo.id!,
            name: 'Oculta',
            price: 100,
            unit: UnidadCobro.invitado,
            active: false,
          ),
        );

        final lista = await endpoints.registro.categorias(
          sessionBuilder,
          'cat-publicas',
        );

        expect(lista, hasLength(1));
        expect(lista.single.optionCount, 1);
        expect(lista.single.fromPrice, Escenario.precioMenu);
        expect(lista.single.examples, isNot(contains('Oculta')));
        await expectLater(
          () => endpoints.registro.categorias(sessionBuilder, 'no-existe'),
          throwsA(isA<AetherException>()),
        );
      },
    );
  });
}
