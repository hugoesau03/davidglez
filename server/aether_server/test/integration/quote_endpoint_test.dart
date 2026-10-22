import 'package:aether_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Quote endpoint', (sessionBuilder, endpoints) {
    test(
      'when calculating a quote for a selected category then it recalculates the official total on the server',
      () async {
        final session = sessionBuilder.build();

        final tenant = await Tenant.db.insertRow(
          session,
          Tenant(
            name: 'Boda Feliz',
            subdomain: 'boda-feliz',
            ivaIncluido: false,
          ),
        );

        final form = await QuoteForm.db.insertRow(
          session,
          QuoteForm(tenantId: tenant.id!, name: 'Formulario de boda'),
        );

        final categoria = await QuoteCategory.db.insertRow(
          session,
          QuoteCategory(
            tenantId: tenant.id!,
            formId: form.id!,
            name: 'Banquete',
          ),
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

        final request = QuoteCalculationRequest(
          tenantId: tenant.id!,
          formId: form.id!,
          eventDate: DateTime(2026, 11, 8),
          eventType: 'boda',
          guests: 100,
          selectedCategoryIds: [categoria.id!],
          singleAnswers: {campo.id!.toString(): opcion.id!},
          multipleAnswers: const {},
          quantityAnswers: const {},
        );

        final resultado = await endpoints.quote.calcular(
          sessionBuilder,
          request,
        );

        expect(resultado.lines, hasLength(1));
        expect(resultado.subtotal, 35000 * 100);
        expect(resultado.base, 35000 * 100);
        expect(resultado.iva, (35000 * 100 * 0.16).round());
        expect(resultado.total, resultado.base + resultado.iva);
      },
    );

    test(
      'when a pricing rule applies to the event day then the server adjusts the total, not the client',
      () async {
        final session = sessionBuilder.build();

        final tenant = await Tenant.db.insertRow(
          session,
          Tenant(
            name: 'Boda Feliz 2',
            subdomain: 'boda-feliz-2',
            ivaIncluido: false,
          ),
        );
        final form = await QuoteForm.db.insertRow(
          session,
          QuoteForm(tenantId: tenant.id!, name: 'Formulario de boda'),
        );
        final categoria = await QuoteCategory.db.insertRow(
          session,
          QuoteCategory(
            tenantId: tenant.id!,
            formId: form.id!,
            name: 'Banquete',
          ),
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
        await PricingRule.db.insertRow(
          session,
          PricingRule(
            tenantId: tenant.id!,
            name: 'Recargo sábado',
            type: TipoPricingRule.recargoPorcentaje,
            percentageValue: 0.10,
            weekdays: [DateTime.saturday],
          ),
        );

        final request = QuoteCalculationRequest(
          tenantId: tenant.id!,
          formId: form.id!,
          eventDate: DateTime(2026, 11, 7), // sábado
          eventType: 'boda',
          guests: 100,
          selectedCategoryIds: [categoria.id!],
          singleAnswers: {campo.id!.toString(): opcion.id!},
          multipleAnswers: const {},
          quantityAnswers: const {},
        );

        final resultado = await endpoints.quote.calcular(
          sessionBuilder,
          request,
        );

        expect(resultado.adjustments, hasLength(1));
        expect(resultado.base, (35000 * 100 * 1.10).round());
      },
    );
  });
}
