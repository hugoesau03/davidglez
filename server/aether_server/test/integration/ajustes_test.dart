import 'package:aether_server/src/generated/protocol.dart';
import 'package:aether_server/src/pagos/plan_base.dart';
import 'package:aether_server/src/tenants/ajustes_endpoint.dart';
import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher _lanza(String codigo) => throwsA(
  isA<AetherException>().having((x) => x.code, 'code', codigo),
);

AjustesTenant _ajustes({
  int vigencia = 15,
  List<int> plan = const [30, 35, 35],
  List<String> metodos = const ['efectivo', 'transferencia'],
  List<String> checklist = const [],
  List<FaqItem> faq = const [],
  String? aviso,
}) => AjustesTenant(
  ivaIncluido: false,
  quoteValidityDays: vigencia,
  paymentMethods: metodos,
  paymentPlanTemplate: plan,
  baseChecklist: checklist,
  siteFaq: faq,
  privacyNoticeUrl: aviso,
);

void main() {
  test('el aviso de privacidad solo acepta links http o https', () {
    expect(validarAjustes(_ajustes(aviso: 'https://a.mx/aviso')), isNull);
    expect(validarAjustes(_ajustes(aviso: 'http://a.mx/aviso')), isNull);
    expect(validarAjustes(_ajustes(aviso: '  ')), isNull);
    expect(validarAjustes(_ajustes()), isNull);
    for (final malo in [
      'javascript:alert(1)',
      'data:text/html,x',
      'a.mx/aviso',
      'https://',
    ]) {
      expect(validarAjustes(_ajustes(aviso: malo)), isNotNull, reason: malo);
    }
  });

  test(
    'repartirPlanDePagos suma exacto y reparte fechas hasta 15 días antes',
    () {
      final partes = repartirPlanDePagos(
        total: 1000001,
        porcentajes: [30, 35, 35],
        hoy: DateTime.utc(2027, 1, 1),
        fechaEvento: DateTime.utc(2027, 3, 1),
      );

      expect(partes.fold<int>(0, (s, p) => s + p.monto), 1000001);
      expect(partes.first.vence, DateTime.utc(2027, 1, 1));
      expect(partes.last.vence, DateTime.utc(2027, 2, 14));
      expect(partes[1].vence.isAfter(partes.first.vence), isTrue);
      expect(
        repartirPlanDePagos(
          total: 500,
          porcentajes: [100],
          hoy: DateTime.utc(2027, 1, 1),
          fechaEvento: DateTime.utc(2027, 1, 5),
        ).single.vence,
        DateTime.utc(2027, 1, 1),
      );
    },
  );

  test('validarAjustes rechaza lo incoherente', () {
    expect(validarAjustes(_ajustes()), isNull);
    expect(validarAjustes(_ajustes(vigencia: 0)), isNotNull);
    expect(validarAjustes(_ajustes(plan: [50, 40])), isNotNull);
    expect(validarAjustes(_ajustes(metodos: [' '])), isNotNull);
    expect(
      validarAjustes(
        _ajustes(
          faq: [FaqItem(question: 'a', answer: ' ')],
        ),
      ),
      isNotNull,
    );
  });

  withServerpod('Given tenant settings', (sessionBuilder, endpoints) {
    test('publica el teléfono del planeador en su sitio y portal', () async {
      final e = await Escenario.sembrar(
        sessionBuilder.build(),
        'telefono-planeador',
      );
      final admin = como(sessionBuilder, e.admin);
      final link = await endpoints.equipo.generarLinkPortal(
        admin,
        e.evento.id!,
      );
      await expectLater(
        endpoints.ajustes.guardarTelefono(admin, 'abc123'),
        _lanza('invalid_request'),
      );
      final ajustes = await endpoints.ajustes.guardarTelefono(
        admin,
        '55 9876-5432',
      );
      expect(ajustes.sitePhone, '+525598765432');
      expect(
        (await endpoints.registro.sitio(
          sessionBuilder,
          e.tenant.subdomain,
        )).phone,
        ajustes.sitePhone,
      );
      expect(
        (await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        )).contactPhone,
        ajustes.sitePhone,
      );
      await endpoints.ajustes.guardarTelefono(admin, null);
      expect(
        (await endpoints.registro.sitio(
          sessionBuilder,
          e.tenant.subdomain,
        )).phone,
        isNull,
      );
      expect(
        (await endpoints.portal.miEvento(
          sessionBuilder,
          link.token,
        )).contactPhone,
        isNull,
      );
    });
    test('when the admin saves then defaults become their values', () async {
      final e = await Escenario.sembrar(sessionBuilder.build(), 'ajustes');
      final admin = como(sessionBuilder, e.admin);

      final base = await endpoints.ajustes.obtener(admin);
      expect(base.paymentPlanTemplate, [30, 35, 35]);
      expect(base.paymentMethods, contains('transferencia'));

      final guardado = await endpoints.ajustes.guardar(
        admin,
        _ajustes(
          vigencia: 30,
          plan: [50, 50],
          metodos: [' SPEI ', 'efectivo'],
          checklist: ['Elegir menú', ' '],
          faq: [FaqItem(question: ' ¿Anticipo? ', answer: '30 %')],
        ),
      );

      expect(guardado.quoteValidityDays, 30);
      expect(guardado.paymentMethods, ['spei', 'efectivo']);
      expect(guardado.baseChecklist, ['Elegir menú']);
      expect(guardado.siteFaq.single.question, '¿Anticipo?');
    });

    test(
      'when the privacy link is saved then only that tenant registration shows it',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'aviso-uno',
        );
        final otro = await Escenario.sembrar(
          sessionBuilder.build(),
          'aviso-dos',
        );

        await endpoints.ajustes.guardar(
          como(sessionBuilder, e.admin),
          _ajustes(aviso: ' https://uno.mx/aviso '),
        );

        final info = await endpoints.registro.marca(
          sessionBuilder,
          e.tenant.subdomain,
        );
        final ajeno = await endpoints.registro.marca(
          sessionBuilder,
          otro.tenant.subdomain,
        );
        expect(info.privacyNoticeUrl, 'https://uno.mx/aviso');
        expect(ajeno.privacyNoticeUrl, isNull);
      },
    );

    test(
      'when settings are invalid or the role is not admin then it is blocked',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'ajustes-mal',
        );

        await expectLater(
          () => endpoints.ajustes.guardar(
            como(sessionBuilder, e.admin),
            _ajustes(plan: [10, 10]),
          ),
          _lanza('invalid_request'),
        );
        await expectLater(
          () => endpoints.ajustes.obtener(como(sessionBuilder, e.coordinador)),
          _lanza('forbidden'),
        );
      },
    );

    test(
      'when the base checklist is set then new events get those tasks',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'ajustes-check');
        final admin = como(sessionBuilder, e.admin);
        await endpoints.ajustes.guardar(
          admin,
          _ajustes(checklist: ['Elegir menú', 'Enviar invitados']),
        );

        final nuevo = await endpoints.eventos.crear(
          admin,
          NuevoEvento(
            clientName: 'Ana',
            clientPhone: '5512345678',
            type: 'boda',
            date: DateTime.utc(2028, 5, 5),
            status: EstadoEvento.prospecto,
          ),
        );

        final tareas = await endpoints.tareas.listar(admin, nuevo.id);
        expect(tareas.map((t) => t.title), ['Elegir menú', 'Enviar invitados']);
      },
    );

    test(
      'when generating the base plan then payments follow the template once',
      () async {
        final session = sessionBuilder.build();
        final e = await Escenario.sembrar(session, 'ajustes-plan');
        final admin = como(sessionBuilder, e.admin);
        await expectLater(
          () => endpoints.pagos.generarPlanBase(admin, e.evento.id!),
          _lanza('invalid_request'),
        );
        final borrador = await endpoints.quote.crear(
          admin,
          e.evento.id!,
          e.solicitud(invitados: 100),
        );
        final enviada = await endpoints.quote.enviar(admin, borrador.quote.id!);

        await expectLater(
          () => endpoints.pagos.generarPlanBase(admin, e.evento.id!),
          _lanza('invalid_request'),
        );
        await endpoints.quote.aceptar(admin, enviada.quote.id!);
        final plan = await endpoints.pagos.generarPlanBase(admin, e.evento.id!);

        expect(plan.payments, hasLength(3));
        expect(plan.planned, enviada.quote.total);
        expect(plan.payments.first.concept, 'Anticipo');
        expect(plan.payments.last.concept, 'Liquidación');
        await expectLater(
          () => endpoints.pagos.generarPlanBase(admin, e.evento.id!),
          _lanza('invalid_request'),
        );
      },
    );

    test(
      'when a payment uses a method that is not accepted then it is rejected',
      () async {
        final e = await Escenario.sembrar(
          sessionBuilder.build(),
          'ajustes-met',
        );
        final admin = como(sessionBuilder, e.admin);
        await endpoints.ajustes.guardar(admin, _ajustes(metodos: ['efectivo']));
        final plan = await endpoints.pagos.agregar(
          admin,
          e.evento.id!,
          'Anticipo',
          1000,
          DateTime.utc(2027),
        );

        await expectLater(
          () => endpoints.pagos.registrarPago(
            admin,
            plan.payments.single.id!,
            'tarjeta',
            null,
          ),
          _lanza('invalid_request'),
        );
        final ok = await endpoints.pagos.registrarPago(
          admin,
          plan.payments.single.id!,
          'Efectivo',
          null,
        );
        expect(ok.paid, 1000);
      },
    );
  });
}
