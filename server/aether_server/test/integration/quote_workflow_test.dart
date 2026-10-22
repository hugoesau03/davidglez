import 'dart:convert';

import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

class _Escenario {
  _Escenario(
    this.tenant,
    this.evento,
    this.form,
    this.categoria,
    this.campo,
    this.opcion,
  );

  final Tenant tenant;
  final Event evento;
  final QuoteForm form;
  final QuoteCategory categoria;
  final QuoteField campo;
  final QuoteOption opcion;

  QuoteCalculationRequest solicitud({int invitados = 100, DateTime? fecha}) =>
      QuoteCalculationRequest(
        tenantId: tenant.id!,
        formId: form.id!,
        eventDate: fecha ?? evento.date,
        eventType: evento.type,
        guests: invitados,
        selectedCategoryIds: [categoria.id!],
        singleAnswers: {campo.id!.toString(): opcion.id!},
        multipleAnswers: const {},
        quantityAnswers: const {},
      );
}

Future<_Escenario> _sembrar(
  Session session,
  String subdominio, {
  DateTime? fechaEvento,
}) async {
  final tenant = await Tenant.db.insertRow(
    session,
    Tenant(name: 'Planeador $subdominio', subdomain: subdominio),
  );
  final cliente = await EventClient.db.insertRow(
    session,
    EventClient(tenantId: tenant.id!, name: 'Ana López'),
  );
  final form = await QuoteForm.db.insertRow(
    session,
    QuoteForm(tenantId: tenant.id!, name: 'Formulario de boda'),
  );
  final evento = await Event.db.insertRow(
    session,
    Event(
      tenantId: tenant.id!,
      clientId: cliente.id!,
      type: 'boda',
      date: fechaEvento ?? DateTime.utc(2026, 11, 8), // domingo
      quoteFormId: form.id!,
      portalToken: 'token-$subdominio',
    ),
  );
  final categoria = await QuoteCategory.db.insertRow(
    session,
    QuoteCategory(tenantId: tenant.id!, formId: form.id!, name: 'Banquete'),
  );
  final campo = await QuoteField.db.insertRow(
    session,
    QuoteField(
      tenantId: tenant.id!,
      categoryId: categoria.id!,
      label: 'Menú',
      type: TipoCampo.unica,
    ),
  );
  final opcion = await QuoteOption.db.insertRow(
    session,
    QuoteOption(
      tenantId: tenant.id!,
      fieldId: campo.id!,
      name: 'Pollo',
      price: 35000,
      cost: 15000,
      unit: UnidadCobro.invitado,
    ),
  );
  return _Escenario(tenant, evento, form, categoria, campo, opcion);
}

Matcher _errorDeNegocio(String code) =>
    throwsA(isA<AetherException>().having((e) => e.code, 'code', code));

