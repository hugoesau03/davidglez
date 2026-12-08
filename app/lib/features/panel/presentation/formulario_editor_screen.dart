import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import 'editor_fotos.dart';
import '../../../shared/widgets/fotos_opcion.dart';
import '../data/panel_providers.dart';

String etiquetaUnidad(UnidadCobro u) => switch (u) {
  UnidadCobro.fijo => 'Fijo',
  UnidadCobro.invitado => 'Por invitado',
  UnidadCobro.mesa => 'Por mesa',
  UnidadCobro.pieza => 'Por pieza',
  UnidadCobro.hora => 'Por hora',
};

String etiquetaTipoCampo(TipoCampo t) => switch (t) {
  TipoCampo.unica => 'Elige una',
  TipoCampo.multiple => 'Elige varias',
  TipoCampo.cantidad => 'Cantidad',
};

Future<void> _intentar(
  BuildContext context,
  Future<void> Function() accion, {
  String? exito,
}) async {
  final mensajes = ScaffoldMessenger.of(context);
  try {
    await accion();
    if (exito != null) {
      mensajes.showSnackBar(SnackBar(content: Text(exito)));
    }
  } on AetherException catch (e) {
    mensajes.showSnackBar(SnackBar(content: Text(e.message)));
  } on Object {
    mensajes.showSnackBar(
      const SnackBar(content: Text('No pudimos guardar el cambio.')),
    );
  }
}

/// Nueva categoría del catálogo o cambios a una que ya existe.
Future<void> editarCategoriaCatalogo(
  BuildContext context,
  WidgetRef ref,
  List<CategoriaCompleta> catalogo,
  UuidValue tenantId, [
  QuoteCategory? actual,
]) async {
  final r = await showDialog<(String, bool, String?)>(
    context: context,
    builder: (_) => _DialogoCategoria(actual: actual),
  );
  if (r == null || !context.mounted) return;
  final orden = catalogo.isEmpty
      ? 0
      : catalogo
                .map((c) => c.category.orderIndex)
                .reduce((a, b) => a > b ? a : b) +
            1;
  await _intentar(
    context,
    () => ref
        .read(editorFormularioProvider)
        .guardarCategoria(
          (actual ??
                  QuoteCategory(
                    tenantId: tenantId,
                    name: '',
                    orderIndex: orden,
                  ))
              .copyWith(name: r.$1, active: r.$2, imageUrl: r.$3),
        ),
  );
}

/// P14 · Catálogo del planeador: categorías → grupos → productos con foto,
/// precio, costo y forma de cobro. Se capturan una sola vez y las plantillas
/// (y después cada evento) eligen de aquí.
class CatalogoEditor extends ConsumerWidget {
  const CatalogoEditor({super.key});

  Future<void> _campo(
    BuildContext context,
    WidgetRef ref,
    CategoriaCompleta c, [
    QuoteField? actual,
  ]) async {
    final r = await showDialog<(String, TipoCampo, bool)>(
      context: context,
      builder: (_) => _DialogoCampo(actual: actual),
    );
    if (r == null || !context.mounted) return;
    final orden = c.fields.isEmpty
        ? 0
        : c.fields
                  .map((x) => x.field.orderIndex)
                  .reduce((a, b) => a > b ? a : b) +
              1;
    await _intentar(
      context,
      () => ref
          .read(editorFormularioProvider)
          .guardarCampo(
            (actual ??
                    QuoteField(
                      tenantId: c.category.tenantId,
                      categoryId: c.category.id!,
                      label: '',
                      type: r.$2,
                      orderIndex: orden,
                    ))
                .copyWith(
                  label: r.$1,
                  type: r.$2,
                  role: r.$3 ? RolCampo.mesa : RolCampo.ninguno,
                ),
          ),
    );
  }

