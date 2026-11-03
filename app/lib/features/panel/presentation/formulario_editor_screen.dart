import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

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

/// P14 · Editor de un formulario de cotización: categorías → campos →
/// opciones con precio, costo y forma de cobro (solo admin).
class FormularioEditorScreen extends ConsumerWidget {
  const FormularioEditorScreen({super.key, required this.formId});

  final UuidValue formId;

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el cambio.')),
      );
    }
  }

  Future<void> _categoria(
    BuildContext context,
    WidgetRef ref,
    FormularioCompleto f, [
    QuoteCategory? actual,
  ]) async {
    final r = await showDialog<(String, bool, String?)>(
      context: context,
      builder: (_) => _DialogoCategoria(actual: actual),
    );
    if (r == null || !context.mounted) return;
    final orden = f.categories.isEmpty
        ? 0
        : f.categories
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
                      tenantId: f.form.tenantId,
                      formId: formId,
                      name: '',
                      orderIndex: orden,
                    ))
                .copyWith(name: r.$1, active: r.$2, imageUrl: r.$3),
          ),
    );
  }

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
    final formulario = ref.watch(formularioProvider(formId));
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/panel/formularios')),
        title: Text(formulario.value?.form.name ?? 'Formulario'),
        actions: [
          TextButton.icon(
            onPressed: () =>
                context.go('/panel/formularios/${formId.uuid}/probar'),
            icon: const Icon(Icons.visibility),
            label: const Text('Probar como cliente'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: formulario.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: EstadoError(
                mensaje: 'No pudimos cargar el formulario.',
                alReintentar: () => ref.invalidate(formularioProvider(formId)),
              ),
            ),
            data: (f) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.groups),
                    title: Text(f.form.guestsLabel),
                    subtitle: Text(
                      'De ${f.form.guestsMin} a ${f.form.guestsMax}, '
                      'de ${f.form.guestsStep} en ${f.form.guestsStep}',
                    ),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: () => _invitados(context, ref, f),
                  ),
                ),
                for (final c in f.categories)
                  _TarjetaCategoria(
                    categoria: c,
                    alEditarCategoria: () =>
                        _categoria(context, ref, f, c.category),
                    alAgregarCampo: () => _campo(context, ref, c),
                    alEditarCampo: (campo) =>
                        _campo(context, ref, c, campo.field),
                    alEliminarCampo: (campo) async {
                      if (!await confirmarAccion(
                            context,
                            titulo:
                                '¿Eliminar el campo "${campo.field.label}"?',
                            mensaje:
                                'Se quitará con sus opciones. Las cotizaciones ya enviadas no '
                                'cambian.',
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
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => _categoria(context, ref, f),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar categoría'),
                ),
              ],
            ),
          ),
        ),
      ),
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
                label: const Text('Agregar campo'),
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
                  tooltip: 'Editar campo',
                  onPressed: alEditar,
                  icon: const Icon(Icons.edit_outlined),
                ),
                if (campo.options.isEmpty)
                  IconButton(
                    tooltip: 'Eliminar campo',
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
                '${etiquetaUnidad(o.unit)}${o.active ? '' : ' · Inactiva'}',
              ),
              trailing: Text(dom.formatoMxn(o.price)),
            ),
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: TextButton.icon(
              onPressed: alAgregarOpcion,
              icon: const Icon(Icons.add),
              label: const Text('Agregar opción'),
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
    return AlertDialog(
      title: Text(widget.actual == null ? 'Nueva categoría' : 'Categoría'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nombre,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Nombre'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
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
      ),
      actions: [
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
    return AlertDialog(
      title: Text(widget.actual == null ? 'Nuevo campo' : 'Campo'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _etiqueta,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Pregunta'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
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
              subtitle: const Text(
                'Sus opciones llevan capacidad de personas.',
              ),
            ),
        ],
      ),
      actions: [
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
  late final _foto = TextEditingController(text: widget.actual?.photoUrl ?? '');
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
  late UuidValue? _articulo = widget.actual?.inventoryItemId;

  bool get _esMesa => widget.campo.role == RolCampo.mesa;
  bool get _esCantidad => widget.campo.type == TipoCampo.cantidad;

  @override
  void dispose() {
    for (final c in [_nombre, _foto, _precio, _costo, _capacidad, _maximo]) {
      c.dispose();
    }
    super.dispose();
  }

  int? get _centavosPrecio => dom.centavosDeTexto(_precio.text);
  int? get _centavosCosto =>
      _costo.text.trim().isEmpty ? 0 : dom.centavosDeTexto(_costo.text);

  bool get _valido =>
      _nombre.text.trim().isNotEmpty &&
      _centavosPrecio != null &&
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
        photoUrl: _foto.text.trim().isEmpty ? null : _foto.text.trim(),
        price: _centavosPrecio,
        cost: _centavosCosto,
        unit: _unidad,
        capacity: _esMesa ? int.tryParse(_capacidad.text.trim()) : null,
        maxQuantity: _esCantidad ? int.tryParse(_maximo.text.trim()) : null,
        inventoryItemId: _articulo,
        active: _activa,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.actual == null ? 'Nueva opción' : 'Opción'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nombre,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Nombre'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _foto,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'Link de la foto (opcional)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _precio,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Precio (MXN, sin IVA)',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _costo,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Costo (MXN)'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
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
              const SizedBox(height: 12),
              TextField(
                controller: _capacidad,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Personas por mesa',
                ),
              ),
            ],
            if (_esCantidad) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _maximo,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Máximo que se puede elegir',
                ),
              ),
            ],
            if (widget.articulos.isNotEmpty) ...[
              const SizedBox(height: 12),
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
              value: _activa,
              onChanged: (v) => setState(() => _activa = v),
              title: const Text('Activa'),
              subtitle: const Text('Inactiva no se muestra al cliente.'),
            ),
          ],
        ),
      ),
      actions: [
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
    return AlertDialog(
      title: const Text('Número de invitados'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          campo(_etiqueta, 'Etiqueta', numero: false),
          campo(_min, 'Mínimo'),
          campo(_max, 'Máximo'),
          campo(_paso, 'Paso'),
        ],
      ),
      actions: [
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
