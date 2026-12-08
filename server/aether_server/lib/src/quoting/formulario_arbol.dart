import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Todo el catálogo del planeador: categorías con sus campos y productos,
/// en su orden. Con [soloActivo] deja fuera categorías y productos inactivos.
Future<List<CategoriaCompleta>> cargarCatalogo(
  Session session,
  UuidValue tenantId, {
  bool soloActivo = false,
  UuidValue? deFormulario,
}) async {
  final categorias = await QuoteCategory.db.find(
    session,
    where: (t) =>
        t.tenantId.equals(tenantId) &
        (deFormulario == null
            ? Constant.bool(true)
            : t.formId.equals(deFormulario)) &
        (soloActivo ? t.active.equals(true) : Constant.bool(true)),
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
              (soloActivo ? t.active.equals(true) : Constant.bool(true)),
          orderByList: (t) => [t.createdAt.asc()],
        );
  return [
    for (final c in categorias)
      CategoriaCompleta(
        category: c,
        fields: [
          for (final f in campos.where((f) => f.categoryId == c.id))
            CampoCompleto(
              field: f,
              options: [
                for (final o in opciones.where((o) => o.fieldId == f.id)) o,
              ],
            ),
        ],
      ),
  ];
}

/// Lo que toma la plantilla del catálogo. Un formulario anterior al catálogo
/// (sin [QuoteForm.items]) toma todos los campos y productos de sus
/// categorías, y el cliente elige en todos: así se cotizaba antes.
Future<List<SeleccionCampo>> seleccionDe(
  Session session,
  QuoteForm form,
) async {
  final items = form.items;
  if (items != null) return items;
  final propias = await cargarCatalogo(
    session,
    form.tenantId,
    deFormulario: form.id,
  );
  return [
    for (final c in propias)
      for (final f in c.fields)
        SeleccionCampo(
          fieldId: f.field.id!,
          optionIds: [for (final o in f.options) o.id!],
          fixed: false,
        ),
  ];
}

/// El formulario de una plantilla armado desde el catálogo: solo los campos y
/// productos que eligió el planeador, con lo fijo ya respondido. Con
/// [paraCliente] solo trae lo activo y sin costos ni inventario, que el
/// cliente nunca ve (ver CLAUDE.md sección 13).
Future<FormularioCompleto> construirFormularioCompleto(
  Session session,
  QuoteForm form, {
  bool paraCliente = false,
  List<SeleccionCampo>? items,
}) async {
  final seleccion = {
    for (final s in items ?? await seleccionDe(session, form)) s.fieldId: s,
  };
  final catalogo = await cargarCatalogo(
    session,
    form.tenantId,
    soloActivo: paraCliente,
  );

  QuoteOption visible(QuoteOption o) => paraCliente
      ? o.copyWith(
          cost: 0,
          inventoryItemId: null,
          price: o.acceptsBudget ? 0 : o.price,
        )
      : o;

  final categorias = <CategoriaCompleta>[];
  for (final c in catalogo) {
    final campos = <CampoCompleto>[];
    for (final f in c.fields) {
      final s = seleccion[f.field.id];
      if (s == null) continue;
      final ofrecidas = {...s.optionIds};
      // Precio especial del evento, si el planeador puso uno.
      final precios = s.prices ?? const <String, int>{};
      final opciones = [
        for (final o in f.options)
          if (ofrecidas.contains(o.id))
            visible(o.copyWith(price: precios[o.id.toString()] ?? o.price)),
      ];
      if (opciones.isEmpty) continue;
      final ids = [for (final o in opciones) o.id!];
      campos.add(
        CampoCompleto(
          field: f.field,
          options: opciones,
          fixedSingle: s.fixed && f.field.type == TipoCampo.unica
              ? ids.first
              : null,
          fixedMultiple: s.fixed && f.field.type == TipoCampo.multiple
              ? ids
              : null,
          fixedQuantities: s.fixed && f.field.type == TipoCampo.cantidad
              ? {
                  for (final e in (s.quantities ?? const {}).entries)
                    if (ids.any((id) => id.toString() == e.key)) e.key: e.value,
                }
              : null,
        ),
      );
    }
    if (campos.isEmpty) continue;
    categorias.add(CategoriaCompleta(category: c.category, fields: campos));
  }
  return FormularioCompleto(form: form, categories: categorias);
}