  Future<void> _opcion(
    BuildContext context,
    WidgetRef ref,
    CampoCompleto c, [
    QuoteOption? actual,
  ]) async {
    final r = await showDialog<QuoteOption>(
      context: context,
      builder: (_) => DialogoOpcion(
        campo: c.field,
        actual: actual,
        articulos: [
          for (final a
              in datoSiCargo(
                    ref.read(
                      inventarioProvider(dom.fechaParaServidor(DateTime.now())),
                    ),
                  ) ??
                  const <DisponibilidadArticulo>[])
            a.item,
        ],
      ),
    );
    if (r == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref.read(editorFormularioProvider).guardarOpcion(r),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogo = ref.watch(catalogoProvider);
    return catalogo.when(
      loading: () => const ListaEsqueleto(
        cantidad: 4,
        alto: 140,
        lineas: 3,
        conIcono: false,
      ),
      error: (_, _) => Center(
        child: EstadoError(
          mensaje: 'No pudimos cargar tu catálogo.',
          alReintentar: () => ref.invalidate(catalogoProvider),
        ),
      ),
      data: (lista) => lista.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                EstadoVacio(
                  icono: Icons.category_outlined,
                  titulo: 'Tu catálogo está vacío.',
                  mensaje:
                      'Agrega tus categorías (Banquete, Mobiliario, Música…) '
                      'con "Nueva categoría" y dentro de cada una tus '
                      'productos o servicios.',
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                for (final c in lista)
                  _TarjetaCategoria(
                    categoria: c,
                    alEditarCategoria: () => editarCategoriaCatalogo(
                      context,
                      ref,
                      lista,
                      c.category.tenantId,
                      c.category,
                    ),
                    alAgregarCampo: () => _campo(context, ref, c),
                    alEditarCampo: (campo) =>
                        _campo(context, ref, c, campo.field),
                    alEliminarCampo: (campo) async {
                      if (!await confirmarAccion(
                            context,
                            titulo:
                                '¿Eliminar el grupo "${campo.field.label}"?',
                            mensaje:
                                'Se quitará del catálogo. Las cotizaciones ya '
                                'enviadas no cambian.',
                            confirmar: 'Eliminar',
                            destructiva: true,
                          ) ||
                          !context.mounted) {
                        return;
                      }
                      await _intentar(
                        context,
                        () => ref
                            .read(editorFormularioProvider)
                            .eliminarCampo(campo.field.id!),
                      );
                    },
                    alAgregarOpcion: (campo) => _opcion(context, ref, campo),
                    alEditarOpcion: (campo, o) =>
                        _opcion(context, ref, campo, o),
                  ),
              ],
            ),
    );
  }
}

/// Plantilla de cotización (por tipo de evento): invitados y qué toma del
/// catálogo, con lo que va fijo y en lo que elige el cliente.
class FormularioEditorScreen extends ConsumerWidget {
  const FormularioEditorScreen({super.key, required this.formId});

  final UuidValue formId;

  Future<void> _invitados(
    BuildContext context,
    WidgetRef ref,
    FormularioCompleto f,
  ) async {
    final r = await showDialog<QuoteForm>(
      context: context,
      builder: (_) => DialogoInvitadosFormulario(form: f.form),
    );
    if (r == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref.read(editorFormularioProvider).guardarFormulario(r),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formulario = ref.watch(formularioProvider(formId));
    final catalogo = ref.watch(catalogoProvider);
    final seleccion = ref.watch(seleccionProvider(formId));
    final listo =
        formulario.hasValue && catalogo.hasValue && seleccion.hasValue;
    final error =
        formulario.hasError || catalogo.hasError || seleccion.hasError;
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/catalogo?pestana=plantillas'),
        ),
        title: Text(formulario.value?.form.name ?? 'Plantilla'),
        actions: [
          TextButton.icon(
            onPressed: () =>
                context.go('/panel/catalogo/${formId.uuid}/probar'),
            icon: const Icon(Icons.visibility),
            label: const Text('Probar como cliente'),
          ),
          const AccionesPanel(),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: error && !listo
              ? Center(
                  child: EstadoError(
                    mensaje: 'No pudimos cargar la plantilla.',
                    alReintentar: () {
                      ref.invalidate(formularioProvider(formId));
                      ref.invalidate(catalogoProvider);
                      ref.invalidate(seleccionProvider(formId));
                    },
                  ),
                )
              : !listo
              ? const ListaEsqueleto(
                  cantidad: 4,
                  alto: 140,
                  lineas: 3,
                  conIcono: false,
                )
              : _EditorSeleccion(
                  // Al guardar llega la selección nueva: se reinicia el borrador.
                  key: ObjectKey(seleccion.requireValue),
                  formId: formId,
                  catalogo: catalogo.requireValue,
                  inicial: seleccion.requireValue,
                  encabezado: _TarjetaInvitados(
                    form: formulario.requireValue.form,
                    alTocar: () =>
                        _invitados(context, ref, formulario.requireValue),
                  ),
                ),
        ),
      ),
    );
  }
}

class _TarjetaInvitados extends StatelessWidget {
  const _TarjetaInvitados({required this.form, required this.alTocar});

  final QuoteForm form;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const Icon(Icons.groups),
      title: Text(form.guestsLabel),
      subtitle: Text(
        'De ${form.guestsMin} a ${form.guestsMax}, '
        'de ${form.guestsStep} en ${form.guestsStep}',
      ),
      trailing: const Icon(Icons.edit_outlined),
      onTap: alTocar,
    ),
  );
}

/// Lo que toma la plantilla del catálogo. Se edita como borrador y se guarda
/// con un botón.
class _EditorSeleccion extends ConsumerStatefulWidget {
  const _EditorSeleccion({
    super.key,
    required this.formId,
    required this.catalogo,
    required this.inicial,
    required this.encabezado,
  });

  final UuidValue formId;
  final List<CategoriaCompleta> catalogo;
  final List<SeleccionCampo> inicial;
  final Widget encabezado;

