import 'dart:convert';

import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/tenants/ajustes_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

AjustesTenant _ajustes({
  String? portada,
  String? video,
  List<FotoGaleria>? celebraciones,
  List<PasoSitio>? pasos,
  List<PasoSitio>? valores,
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
  siteReelUrl: video,
  siteCelebrations: celebraciones,
  siteProcess: pasos,
  siteValues: valores,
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
    expect(validarAjustes(_ajustes(video: 'https://a.mx/reel.mp4')), isNull);
    expect(validarAjustes(_ajustes(video: 'javascript:alert(1)')), isNotNull);
    expect(
      validarAjustes(
        _ajustes(
          valores: [PasoSitio(title: 'x', text: ' ')],
        ),
      ),
      isNotNull,
    );
    FotoGaleria foto(String url, String? nombre) =>
        FotoGaleria(url: url, eventLabel: nombre);
    expect(
      validarAjustes(
        _ajustes(celebraciones: [foto('https://a.mx/1.jpg', 'Bodas')]),
      ),
      isNull,
    );
    expect(
      validarAjustes(
        _ajustes(celebraciones: [foto('https://a.mx/1.jpg', ' ')]),
      ),
      isNotNull,
    );
    expect(
      validarAjustes(
        _ajustes(celebraciones: [foto('javascript:alert(1)', 'Bodas')]),
      ),
      isNotNull,
    );
    expect(
      validarAjustes(
        _ajustes(
          pasos: [PasoSitio(title: ' ', text: 'x')],
        ),
      ),
      isNotNull,
    );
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
      'when the calendar is read then it returns only the days the planner closed',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cal-uno');
        final otro = await Escenario.sembrar(session, 'cal-dos');
        // Un evento confirmado ya no cierra el día por sí solo.
        await _evento(session, e.tenant.id!, dia, EstadoEvento.confirmado);
        await _evento(
          session,
          e.tenant.id!,
          DateTime.utc(2030, 3, 10),
          EstadoEvento.confirmado,
        );
        await endpoints.diasCerrados.cerrar(
          como(sessionBuilder, e.admin),
          dia,
          'Secreto',
        );
        await endpoints.diasCerrados.cerrar(
          como(sessionBuilder, otro.admin),
          DateTime.utc(2030, 3, 11),
          null,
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
      'when the planner reopens a closed day then it is free again',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'cal-abrir');
        final admin = como(sessionBuilder, e.admin);

        Future<bool> ocupada() =>
            endpoints.registro.fechaOcupada(sessionBuilder, 'cal-abrir', dia);

        expect(await ocupada(), isFalse);
        await endpoints.diasCerrados.cerrar(admin, dia, null);
        expect(await ocupada(), isTrue);
        await endpoints.diasCerrados.abrir(admin, dia);
        expect(await ocupada(), isFalse);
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
      expect(opcion.name, 'Pollo');
      final json = jsonEncode([for (final c in lista) c.toJson()]);
      // Ni costos ni precios: la página pública no muestra precios.
      expect(json, isNot(contains('12345')));
      expect(json, isNot(contains('35000')));
      expect(json.toLowerCase(), isNot(contains('price')));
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
            video: ' https://a.mx/reel.mp4 ',
            celebraciones: [
              FotoGaleria(
                url: ' https://a.mx/b.jpg ',
                eventLabel: ' Bodas ',
                caption: ' Su historia ',
              ),
            ],
            pasos: [PasoSitio(title: ' Uno ', text: ' Texto ')],
            valores: [PasoSitio(title: ' Dos ', text: ' Más ')],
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
        expect(sitio.reelUrl, 'https://a.mx/reel.mp4');
        expect(sitio.celebrations.single.url, 'https://a.mx/b.jpg');
        expect(sitio.celebrations.single.eventLabel, 'Bodas');
        expect(sitio.celebrations.single.caption, 'Su historia');
        expect(sitio.process.single.title, 'Uno');
        expect(sitio.values.single.title, 'Dos');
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
