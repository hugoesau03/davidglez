import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// El formulario con sus categorías, campos y opciones. Con [paraCliente] solo
/// trae lo activo y sin costos ni inventario, que el cliente nunca ve (ver
/// CLAUDE.md sección 13).
Future<FormularioCompleto> construirFormularioCompleto(
  Session session,
  QuoteForm form, {
  bool paraCliente = false,
}) async {
  final tenantId = form.tenantId;
  final categorias = await QuoteCategory.db.find(
    session,
    where: (t) =>
        t.formId.equals(form.id!) &
        t.tenantId.equals(tenantId) &
        (paraCliente ? t.active.equals(true) : Constant.bool(true)),
    orderByList: (t) => [t.orderIndex.asc(), t.createdAt.asc()],
  );
  final ids = {for (final c in categorias) c.id!};
  final campos = ids.isEmpty
      ? <QuoteField>[]
      : await QuoteField.db.find(
          session,
          where: (t) => t.categoryId.inSet(ids) & t.tenantId.equals(tenantId),
          orderByList: (t) => [t.orderIndex.asc(), t.createdAt.asc()],
        );
  final campoIds = {for (final f in campos) f.id!};
  final opciones = campoIds.isEmpty
      ? <QuoteOption>[]
      : await QuoteOption.db.find(
          session,
          where: (t) =>
              t.fieldId.inSet(campoIds) &
              t.tenantId.equals(tenantId) &
              (paraCliente ? t.active.equals(true) : Constant.bool(true)),
          orderByList: (t) => [t.createdAt.asc()],
        );

  QuoteOption visible(QuoteOption o) =>
      paraCliente ? o.copyWith(cost: 0, inventoryItemId: null) : o;

  return FormularioCompleto(
    form: form,
    categories: [
      for (final c in categorias)
        CategoriaCompleta(
          category: c,
          fields: [
            for (final f in campos.where((f) => f.categoryId == c.id))
              CampoCompleto(
                field: f,
                options: [
                  for (final o in opciones.where((o) => o.fieldId == f.id))
                    visible(o),
                ],
              ),
          ],
        ),
    ],
  );
}