  @override
  ConsumerState<_EditorSeleccion> createState() => _EditorSeleccionState();
}

class _EditorSeleccionState extends ConsumerState<_EditorSeleccion> {
  late final Map<UuidValue, SeleccionCampo> _sel = {
    for (final s in widget.inicial) s.fieldId: s,
  };
  bool _cambios = false;
  bool _guardando = false;

  void _cambiar(UuidValue campo, SeleccionCampo? nueva) => setState(() {
    if (nueva == null) {
      _sel.remove(campo);
    } else {
      _sel[campo] = nueva;
    }
    _cambios = true;
  });

  Future<void> _guardar() async {
    setState(() => _guardando = true);
    // En el orden del catálogo.
    final items = [
      for (final c in widget.catalogo)
        for (final f in c.fields) ?_sel[f.field.id],
    ];
    await _intentar(
      context,
      () => ref
          .read(editorFormularioProvider)
          .guardarSeleccion(widget.formId, items),
      exito: 'Plantilla guardada.',
    );
    if (mounted) setState(() => _guardando = false);
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final categorias = [
      for (final c in widget.catalogo)
        if (c.category.active &&
            c.fields.any((f) => f.options.any((o) => o.active)))
          c,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        widget.encabezado,
        const SizedBox(height: 16),
        Text('Qué incluye', style: tema.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          'Elige de tu catálogo lo que se cotiza con esta plantilla. Lo '
          'fijo lo decides tú; en lo demás el cliente elige.',
          style: tema.textTheme.bodyMedium?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        if (categorias.isEmpty)
          const EstadoVacio(
            icono: Icons.category_outlined,
            titulo: 'Tu catálogo está vacío.',
            mensaje:
                'Agrega categorías y productos en la pestaña Productos del '
                'Catálogo para elegirlos aquí.',
          ),
        for (final c in categorias)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: Text(
                      c.category.name,
                      style: tema.textTheme.titleMedium,
                    ),
                  ),
                  for (final f in c.fields)
                    if (f.options.any((o) => o.active))
                      GrupoSeleccion(
                        campo: f,
                        seleccion: _sel[f.field.id],
                        alCambiar: (s) => _cambiar(f.field.id!, s),
                      ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _cambios && !_guardando ? _guardar : null,
          icon: _guardando
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.save_outlined),
          label: const Text('Guardar plantilla'),
        ),
      ],
    );
  }
}

/// Producto del catálogo para marcarlo: su foto (al tocarla se abre la
/// galería), nombre y precio. Tocar el resto lo marca o desmarca.
class ProductoSeleccionable extends StatelessWidget {
  const ProductoSeleccionable({
    super.key,
    required this.opcion,
    required this.seleccionado,
    required this.alTocar,
    this.precio,
    this.especial = false,
  });

  final QuoteOption opcion;
  final bool seleccionado;
  final VoidCallback alTocar;

  /// Nulo si el usuario no ve dinero.
  final int? precio;