/// La plantilla del evento o, si no tiene, una sin guardar con los valores
/// base de invitados: la plantilla solo facilita importar productos; el
/// evento se cotiza con lo armado para él.
Future<QuoteForm> formularioDelEvento(Session session, Event evento) async {
  final id = evento.quoteFormId;
  final form = id == null
      ? null
      : await QuoteForm.db.findFirstRow(
          session,
          where: (t) => t.id.equals(id) & t.tenantId.equals(evento.tenantId),
        );
  final base =
      form ??
      QuoteForm(
        tenantId: evento.tenantId,
        name: 'Cotización',
        items: const [],
        guestsMin: 1,
        guestsMax: 5000,
      );
  // El rango que el planeador puso para este evento manda.
  return base.copyWith(
    guestsMin: evento.quoteGuestsMin ?? base.guestsMin,
    guestsMax: evento.quoteGuestsMax ?? base.guestsMax,
  );
}

/// Lo que se cotiza en un evento: lo que el planeador armó para él o, si no
/// lo ha tocado, la plantilla de su tipo.
Future<List<SeleccionCampo>> seleccionDelEvento(
  Session session,
  Event evento,
  QuoteForm form,
) async => evento.quoteItems ?? await seleccionDe(session, form);

/// Revisa que la selección use campos y productos de este planeador y que lo
/// fijo esté completo. Devuelve el mensaje de error o nulo.
String? validarSeleccion(
  List<SeleccionCampo> items,
  List<CategoriaCompleta> catalogo,
) {
  final campos = {
    for (final c in catalogo)
      for (final f in c.fields) f.field.id!: f,
  };
  final vistos = <UuidValue>{};
  for (final s in items) {
    final campo = campos[s.fieldId];
    if (campo == null) return 'Ese producto ya no está en tu catálogo.';
    if (!vistos.add(s.fieldId)) return 'Un grupo de productos está repetido.';
    final validas = {for (final o in campo.options) o.id!};
    if (s.optionIds.isEmpty) {
      return 'Elige al menos un producto en «${campo.field.label}».';
    }
    if (s.optionIds.any((id) => !validas.contains(id))) {
      return 'Ese producto ya no está en tu catálogo.';
    }
    final precios = s.prices ?? const <String, int>{};
    final ofrecidasTexto = {for (final id in s.optionIds) id.toString()};
    if (precios.keys.any((k) => !ofrecidasTexto.contains(k)) ||
        precios.values.any((v) => v < 0)) {
      return 'Revisa los precios especiales de «${campo.field.label}».';
    }
    if (!s.fixed) continue;
    switch (campo.field.type) {
      case TipoCampo.unica:
        if (s.optionIds.length != 1) {
          return 'En «${campo.field.label}» lo fijo debe ser un solo producto.';
        }
      case TipoCampo.multiple:
        break;
      case TipoCampo.cantidad:
        final cantidades = s.quantities ?? const <String, int>{};
        final ofrecidas = {for (final id in s.optionIds) id.toString()};
        if (cantidades.isEmpty ||
            cantidades.keys.any((k) => !ofrecidas.contains(k)) ||
            cantidades.values.any((v) => v < 1)) {
          return 'Pon la cantidad fija de cada producto en '
              '«${campo.field.label}».';
        }
        for (final o in campo.options) {
          final maximo = o.maxQuantity;
          final cantidad = cantidades[o.id.toString()];
          if (maximo != null && cantidad != null && cantidad > maximo) {
            return '«${o.name}» admite hasta $maximo.';
          }
        }
    }
  }
  return null;
}
