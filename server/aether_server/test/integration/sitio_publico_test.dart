import 'dart:convert';

import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/tenants/ajustes_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

AjustesTenant _ajustes({
  String? portada,
  List<FotoGaleria>? galeria,
  List<ResenaSitio>? resenas,
  int porDia = 1,
}) => AjustesTenant(
  ivaIncluido: false,
  quoteValidityDays: 15,
  paymentMethods: ['efectivo'],
  paymentPlanTemplate: [100],
  baseChecklist: [],
  siteFaq: [],
  siteHeroImageUrl: portada,
  siteGallery: galeria,
  siteReviews: resenas,
  siteMaxEventsPerDay: porDia,
);

Future<void> _evento(
  Session session,
  UuidValue tenantId,
  DateTime fecha,
  EstadoEvento estado,
) async {
  final c = await EventClient.db.insertRow(
    session,
    EventClient(tenantId: tenantId, name: 'Cliente Secreto'),
  );
  await Event.db.insertRow(
    session,
    Event(
      tenantId: tenantId,
      clientId: c.id!,
      type: 'boda',
      date: fecha,
      place: 'Lugar Secreto',
      status: estado,
    ),
  );
}

Future<void> _categoria(Session session, UuidValue tenantId) async {
  final f = await QuoteForm.db.insertRow(
    session,
    QuoteForm(tenantId: tenantId, name: 'F', eventTypes: ['boda', 'xv_anos']),
  );
  final c = await QuoteCategory.db.insertRow(
    session,
    QuoteCategory(tenantId: tenantId, formId: f.id!, name: 'Banquete'),
  );
  final campo = await QuoteField.db.insertRow(
    session,
    QuoteField(
      tenantId: tenantId,
      categoryId: c.id!,
      label: 'Menú',
      type: TipoCampo.unica,
    ),
  );
  await QuoteOption.db.insertRow(
    session,
    QuoteOption(
      tenantId: tenantId,
      fieldId: campo.id!,
      name: 'Pollo',
      price: 35000,
      cost: 12345,
      unit: UnidadCobro.invitado,
    ),
  );
}