  /// El precio es especial para este evento.
  final bool especial;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final fotos = fotosDeOpcion(opcion);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 300, minWidth: 220),
      child: Semantics(
        selected: seleccionado,
        child: Material(
          color: seleccionado
              ? colores.primaryContainer
              : colores.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: seleccionado ? colores.primary : colores.outlineVariant,
              width: seleccionado ? 2 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: alTocar,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  if (fotos.isEmpty)
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: colores.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: colores.onSurfaceVariant,
                      ),
                    )
                  else
                    MiniaturaFotos(
                      fotos: fotos,
                      nombre: opcion.name,
                      tamano: 64,
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opcion.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: tema.textTheme.bodyMedium,
                        ),
                        if (opcion.acceptsBudget)
                          Text(
                            'Por presupuestar',
                            style: tema.textTheme.bodySmall,
                          ),
                        if (opcion.requiredInQuote)
                          Text('Obligatorio', style: tema.textTheme.bodySmall),
                        if (precio != null)
                          Text(
                            '${dom.formatoMxn(precio!)}'
                            '${especial ? ' · especial' : ''}',
                            style: tema.textTheme.bodySmall?.copyWith(
                              color: especial
                                  ? colores.primary
                                  : colores.onSurfaceVariant,
                              fontWeight: especial ? FontWeight.w700 : null,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    seleccionado
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: seleccionado
                        ? colores.primary
                        : colores.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Un grupo del catálogo dentro de la plantilla: si se incluye, qué productos
/// se ofrecen y si van fijos (con su cantidad en grupos de cantidad).
class GrupoSeleccion extends StatelessWidget {
  const GrupoSeleccion({
    super.key,
    required this.campo,
    required this.seleccion,
    required this.alCambiar,
    this.conPrecios = true,
    this.alPrecioEspecial,
  });

  final CampoCompleto campo;
  final SeleccionCampo? seleccion;
  final ValueChanged<SeleccionCampo?> alCambiar;

  /// false si el usuario no ve dinero: los productos salen sin precio.
  final bool conPrecios;

  /// Si se da, cada producto ofrecido muestra un botón para ponerle un
  /// precio especial (solo en la cotización de un evento).
  final Future<int?> Function(QuoteOption opcion, int? actual)?
  alPrecioEspecial;

  /// Precios especiales que siguen aplicando a [ids].
  Map<String, int>? _preciosDe(SeleccionCampo s, List<UuidValue> ids) {
    final precios = s.prices;
    if (precios == null) return null;
    final quedan = {for (final id in ids) id.toString()};
    final limpios = {
      for (final e in precios.entries)
        if (quedan.contains(e.key)) e.key: e.value,
    };
    return limpios.isEmpty ? null : limpios;
  }

  Future<void> _precio(SeleccionCampo s, QuoteOption o) async {
    final precio = await alPrecioEspecial!(o, s.prices?[o.id.toString()]);
    if (precio == null) return;
    final precios = {...?s.prices};
    // -1 = quitar el precio especial y volver al del catálogo.
    if (precio < 0) {
      precios.remove(o.id.toString());
    } else {
      precios[o.id.toString()] = precio;
    }
    alCambiar(
      SeleccionCampo(
        fieldId: s.fieldId,
        optionIds: s.optionIds,
        fixed: s.fixed,
        quantities: s.quantities,
        prices: precios.isEmpty ? null : precios,
      ),
    );
  }

  List<QuoteOption> get _activas => [
    for (final o in campo.options)
      if (o.active) o,
  ];

  void _incluir(bool si) {
    if (!si) return alCambiar(null);
    alCambiar(
      SeleccionCampo(
        fieldId: campo.field.id!,
        optionIds: [for (final o in _activas) o.id!],
        fixed: false,
      ),
    );
  }

  void _fijar(SeleccionCampo s, bool fijo) {
    var ids = s.optionIds;
    if (fijo && campo.field.type == TipoCampo.unica && ids.length > 1) {
      ids = [ids.first];
    }
    alCambiar(
      SeleccionCampo(
        fieldId: s.fieldId,
        optionIds: ids,
        fixed: fijo,
        quantities: fijo && campo.field.type == TipoCampo.cantidad
            ? {for (final id in ids) id.toString(): 1}
            : null,
        prices: _preciosDe(s, ids),
      ),
    );
  }

  void _alternar(SeleccionCampo s, QuoteOption o, bool elegido) {
    final unicaFija = s.fixed && campo.field.type == TipoCampo.unica;
    final List<UuidValue> ids;
    if (unicaFija) {
      ids = [o.id!];
    } else if (elegido) {
      ids = [
        for (final x in _activas)
          if (x.id == o.id || s.optionIds.contains(x.id)) x.id!,
      ];
    } else {
      ids = [
        for (final id in s.optionIds)
          if (id != o.id) id,
      ];
    }
    // Siempre queda al menos un producto; para quitar todo se desmarca el
    // grupo.
    if (ids.isEmpty) return;
    final cantidades = s.quantities;
    alCambiar(
      SeleccionCampo(
        fieldId: s.fieldId,
        optionIds: ids,
        fixed: s.fixed,
        quantities: cantidades == null
            ? null
            : {
                for (final id in ids)
                  id.toString(): cantidades[id.toString()] ?? 1,
              },
        prices: _preciosDe(s, ids),
      ),
    );
  }

  void _cantidad(SeleccionCampo s, QuoteOption o, int valor) {
    final maximo = o.maxQuantity;
    final limpio = valor < 1
        ? 1
        : (maximo != null && valor > maximo ? maximo : valor);
    alCambiar(
      SeleccionCampo(
        fieldId: s.fieldId,
        optionIds: s.optionIds,
        fixed: true,
        quantities: {...?s.quantities, o.id.toString(): limpio},
        prices: s.prices,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final s = seleccion;
    final f = campo.field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckboxListTile(
          value: s != null,
          onChanged: (v) => _incluir(v ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(f.label),
          subtitle: Text(etiquetaTipoCampo(f.type)),
        ),
        if (s != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(56, 0, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('El cliente elige'),
                    ),
                    ButtonSegment(value: true, label: Text('Fijo')),
                  ],
                  selected: {s.fixed},
                  showSelectedIcon: false,
                  onSelectionChanged: (v) => _fijar(s, v.first),
                ),
                const SizedBox(height: 8),
                Text(
                  s.fixed
                      ? (f.type == TipoCampo.unica
                            ? 'Elige el producto que va incluido.'
                            : 'Van incluidos los productos marcados.')
                      : 'El cliente elige entre los productos marcados.',
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final o in _activas)
                      ProductoSeleccionable(
                        opcion: o,
                        precio: conPrecios
                            ? (s.prices?[o.id.toString()] ?? o.price)
                            : null,
                        especial: s.prices?[o.id.toString()] != null,
                        seleccionado: s.optionIds.contains(o.id),
                        alTocar: () =>
                            _alternar(s, o, !s.optionIds.contains(o.id)),
                      ),
                  ],
                ),
                if (alPrecioEspecial != null && conPrecios)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 8,
                      children: [
                        for (final o in _activas)
                          if (s.optionIds.contains(o.id))
                            TextButton.icon(
                              onPressed: () => _precio(s, o),
                              icon: const Icon(Icons.sell_outlined, size: 18),
                              label: Text(
                                s.prices?[o.id.toString()] == null
                                    ? 'Precio especial: ${o.name}'
                                    : 'Especial ${o.name}: '
                                          '${dom.formatoMxn(s.prices![o.id.toString()]!)} '
                                          '(catálogo ${dom.formatoMxn(o.price)})',
                              ),
                            ),
                      ],
                    ),
                  ),
                if (s.fixed && f.type == TipoCampo.cantidad)
                  for (final o in _activas)
                    if (s.optionIds.contains(o.id))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Expanded(child: Text(o.name)),
                            IconButton(
                              tooltip: 'Menos',
                              onPressed: () => _cantidad(
                                s,
                                o,
                                (s.quantities?[o.id.toString()] ?? 1) - 1,
                              ),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '${s.quantities?[o.id.toString()] ?? 1}',
                              style: tema.textTheme.titleMedium,
                            ),
                            IconButton(
                              tooltip: 'Más',
                              onPressed: () => _cantidad(
                                s,
                                o,
                                (s.quantities?[o.id.toString()] ?? 1) + 1,
                              ),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
      ],
    );
  }
}