void main() {
  withServerpod('Given the quote workflow', (sessionBuilder, endpoints) {
    test(
      'when creating quotes for an event then each one is a new draft version',
      () async {
        final e = await _sembrar(sessionBuilder.build(), 'versiones');

        final v1 = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );
        final v2 = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(invitados: 120),
        );

        expect(v1.quote.version, 1);
        expect(v2.quote.version, 2);
        expect(v1.quote.status, EstadoCotizacion.borrador);
        expect(v1.lines.single.unitPrice, 35000);
        expect(v2.quote.subtotal, 35000 * 120);
      },
    );

    test(
      'when creating a quote then the event date comes from the event, not the request',
      () async {
        final session = sessionBuilder.build();
        final e = await _sembrar(
          session,
          'fecha',
          fechaEvento: DateTime.utc(2026, 11, 7),
        ); // sábado
        await PricingRule.db.insertRow(
          session,
          PricingRule(
            tenantId: e.tenant.id!,
            name: 'Recargo sábado',
            type: TipoPricingRule.recargoPorcentaje,
            percentageValue: 0.10,
            weekdays: [DateTime.saturday],
          ),
        );

        final detalle = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(
            fecha: DateTime.utc(2026, 11, 8),
          ), // el cliente manda domingo
        );

        expect(detalle.quote.adjustments, hasLength(1));
        expect(detalle.quote.base, (35000 * 100 * 1.10).round());
      },
    );

    test(
      'when sending a draft then the quote is sent and the prospect event becomes quoted',
      () async {
        final session = sessionBuilder.build();
        final e = await _sembrar(session, 'enviar');
        final borrador = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );

        final enviada = await endpoints.quote.enviar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );

        expect(enviada.quote.status, EstadoCotizacion.enviada);
        expect(enviada.quote.sentAt, isNotNull);
        expect(enviada.lines, hasLength(1));
        final evento = await Event.db.findById(session, e.evento.id!);
        expect(evento!.status, EstadoEvento.cotizado);
      },
    );

    test(
      'when sending then prices are frozen and the client accepts exactly what was sent',
      () async {
        final session = sessionBuilder.build();
        final e = await _sembrar(session, 'congelar');
        final borrador = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );

        Future<void> cambiarPrecio(int precio) async {
          final opcion = await QuoteOption.db.findById(session, e.opcion.id!);
          await QuoteOption.db.updateRow(
            session,
            opcion!.copyWith(price: precio),
          );
        }

        await cambiarPrecio(40000);
        final enviada = await endpoints.quote.enviar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );
        expect(enviada.lines.single.unitPrice, 40000);
        expect(enviada.quote.subtotal, 40000 * 100);

        await cambiarPrecio(99900);
        final aceptada = await endpoints.quote.aceptar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );

        expect(aceptada.quote.status, EstadoCotizacion.aceptada);
        expect(aceptada.quote.acceptedAt, isNotNull);
        expect(aceptada.lines.single.unitPrice, 40000);
        expect(aceptada.quote.total, enviada.quote.total);

        await cambiarPrecio(12300);

        final lineas = await QuoteLine.db.find(
          session,
          where: (t) => t.quoteId.equals(borrador.quote.id!),
        );
        final quote = await Quote.db.findById(session, borrador.quote.id!);
        expect(lineas.single.unitPrice, 40000);
        expect(quote!.subtotal, 40000 * 100);
        await expectLater(
          () => endpoints.quote.aceptar(
            sessionBuilder,
            e.tenant.id!,
            borrador.quote.id!,
          ),
          _errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when rejecting a sent quote then it becomes rejected and cannot be accepted',
      () async {
        final e = await _sembrar(sessionBuilder.build(), 'rechazar');
        final borrador = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );

        final rechazada = await endpoints.quote.rechazar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );

        expect(rechazada.quote.status, EstadoCotizacion.rechazada);
        await expectLater(
          () => endpoints.quote.aceptar(
            sessionBuilder,
            e.tenant.id!,
            borrador.quote.id!,
          ),
          _errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when accepting a draft that was never sent then it is rejected as an invalid transition',
      () async {
        final e = await _sembrar(sessionBuilder.build(), 'saltar');
        final borrador = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );

        await expectLater(
          () => endpoints.quote.aceptar(
            sessionBuilder,
            e.tenant.id!,
            borrador.quote.id!,
          ),
          _errorDeNegocio('invalid_transition'),
        );
      },
    );

    test(
      'when the guest count is out of the form range then the request is rejected',
      () async {
        final e = await _sembrar(sessionBuilder.build(), 'invitados');

        await expectLater(
          () => endpoints.quote.crear(
            sessionBuilder,
            e.evento.id!,
            e.solicitud(invitados: 5),
          ),
          _errorDeNegocio('invalid_request'),
        );
      },
    );

    test(
      'when another tenant uses ids of this tenant then it cannot see or change anything',
      () async {
        final session = sessionBuilder.build();
        final a = await _sembrar(session, 'tenant-a');
        final b = await _sembrar(session, 'tenant-b');
        final cotizacionDeA = await endpoints.quote.crear(
          sessionBuilder,
          a.evento.id!,
          a.solicitud(),
        );

        await expectLater(
          () => endpoints.quote.enviar(
            sessionBuilder,
            b.tenant.id!,
            cotizacionDeA.quote.id!,
          ),
          _errorDeNegocio('not_found'),
        );
        final solicitudCruzada = a.solicitud().copyWith(tenantId: b.tenant.id!);
        await expectLater(
          () => endpoints.quote.crear(
            sessionBuilder,
            a.evento.id!,
            solicitudCruzada,
          ),
          _errorDeNegocio('not_found'),
        );
        await expectLater(
          () => endpoints.quote.calcular(sessionBuilder, solicitudCruzada),
          _errorDeNegocio('not_found'),
        );

        final quote = await Quote.db.findById(session, cotizacionDeA.quote.id!);
        expect(quote!.status, EstadoCotizacion.borrador);
      },
    );

    test(
      'when a quote goes through its lifecycle then every change is in the audit log',
      () async {
        final session = sessionBuilder.build();
        final e = await _sembrar(session, 'auditoria');
        final borrador = await endpoints.quote.crear(
          sessionBuilder,
          e.evento.id!,
          e.solicitud(),
        );
        await endpoints.quote.enviar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );
        await endpoints.quote.aceptar(
          sessionBuilder,
          e.tenant.id!,
          borrador.quote.id!,
        );

        final registros = await AuditLog.db.find(
          session,
          where: (t) => t.entityId.equals(borrador.quote.id!),
          orderBy: (t) => t.createdAt,
        );

        expect(registros.map((r) => r.action), [
          'create',
          'send_and_freeze',
          'status_change',
        ]);
        expect(
          jsonDecode(registros[1].after!),
          containsPair('status', 'enviada'),
        );
        expect(jsonDecode(registros[2].after!), {'status': 'aceptada'});
        final eventoAuditado = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entity.equals('event') & t.entityId.equals(e.evento.id!),
        );
        expect(eventoAuditado.single.action, 'status_change');
      },
    );
  });
}