void main() {
  test('los links de portada y galería solo aceptan http o https', () {
    expect(validarAjustes(_ajustes(portada: 'https://a.mx/f.jpg')), isNull);
    expect(validarAjustes(_ajustes(portada: 'javascript:alert(1)')), isNotNull);
    expect(
      validarAjustes(_ajustes(galeria: [FotoGaleria(url: 'data:image/png,x')])),
      isNotNull,
    );
    expect(
      validarAjustes(
        _ajustes(
          resenas: [ResenaSitio(author: ' ', text: 'x')],
        ),
      ),
      isNotNull,
    );
    expect(validarAjustes(_ajustes(porDia: 0)), isNotNull);
    for (final malo in ['javascript:alert(1)', 'a.mx/f.jpg']) {
      final a = _ajustes();
      expect(
        validarAjustes(a.copyWith(siteAboutImageUrl: malo)),
        isNotNull,
        reason: malo,
      );
      expect(
        validarAjustes(a.copyWith(siteBannerImageUrl: malo)),
        isNotNull,
        reason: malo,
      );
    }
  });

  withServerpod('Given the public website', (sessionBuilder, endpoints) {
    final dia = DateTime.utc(2030, 3, 9);

    test(
      'when the calendar is read then it returns only blocking dates of that tenant',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cal-uno');
        final otro = await Escenario.sembrar(session, 'cal-dos');
        await _evento(session, e.tenant.id!, dia, EstadoEvento.confirmado);
        await _evento(
          session,
          e.tenant.id!,
          DateTime.utc(2030, 3, 10),
          EstadoEvento.prospecto,
        );
        await _evento(
          session,
          otro.tenant.id!,
          DateTime.utc(2030, 3, 11),
          EstadoEvento.confirmado,
        );

        final fechas = await endpoints.registro.fechasOcupadas(
          sessionBuilder,
          'cal-uno',
          DateTime.utc(2030, 3, 1),
          DateTime.utc(2030, 3, 31),
        );

        expect(fechas, [dia]);
        final json = jsonEncode(
          fechas.map((f) => f.toIso8601String()).toList(),
        );
        expect(json, isNot(contains('Secreto')));
      },
    );

    test(
      'when the day limit is higher then a date stays free until reached',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cal-limite');
        await endpoints.ajustes.guardar(
          como(sessionBuilder, e.admin),
          _ajustes(porDia: 2),
        );
        await _evento(session, e.tenant.id!, dia, EstadoEvento.confirmado);

        Future<List<DateTime>> ocupadas() => endpoints.registro.fechasOcupadas(
          sessionBuilder,
          'cal-limite',
          DateTime.utc(2030, 3, 1),
          DateTime.utc(2030, 3, 31),
        );

        expect(await ocupadas(), isEmpty);
        expect(
          await endpoints.registro.fechaOcupada(
            sessionBuilder,
            'cal-limite',
            dia,
          ),
          isFalse,
        );

        await _evento(session, e.tenant.id!, dia, EstadoEvento.enPlaneacion);

        expect(await ocupadas(), [dia]);
        expect(
          await endpoints.registro.fechaOcupada(
            sessionBuilder,
            'cal-limite',
            dia,
          ),
          isTrue,
        );
      },
    );

    test('when the range is too long then it is rejected', () async {
      await Escenario.sembrar(sessionBuilder.build(), 'cal-largo');
      await expectLater(
        () => endpoints.registro.fechasOcupadas(
          sessionBuilder,
          'cal-largo',
          DateTime.utc(2030, 1, 1),
          DateTime.utc(2031, 1, 1),
        ),
        throwsA(isA<AetherException>()),
      );
    });

    test('when options are public then they never carry the cost', () async {
      final session = sessionBuilder.build();
      final e = await Escenario.sembrar(session, 'pub-costos');
      await _categoria(session, e.tenant.id!);

      final lista = await endpoints.registro.categorias(
        sessionBuilder,
        'pub-costos',
      );

      final opcion = lista
          .expand((c) => c.options)
          .firstWhere((o) => o.name == 'Pollo');
      expect(opcion.price, 35000);
      final json = jsonEncode([for (final c in lista) c.toJson()]);
      expect(json, isNot(contains('12345')));
      expect(json.toLowerCase(), isNot(contains('cost')));
    });

    test(
      'when the site is read then it has reviews, gallery and event types',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'pub-sitio');
        await _categoria(session, e.tenant.id!);
        await endpoints.ajustes.guardar(
          como(sessionBuilder, e.admin),
          _ajustes(
            portada: ' https://a.mx/portada.jpg ',
            galeria: [
              FotoGaleria(url: 'https://a.mx/1.jpg', eventLabel: 'Boda'),
            ],
            resenas: [ResenaSitio(author: ' Ana ', text: ' Excelente ')],
          ),
        );

        final sitio = await endpoints.registro.sitio(
          sessionBuilder,
          'pub-sitio',
        );

        expect(sitio.heroImageUrl, 'https://a.mx/portada.jpg');
        expect(sitio.gallery.single.eventLabel, 'Boda');
        expect(sitio.reviews.single.author, 'Ana');
        expect(sitio.eventTypes, unorderedEquals(['boda', 'xv_anos']));
      },
    );

    test(
      'when a visitor picks categories then only real ones reach the notes and the source is kept',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'pub-registro');
        await _categoria(session, e.tenant.id!);

        final link = await endpoints.registro.registrar(
          sessionBuilder,
          'pub-registro',
          RegistroProspecto(
            name: 'Ana',
            phone: '5512345678',
            type: 'boda',
            date: DateTime.now().toUtc().add(const Duration(days: 90)),
            comments: 'Hola',
            categories: ['Banquete', 'Inventada <script>'],
            source: 'instagram',
          ),
        );

        final evento = await Event.db.findById(session, link.eventId);
        expect(evento!.notes, 'Quiere cotizar: Banquete\nHola');
        final cliente = await EventClient.db.findById(
          session,
          evento.clientId,
        );
        expect(cliente!.utmSource, 'instagram');
      },
    );
  });
}