class _TarjetaCategoria extends StatelessWidget {
  const _TarjetaCategoria({
    required this.categoria,
    required this.alEditarCategoria,
    required this.alAgregarCampo,
    required this.alEditarCampo,
    required this.alEliminarCampo,
    required this.alAgregarOpcion,
    required this.alEditarOpcion,
  });

  final CategoriaCompleta categoria;
  final VoidCallback alEditarCategoria;
  final VoidCallback alAgregarCampo;
  final ValueChanged<CampoCompleto> alEditarCampo;
  final ValueChanged<CampoCompleto> alEliminarCampo;
  final ValueChanged<CampoCompleto> alAgregarOpcion;
  final void Function(CampoCompleto, QuoteOption) alEditarOpcion;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final c = categoria.category;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(c.name, style: tema.textTheme.titleMedium),
              subtitle: c.active ? null : const Text('Inactiva'),
              trailing: IconButton(
                tooltip: 'Editar categoría',
                onPressed: alEditarCategoria,
                icon: const Icon(Icons.edit_outlined),
              ),
            ),
            for (final campo in categoria.fields)
              _BloqueCampo(
                campo: campo,
                alEditar: () => alEditarCampo(campo),
                alEliminar: () => alEliminarCampo(campo),
                alAgregarOpcion: () => alAgregarOpcion(campo),
                alEditarOpcion: (o) => alEditarOpcion(campo, o),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: alAgregarCampo,
                icon: const Icon(Icons.add),
                label: const Text('Agregar grupo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BloqueCampo extends StatelessWidget {
  const _BloqueCampo({
    required this.campo,
    required this.alEditar,
    required this.alEliminar,
    required this.alAgregarOpcion,
    required this.alEditarOpcion,
  });

  final CampoCompleto campo;
  final VoidCallback alEditar;
  final VoidCallback alEliminar;
  final VoidCallback alAgregarOpcion;
  final ValueChanged<QuoteOption> alEditarOpcion;

  @override
  Widget build(BuildContext context) {
    final f = campo.field;
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Text(f.label),
            subtitle: Text(
              [
                etiquetaTipoCampo(f.type),
                if (f.role == RolCampo.mesa) 'Mesa',
              ].join(' · '),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Editar grupo',
                  onPressed: alEditar,
                  icon: const Icon(Icons.edit_outlined),
                ),
                if (campo.options.isEmpty)
                  IconButton(
                    tooltip: 'Eliminar grupo',
                    onPressed: alEliminar,
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
          ),
          for (final o in campo.options)
            ListTile(
              dense: true,
              contentPadding: const EdgeInsets.only(left: 32, right: 16),
              onTap: () => alEditarOpcion(o),
              title: Text(
                o.name,
                style: o.active
                    ? null
                    : TextStyle(color: Theme.of(context).disabledColor),
              ),
              subtitle: Text(
                [
                  etiquetaUnidad(o.unit),
                  if (o.cost > 0)
                    'costo ${dom.formatoMxn(o.cost)} · margen '
                        '${((o.price - o.cost) * 100 / o.cost).round()} %',
                  if (!o.active) 'Inactiva',
                  if (o.acceptsBudget) 'El cliente propone su presupuesto',
                  if (o.requiredInQuote) 'Obligatorio',
                ].join(' · '),
              ),
              trailing: Text(
                o.acceptsBudget ? 'Por cotizar' : dom.formatoMxn(o.price),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: TextButton.icon(
              onPressed: alAgregarOpcion,
              icon: const Icon(Icons.add),
              label: const Text('Agregar producto'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogoCategoria extends StatefulWidget {
  const _DialogoCategoria({this.actual});

  final QuoteCategory? actual;

  @override
  State<_DialogoCategoria> createState() => _DialogoCategoriaState();
}

class _DialogoCategoriaState extends State<_DialogoCategoria> {
  late final _nombre = TextEditingController(text: widget.actual?.name ?? '');
  late final _foto = TextEditingController(text: widget.actual?.imageUrl ?? '');
  late bool _activa = widget.actual?.active ?? true;

  @override
  void dispose() {
    _nombre.dispose();
    _foto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      titulo: Text(widget.actual == null ? 'Nueva categoría' : 'Categoría'),
      contenido: [
        TextField(
          controller: _nombre,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nombre'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _foto,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            labelText: 'Link de la foto (opcional)',
            helperText: 'Se ve en tu página web. Horizontal, 1200 × 900 px.',
          ),
        ),
        SwitchListTile(
          value: _activa,
          onChanged: (v) => setState(() => _activa = v),
          title: const Text('Activa'),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _nombre.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  _nombre.text.trim(),
                  _activa,
                  _foto.text.trim().isEmpty ? null : _foto.text.trim(),
                )),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

class _DialogoCampo extends StatefulWidget {
  const _DialogoCampo({this.actual});

  final QuoteField? actual;

  @override
  State<_DialogoCampo> createState() => _DialogoCampoState();
}

class _DialogoCampoState extends State<_DialogoCampo> {
  late final _etiqueta = TextEditingController(
    text: widget.actual?.label ?? '',
  );
  late TipoCampo _tipo = widget.actual?.type ?? TipoCampo.unica;
  late bool _mesa = widget.actual?.role == RolCampo.mesa;

  @override
  void dispose() {
    _etiqueta.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      titulo: Text(widget.actual == null ? 'Nuevo grupo' : 'Grupo'),
      contenido: [
        TextField(
          controller: _etiqueta,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nombre del grupo',
            hintText: 'Por ejemplo, Sillas o Menú',
          ),
          onChanged: (_) => setState(() {}),
        ),
        DropdownButtonFormField<TipoCampo>(
          initialValue: _tipo,
          decoration: const InputDecoration(labelText: 'Tipo'),
          items: [
            for (final t in TipoCampo.values)
              DropdownMenuItem(value: t, child: Text(etiquetaTipoCampo(t))),
          ],
          onChanged: (v) => setState(() {
            _tipo = v!;
            if (_tipo != TipoCampo.unica) _mesa = false;
          }),
        ),
        if (_tipo == TipoCampo.unica)
          SwitchListTile(
            value: _mesa,
            onChanged: (v) => setState(() => _mesa = v),
            title: const Text('Es el tipo de mesa'),
            subtitle: const Text('Sus opciones llevan capacidad de personas.'),
          ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _etiqueta.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  _etiqueta.text.trim(),
                  _tipo,
                  _mesa,
                )),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

/// P15 · Editar opción: nombre, precio, costo, forma de cobro, capacidad (si
/// el campo es de mesa) y máximo (si es de cantidad).
class DialogoOpcion extends StatefulWidget {
  const DialogoOpcion({
    super.key,
    required this.campo,
    this.actual,
    this.articulos = const [],
  });

  final QuoteField campo;
  final QuoteOption? actual;

  /// Artículos del inventario que la opción puede consumir.
  final List<InventoryItem> articulos;

  @override
  State<DialogoOpcion> createState() => _DialogoOpcionState();
}

class _DialogoOpcionState extends State<DialogoOpcion> {
  late final _nombre = TextEditingController(text: widget.actual?.name ?? '');
  late List<String> _fotos = widget.actual == null
      ? const []
      : fotosDeOpcion(widget.actual!);
  late final _precio = TextEditingController(
    text: widget.actual == null ? '' : dom.pesosEditables(widget.actual!.price),
  );
  late final _costo = TextEditingController(
    text: widget.actual == null ? '' : dom.pesosEditables(widget.actual!.cost),
  );
  late final _capacidad = TextEditingController(
    text: '${widget.actual?.capacity ?? ''}',
  );
  late final _maximo = TextEditingController(
    text: '${widget.actual?.maxQuantity ?? ''}',
  );
  late UnidadCobro _unidad = widget.actual?.unit ?? UnidadCobro.fijo;
  late bool _activa = widget.actual?.active ?? true;
  late bool _presupuesto = widget.actual?.acceptsBudget ?? false;
  late bool _obligatoria = widget.actual?.requiredInQuote ?? false;

  /// El margen se escribe en % sobre el costo o en pesos; con el costo da el
  /// precio de venta (y al revés, si se escribe el precio).
  bool _margenEnPorcentaje = true;
  late final _margen = TextEditingController(text: _textoMargen());

  /// Margen que corresponde al precio y costo escritos, en el modo actual.
  String _textoMargen() {
    final costo = _centavosCosto;
    final precio = _centavosPrecio;
    if (costo == null || precio == null || costo <= 0) return '';
    final ganancia = precio - costo;
    if (!_margenEnPorcentaje) return dom.pesosEditables(ganancia);
    final pct = ganancia * 100 / costo;
    return pct == pct.roundToDouble()
        ? pct.round().toString()
        : pct.toStringAsFixed(1);
  }

  /// Costo o margen cambiaron: se recalcula el precio de venta.
  void _precioDesdeMargen() {
    final costo = _centavosCosto;
    final texto = _margen.text.trim();
    if (costo == null || texto.isEmpty) return setState(() {});
    final int? precio;
    if (_margenEnPorcentaje) {
      final pct = double.tryParse(texto.replaceAll(',', '.'));
      precio = pct == null ? null : (costo * (1 + pct / 100)).round();
    } else {
      final ganancia = dom.centavosDeTexto(texto);
      precio = ganancia == null ? null : costo + ganancia;
    }
    if (precio != null && precio >= 0) {
      _precio.text = dom.pesosEditables(precio);
    }
    setState(() {});
  }

  /// Se escribió el precio de venta: se recalcula el margen.
  void _margenDesdePrecio() {
    _margen.text = _textoMargen();
    setState(() {});
  }

  late UuidValue? _articulo = widget.actual?.inventoryItemId;

  bool get _esMesa => widget.campo.role == RolCampo.mesa;
  bool get _esCantidad => widget.campo.type == TipoCampo.cantidad;

  @override
  void dispose() {
    for (final c in [_nombre, _precio, _costo, _margen, _capacidad, _maximo]) {
      c.dispose();
    }
    super.dispose();
  }

  int? get _centavosPrecio => dom.centavosDeTexto(_precio.text);
  int? get _centavosCosto =>
      _costo.text.trim().isEmpty ? 0 : dom.centavosDeTexto(_costo.text);

  /// "Ganas $150.00 por unidad (30 % sobre el costo, 23 % del precio)".
  String? _resumenMargen() {
    final costo = _centavosCosto;
    final precio = _centavosPrecio;
    if (costo == null || precio == null || costo <= 0 || precio <= 0) {
      return null;
    }
    final ganancia = precio - costo;
    final sobreCosto = (ganancia * 100 / costo).round();
    final delPrecio = (ganancia * 100 / precio).round();
    return ganancia < 0
        ? 'Pierdes ${dom.formatoMxn(-ganancia)} por unidad.'
        : 'Ganas ${dom.formatoMxn(ganancia)} por unidad '
              '($sobreCosto % sobre el costo, $delPrecio % del precio).';
  }

  /// Mientras sube una foto no se guarda, para no perderla.
  bool _subiendo = false;

  bool get _valido =>
      !_subiendo &&
      _nombre.text.trim().isNotEmpty &&
      (_centavosPrecio != null ||
          (_presupuesto && _precio.text.trim().isEmpty)) &&
      _centavosCosto != null;

  void _guardar() {
    final base =
        widget.actual ??
        QuoteOption(
          tenantId: widget.campo.tenantId,
          fieldId: widget.campo.id!,
          name: '',
          price: 0,
          unit: _unidad,
        );
    Navigator.pop(
      context,
      base.copyWith(
        name: _nombre.text.trim(),
        // El servidor limpia vacías y repetidas, y pone la portada.
        photoUrls: [
          for (final f in _fotos)
            if (f.isNotEmpty) f,
        ],
        price: _centavosPrecio ?? 0,
        cost: _centavosCosto,
        unit: _unidad,
        capacity: _esMesa ? int.tryParse(_capacidad.text.trim()) : null,
        maxQuantity: _esCantidad ? int.tryParse(_maximo.text.trim()) : null,
        inventoryItemId: _articulo,
        requiredInQuote: _obligatoria,
        acceptsBudget: _presupuesto,
        active: _activa,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      titulo: Text(widget.actual == null ? 'Nuevo producto' : 'Producto'),
      contenido: [
        TextField(
          controller: _nombre,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nombre'),
          onChanged: (_) => setState(() {}),
        ),
        EditorFotos(
          iniciales: _fotos,
          alCambiar: (f) => _fotos = f,
          alSubir: (s) => setState(() => _subiendo = s),
        ),
        TextField(
          controller: _costo,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Costo (MXN)',
            helperText: 'Lo que te cuesta a ti. El cliente nunca lo ve.',
          ),
          onChanged: (_) => _precioDesdeMargen(),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _margen,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: _margenEnPorcentaje
                      ? 'Margen (% sobre el costo)'
                      : 'Margen (MXN)',
                ),
                onChanged: (_) => _precioDesdeMargen(),
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('%')),
                  ButtonSegment(value: false, label: Text(r'$')),
                ],
                selected: {_margenEnPorcentaje},
                showSelectedIcon: false,
                onSelectionChanged: (v) {
                  _margenEnPorcentaje = v.first;
                  _margenDesdePrecio();
                },
              ),
            ),
          ],
        ),
        TextField(
          controller: _precio,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: _presupuesto
                ? 'Precio de referencia interno (opcional, MXN)'
                : 'Precio de venta (MXN, sin IVA)',
          ),
          onChanged: (_) => _margenDesdePrecio(),
        ),
        if (_resumenMargen() case final texto?)
          Text(
            texto,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        DropdownButtonFormField<UnidadCobro>(
          initialValue: _unidad,
          decoration: const InputDecoration(labelText: 'Forma de cobro'),
          items: [
            for (final u in UnidadCobro.values)
              DropdownMenuItem(value: u, child: Text(etiquetaUnidad(u))),
          ],
          onChanged: (v) => setState(() => _unidad = v!),
        ),
        if (_esMesa) ...[
          TextField(
            controller: _capacidad,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Personas por mesa'),
          ),
        ],
        if (_esCantidad) ...[
          TextField(
            controller: _maximo,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Máximo que se puede elegir',
            ),
          ),
        ],
        if (widget.articulos.isNotEmpty) ...[
          DropdownButtonFormField<UuidValue?>(
            initialValue: _articulo,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Artículo de inventario que consume',
            ),
            items: [
              const DropdownMenuItem(value: null, child: Text('Ninguno')),
              for (final a in widget.articulos)
                DropdownMenuItem(value: a.id, child: Text(a.name)),
            ],
            onChanged: (v) => setState(() => _articulo = v),
          ),
        ],
        SwitchListTile(
          title: const Text('Permitir que el cliente proponga su presupuesto'),
          subtitle: const Text(
            'El cliente indica cuánto quiere destinar al servicio completo. Tú preparas la oferta final.',
          ),
          value: _presupuesto,
          onChanged: (v) => setState(() => _presupuesto = v),
        ),
        SwitchListTile(
          value: _obligatoria,
          onChanged: (v) => setState(() => _obligatoria = v),
          title: const Text('Obligatorio en la cotización'),
          subtitle: const Text(
            'Si lo ofreces en una cotización, el cliente no podrá quitarlo.',
          ),
        ),
        SwitchListTile(
          value: _activa,
          onChanged: (v) => setState(() => _activa = v),
          title: const Text('Activa'),
          subtitle: const Text('Inactiva no se muestra al cliente.'),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _valido ? _guardar : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

/// Etiqueta, mínimo, máximo y paso del campo de invitados del formulario.
class DialogoInvitadosFormulario extends StatefulWidget {
  const DialogoInvitadosFormulario({super.key, required this.form});

  final QuoteForm form;

  @override
  State<DialogoInvitadosFormulario> createState() =>
      _DialogoInvitadosFormularioState();
}

class _DialogoInvitadosFormularioState
    extends State<DialogoInvitadosFormulario> {
  late final _etiqueta = TextEditingController(text: widget.form.guestsLabel);
  late final _min = TextEditingController(text: '${widget.form.guestsMin}');
  late final _max = TextEditingController(text: '${widget.form.guestsMax}');
  late final _paso = TextEditingController(text: '${widget.form.guestsStep}');

  @override
  void dispose() {
    _etiqueta.dispose();
    _min.dispose();
    _max.dispose();
    _paso.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final min = int.tryParse(_min.text.trim());
    final max = int.tryParse(_max.text.trim());
    final paso = int.tryParse(_paso.text.trim());
    final valido =
        _etiqueta.text.trim().isNotEmpty &&
        min != null &&
        max != null &&
        paso != null &&
        min >= 1 &&
        max >= min &&
        paso >= 1;
    Widget campo(TextEditingController c, String t, {bool numero = true}) =>
        TextField(
          controller: c,
          keyboardType: numero ? TextInputType.number : null,
          decoration: InputDecoration(labelText: t),
          onChanged: (_) => setState(() {}),
        );
    return DialogoAether(
      titulo: const Text('Número de invitados'),
      contenido: [
        campo(_etiqueta, 'Etiqueta', numero: false),
        campo(_min, 'Mínimo'),
        campo(_max, 'Máximo'),
        campo(_paso, 'Paso'),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(
                  context,
                  widget.form.copyWith(
                    guestsLabel: _etiqueta.text.trim(),
                    guestsMin: min,
                    guestsMax: max,
                    guestsStep: paso,
                  ),
                )
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
