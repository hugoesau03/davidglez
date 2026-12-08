import 'dart:async';
import '../../panel/presentation/editor_fotos.dart';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/widgets/fotos_opcion.dart';
import '../../panel/presentation/formulario_editor_screen.dart'
    show etiquetaUnidad;
import '../data/portal_providers.dart';
import 'detalle_cotizacion.dart';
import 'solicitudes_cotizacion.dart';
import '../domain/respuestas_cotizador.dart';

/// C2 · Cotizador por categorías: el cliente elige y ve su precio en vivo.
class CotizadorScreen extends ConsumerWidget {
  const CotizadorScreen({super.key, required this.token, this.rutaVolver});

  final String token;

  /// A dónde vuelve la flecha; por defecto, al portal del cliente.
  final String? rutaVolver;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final evento = ref.watch(portalEventoProvider(token));
    final formulario = ref.watch(portalFormularioProvider(token));
    return ConFondoPanel(
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: () => context.go(rutaVolver ?? '/mi-evento/$token'),
          ),
          title: const Text('Tu cotización'),
        ),
        body: switch ((evento, formulario)) {
          (AsyncData(value: final e), _) when e.acceptedBaseTotal != null =>
            Center(
              child: FilledButton(
                onPressed: () => context.go('/mi-evento/$token'),
                child: const Text('Ver cotización aceptada y solicitar extras'),
              ),
            ),
          (AsyncData(value: final e), AsyncData(value: final f)) => _Cotizador(
            token: token,
            evento: e,
            formulario: f,
          ),
          (AsyncError(error: final err), _) ||
          (_, AsyncError(error: final err)) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                err is AetherException
                    ? err.message
                    : 'No pudimos abrir el cotizador. Intenta de nuevo.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

class _Cotizador extends ConsumerStatefulWidget {
  const _Cotizador({
    required this.token,
    required this.evento,
    required this.formulario,
  });

  final String token;
  final PortalEvent evento;
  final FormularioCompleto formulario;

  @override
  ConsumerState<_Cotizador> createState() => _CotizadorState();
}

class _CotizadorState extends ConsumerState<_Cotizador> {
  late RespuestasCotizador _r;
  QuoteResult? _resultado;
  bool _calculando = false;
  bool _enviando = false;
  String? _error;
  Timer? _espera;
  int _version = 0;
  final _presupuestos = <String, int>{};
  final _personalizaciones = <String, String>{};
  final _inspiracion = <String, List<String>>{};

  QuoteForm get _form => widget.formulario.form;

  /// Categorías que ya mandó y están en revisión: no se cambian hasta que
  /// el planeador responda.
  Set<UuidValue> get _enRevision => {
    ...?widget.evento.pendingChange?.lockedCategoryIds,
  };

  @override
  void initState() {
    super.initState();
    final propuesta = widget.evento.pendingChange?.proposal;
    final actual = widget.evento.quote?.quote;
    _personalizaciones.addAll(
      propuesta?.customizationNotes ?? actual?.customizationNotes ?? {},
    );
    _inspiracion.addAll(
      propuesta?.inspirationPhotos ?? actual?.inspirationPhotos ?? {},
    );
    _presupuestos.addAll(
      propuesta?.customerBudgets ?? actual?.customerBudgets ?? {},
    );
    if (propuesta != null) {
      // Sigue desde lo que ya mandó.
      _r = RespuestasCotizador.desdeSolicitud(propuesta);
    } else if (actual != null) {
      // Ajustar: arranca con lo que tiene su cotización actual.
      final r = RespuestasCotizador.desdeCotizacion(actual);
      _r = r.conInvitados(r.invitados.clamp(_form.guestsMin, _form.guestsMax));
    } else {
      final inicial = 100.clamp(_form.guestsMin, _form.guestsMax);
      _r = RespuestasCotizador(
        invitados: inicial,
        categorias: {
          for (final c in widget.formulario.categories) c.category.id!,
        },
      );
    }
    _calcular();
  }

  @override
  void dispose() {
    _espera?.cancel();
    super.dispose();
  }

  void _cambiar(RespuestasCotizador nuevas) {
    setState(() {
      _r = nuevas;
      _calculando = true;
      _version++;
    });
    _espera?.cancel();
    _espera = Timer(const Duration(milliseconds: 300), _calcular);
  }

  Future<void> _calcular() async {
    final version = ++_version;
    setState(() {
      _calculando = true;
      _error = null;
    });
    try {
      final resultado = await ref.read(calcularPortalProvider)(
        widget.token,
        _r.aSolicitud(
          formId: _form.id,
          fechaEvento: widget.evento.date,
          tipoEvento: widget.evento.eventType,
        ),
      );
      if (mounted && version == _version) {
        setState(() {
          _resultado = resultado;
          _calculando = false;
        });
      }
    } on AetherException catch (e) {
      if (mounted && version == _version) {
        setState(() {
          _error = e.message;
          _calculando = false;
        });
      }
    } on Object {
      if (mounted && version == _version) {
        setState(() {
          _error = 'No pudimos calcular el precio.';
          _calculando = false;
        });
      }
    }
  }

  Future<void> _enviar() async {
    final mensajes = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _enviando = true);
    try {
      await ref.read(enviarCambioPortalProvider)(
        widget.token,
        _r
            .aSolicitud(
              formId: _form.id,
              fechaEvento: widget.evento.date,
              tipoEvento: widget.evento.eventType,
            )
            .copyWith(
              customizationNotes: {
                for (final l in _resultado!.lines)
                  if (_personalizaciones.containsKey(l.optionId.toString()))
                    l.optionId.toString():
                        _personalizaciones[l.optionId.toString()]!,
              },
              inspirationPhotos: {
                for (final l in _resultado!.lines)
                  if (_inspiracion.containsKey(l.optionId.toString()))
                    l.optionId.toString(): _inspiracion[l.optionId.toString()]!,
              },
              customerBudgets: {
                for (final linea in _resultado!.lines.where(
                  (l) => l.acceptsBudget,
                ))
                  linea.optionId.toString():
                      _presupuestos[linea.optionId.toString()]!,
              },
            ),
      );
      mensajes.showSnackBar(
        const SnackBar(content: Text('Enviamos tu cotización a tu planeador')),
      );
      router.go('/mi-evento/${widget.token}');
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
      if (mounted) setState(() => _enviando = false);
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos enviar tu cotización.')),
      );
      if (mounted) setState(() => _enviando = false);
    }
  }

  Future<void> _personalizar(QuoteResultLine linea) async {
    final id = linea.optionId.toString();
    var notas = _personalizaciones[id] ?? '';
    var fotos = [...?_inspiracion[id]];
    var subiendo = false;
    final guardar = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, actualizar) => AlertDialog(
          title: Text('Personalizar ${linea.optionName}'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    initialValue: notas,
                    maxLength: 1500,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Describe colores, estilo y detalles',
                    ),
                    onChanged: (v) => notas = v,
                  ),
                  EditorFotos(
                    iniciales: fotos,
                    inspiracion: true,
                    subirFoto: (foto) => subirInspiracion(widget.token, foto),
                    alCambiar: (v) => fotos = v,
                    alSubir: (v) => actualizar(() => subiendo = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: subiendo ? null : () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: subiendo ? null : () => Navigator.pop(ctx, true),
              child: const Text('Guardar solicitud'),
            ),
          ],
        ),
      ),
    );
    if (guardar == true && mounted) {
      setState(() {
        _personalizaciones[id] = notas.trim();
        _inspiracion[id] = fotos;
      });
    }
  }

  List<Widget> _camposPresupuesto(CampoCompleto campo) => [
    for (final linea
        in _resultado?.lines.where((l) => l.fieldId == campo.field.id) ??
            <QuoteResultLine>[])
      ListTile(
        title: Text('Personalizar ${linea.optionName}'),
        subtitle: Text(
          _personalizaciones[linea.optionId.toString()]?.isNotEmpty == true
              ? _personalizaciones[linea.optionId.toString()]!
              : 'Describe lo que buscas y adjunta fotos de inspiración',
        ),
        trailing: const Icon(Icons.add_photo_alternate_outlined),
        onTap: () => _personalizar(linea),
      ),

    for (final l
        in _resultado?.lines.where(
              (l) => l.acceptsBudget && l.fieldId == campo.field.id,
            ) ??
            <QuoteResultLine>[])
      TextFormField(
        key: ValueKey(l.optionId),
        initialValue: _presupuestos.containsKey(l.optionId.toString())
            ? dom.pesosEditables(_presupuestos[l.optionId.toString()]!)
            : '',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: 'Presupuesto total para ${l.optionName} (MXN)',
          helperText:
              'Para las ${l.quantity} unidades seleccionadas. Tu planeador te enviará el precio.',
        ),
        onChanged: (v) => setState(
          () => _presupuestos[l.optionId.toString()] =
              dom.centavosDeTexto(v) ?? 0,
        ),
      ),
  ];

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final lateral = MediaQuery.sizeOf(context).width >= _anchoConResumen;
    final lista = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Invitados(
              form: _form,
              valor: _r.invitados,
              // Los invitados mueven los precios de lo que está en
              // revisión: se quedan como los mandó.
              alCambiar: _enRevision.isEmpty
                  ? (n) => _cambiar(_r.conInvitados(n))
                  : null,
            ),
            if (_enRevision.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Lo que ya mandaste está en revisión con tu '
                  'planeador. Puedes agregar otras categorías.',
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Text('¿Qué quieres cotizar?', style: tema.textTheme.titleMedium),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in widget.formulario.categories)
                  FilterChip(
                    avatar: _enRevision.contains(c.category.id)
                        ? const Icon(Icons.lock_clock, size: 18)
                        : null,
                    label: Text(c.category.name),
                    selected: _r.categorias.contains(c.category.id),
                    onSelected: _enRevision.contains(c.category.id)
                        ? null
                        : (_) => _cambiar(_r.alternarCategoria(c.category.id!)),
                  ),
              ],
            ),
            for (final c in widget.formulario.categories)
              if (_r.categorias.contains(c.category.id) ||
                  c.fields.any(
                    (f) => f.options.any((o) => o.requiredInQuote),
                  ) ||
                  (_resultado?.lines.any(
                        (l) => l.acceptsBudget && l.categoryId == c.category.id,
                      ) ??
                      false))
                _SeccionCategoria(
                  categoria: c,
                  camposPresupuesto: _camposPresupuesto,
                  respuestas: _r,
                  alCambiar: _cambiar,
                  enRevision: _enRevision.contains(c.category.id),
                  soloObligatorios: !_r.categorias.contains(c.category.id),
                ),
            SolicitudesCotizacion(token: widget.token, evento: widget.evento),
          ],
        ),
      ),
    );
    final total = _BarraTotal(
      lateral: lateral,
      resultado: _resultado,
      totalActual: widget.evento.quote?.quote.total,
      alVerDetalle: _resultado == null
          ? null
          : () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => DetalleCotizacion(
                resultado: _resultado!,
                totalActual: widget.evento.quote?.quote.total,
              ),
            ),
      calculando: _calculando,
      error: _error,
      alReintentar: _calcular,
      alEnviar:
          _enviando ||
              _error != null ||
              (_resultado?.lines.any(
                    (l) =>
                        l.acceptsBudget &&
                        (_presupuestos[l.optionId.toString()] ?? 0) <= 0,
                  ) ??
                  true)
          ? null
          : _enviar,
    );
    if (lateral) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: lista),
          SizedBox(
            width: 360,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 16, 24, 16),
              child: total,
            ),
          ),
        ],
      );
    }
    return Column(
      children: [
        Expanded(child: lista),
        total,
      ],
    );
  }
}

/// Desde este ancho el total va a un lado en lugar de abajo.
const _anchoConResumen = 1000.0;

class _Invitados extends StatelessWidget {
  const _Invitados({
    required this.form,
    required this.valor,
    required this.alCambiar,
  });

  final QuoteForm form;
  final int valor;

  /// Nulo = no se puede cambiar (hay algo en revisión).
  final ValueChanged<int>? alCambiar;

  @override
  Widget build(BuildContext context) {
    final paso = form.guestsStep < 1 ? 1 : form.guestsStep;
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(form.guestsLabel, style: tema.textTheme.titleMedium),
                  Text(
                    'De ${form.guestsMin} a ${form.guestsMax}',
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Menos invitados',
              onPressed: alCambiar == null || valor - paso < form.guestsMin
                  ? null
                  : () => alCambiar!(valor - paso),
              icon: const Icon(Icons.remove_circle_outline),
            ),
            SizedBox(
              width: 52,
              child: Text(
                '$valor',
                textAlign: TextAlign.center,
                style: tema.textTheme.headlineSmall,
                semanticsLabel: '$valor invitados',
              ),
            ),
            IconButton(
              tooltip: 'Más invitados',
              onPressed: alCambiar == null || valor + paso > form.guestsMax
                  ? null
                  : () => alCambiar!(valor + paso),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeccionCategoria extends StatelessWidget {
  const _SeccionCategoria({
    required this.categoria,
    required this.camposPresupuesto,
    required this.respuestas,
    required this.alCambiar,
    this.enRevision = false,
    required this.soloObligatorios,
  });

  final CategoriaCompleta categoria;
  final List<Widget> Function(CampoCompleto) camposPresupuesto;
  final RespuestasCotizador respuestas;
  final ValueChanged<RespuestasCotizador> alCambiar;

  /// Ya la mandó: se ve como la eligió, pero no se cambia hasta que el
  /// planeador responda.
  final bool enRevision;
  final bool soloObligatorios;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final campos = [
      for (final campo in categoria.fields) ...[
        if (campo.options.any((o) => !soloObligatorios || o.requiredInQuote))
          _Campo(
            campo: campo,
            respuestas: respuestas,
            alCambiar: alCambiar,
            soloObligatorios: soloObligatorios,
          ),
        ...camposPresupuesto(campo),
      ],
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  categoria.category.name,
                  style: tema.textTheme.titleLarge,
                ),
              ),
              if (enRevision)
                Chip(
                  avatar: const Icon(Icons.lock_clock, size: 18),
                  label: const Text('En revisión'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          if (enRevision)
            IgnorePointer(
              child: Opacity(
                opacity: 0.6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: campos,
                ),
              ),
            )
          else
            ...campos,
        ],
      ),
    );
  }
}

class _Campo extends StatelessWidget {
  const _Campo({
    required this.campo,
    required this.respuestas,
    required this.alCambiar,
    required this.soloObligatorios,
  });

  final CampoCompleto campo;
  final RespuestasCotizador respuestas;
  final ValueChanged<RespuestasCotizador> alCambiar;
  final bool soloObligatorios;

  String _precio(QuoteOption o) =>
      '${o.acceptsBudget ? "Propón tu presupuesto" : "${dom.formatoMxn(o.price)} · ${etiquetaUnidad(o.unit)}"}'
      '${o.requiredInQuote ? ' · Obligatorio' : ''}';

  @override
  Widget build(BuildContext context) {
    final f = campo.field;
    final id = f.id!;
    final opciones = soloObligatorios
        ? campo.options.where((o) => o.requiredInQuote)
        : campo.options;
    final unicaFija =
        opciones.where((o) => o.requiredInQuote).firstOrNull?.id ??
        campo.fixedSingle;
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                f.label,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            if (f.type == TipoCampo.unica)
              RadioGroup<UuidValue>(
                groupValue: unicaFija ?? respuestas.unica[id],
                onChanged: (v) {
                  if (unicaFija == null && v != null) {
                    alCambiar(respuestas.elegirUnica(id, v));
                  }
                },
                child: Column(
                  children: [
                    for (final o in opciones)
                      RadioListTile<UuidValue>(
                        enabled: unicaFija == null,
                        value: o.id!,
                        title: Text(o.name),
                        subtitle: Text(_precio(o)),
                        secondary: MiniaturaFotos.o(fotosDeOpcion(o), o.name),
                      ),
                  ],
                ),
              )
            else
              for (final o in opciones)
                if (f.type == TipoCampo.multiple)
                  CheckboxListTile(
                    value:
                        o.requiredInQuote ||
                        ((campo.fixedMultiple ?? respuestas.multiple[id])
                                ?.contains(o.id) ??
                            false),
                    onChanged: o.requiredInQuote || campo.fixedMultiple != null
                        ? null
                        : (_) =>
                              alCambiar(respuestas.alternarMultiple(id, o.id!)),
                    title: Text(o.name),
                    subtitle: Text(_precio(o)),
                    secondary: MiniaturaFotos.o(fotosDeOpcion(o), o.name),
                  )
                else
                  _opcionCantidad(o, id),
          ],
        ),
      ),
    );
  }

  Widget _opcionCantidad(QuoteOption opcion, UuidValue campoId) {
    final opcionId = opcion.id!;
    final fijo = campo.fixedQuantities;
    final cantidad = fijo != null
        ? fijo[opcionId.toString()] ?? 0
        : soloObligatorios
        ? 0
        : respuestas.cantidadDe(campoId, opcionId);
    final minimo = opcion.requiredInQuote ? 1 : 0;
    return ListTile(
      leading: MiniaturaFotos.o(fotosDeOpcion(opcion), opcion.name),
      title: Text(opcion.name),
      subtitle: Text(_precio(opcion)),
      trailing: _Cantidad(
        valor: cantidad < minimo ? minimo : cantidad,
        minimo: minimo,
        maximo: opcion.maxQuantity,
        alCambiar: fijo != null || soloObligatorios
            ? null
            : (n) => alCambiar(respuestas.fijarCantidad(campoId, opcionId, n)),
      ),
    );
  }
}

/// Miniatura de la opción.
class _Cantidad extends StatelessWidget {
  const _Cantidad({
    required this.valor,
    required this.minimo,
    required this.maximo,
    required this.alCambiar,
  });

  final int valor;
  final int minimo;
  final int? maximo;
  final ValueChanged<int>? alCambiar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Quitar uno',
          onPressed: alCambiar == null || valor <= minimo
              ? null
              : () => alCambiar!(valor - 1),
          icon: const Icon(Icons.remove_circle_outline),
        ),
        SizedBox(
          width: 28,
          child: Text(
            '$valor',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton(
          tooltip: 'Agregar uno',
          onPressed: alCambiar == null || (maximo != null && valor >= maximo!)
              ? null
              : () => alCambiar!(valor + 1),
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}

class _BarraTotal extends StatelessWidget {
  const _BarraTotal({
    this.lateral = false,
    required this.resultado,
    required this.totalActual,
    required this.alVerDetalle,
    required this.calculando,
    required this.error,
    required this.alReintentar,
    required this.alEnviar,
  });

  final QuoteResult? resultado;
  final int? totalActual;
  final VoidCallback? alVerDetalle;
  final bool calculando;
  final String? error;
  final VoidCallback alReintentar;
  final VoidCallback? alEnviar;

  /// En escritorio: tarjeta a un lado de las opciones.
  final bool lateral;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final r = resultado;
    final diferencia = r == null
        ? null
        : diferenciaContraActual(r.total, totalActual);
    final info = error != null
        ? Text(error!, style: TextStyle(color: tema.colorScheme.error))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                (r?.lines.any((l) => l.acceptsBudget) ?? false)
                    ? 'Estimado sin servicios por cotizar'
                    : 'Total',
                style: tema.textTheme.labelMedium,
              ),
              Text(
                r == null ? '—' : dom.formatoMxn(r.total),
                style: tema.textTheme.headlineSmall,
              ),
              if (r != null && r.iva > 0)
                Text(
                  'Incluye IVA ${dom.formatoMxn(r.iva)}',
                  style: tema.textTheme.bodySmall,
                ),
              if (diferencia != null)
                Text(
                  '${textoDeDiferencia(diferencia)} vs tu cotización',
                  style: conPeso(
                    context,
                    tema.textTheme.bodySmall,
                    FontWeight.w600,
                  ).copyWith(color: tema.colorScheme.secondary),
                ),
              if (alVerDetalle != null)
                TextButton(
                  onPressed: alVerDetalle,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 44),
                  ),
                  child: const Text('Ver detalle'),
                ),
            ],
          );
    if (lateral) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: info),
                  if (calculando)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (error != null)
                OutlinedButton.icon(
                  onPressed: alReintentar,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                )
              else
                FilledButton(
                  onPressed:
                      calculando ||
                          r == null ||
                          (r.total <= 0 && !r.lines.any((l) => l.acceptsBudget))
                      ? null
                      : alEnviar,
                  child: const Text('Enviar a mi planeador'),
                ),
            ],
          ),
        ),
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tema.colorScheme.surfaceContainer,
        border: Border(top: BorderSide(color: tema.colorScheme.outline)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        // En tableta, alineado con las opciones (no de lado a lado).
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 732),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: error != null
                        ? Text(
                            error!,
                            style: TextStyle(color: tema.colorScheme.error),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (r?.lines.any((l) => l.acceptsBudget) ?? false)
                                    ? 'Estimado sin servicios por cotizar'
                                    : 'Total',
                                style: tema.textTheme.labelMedium,
                              ),
                              Text(
                                r == null ? '—' : dom.formatoMxn(r.total),
                                style: tema.textTheme.headlineSmall,
                              ),
                              if (r != null && r.iva > 0)
                                Text(
                                  'Incluye IVA ${dom.formatoMxn(r.iva)}',
                                  style: tema.textTheme.bodySmall,
                                ),
                              if (diferencia != null)
                                Text(
                                  '${textoDeDiferencia(diferencia)} vs tu cotización',
                                  style: conPeso(
                                    context,
                                    tema.textTheme.bodySmall,
                                    FontWeight.w600,
                                  ).copyWith(color: tema.colorScheme.secondary),
                                ),
                              if (alVerDetalle != null)
                                TextButton(
                                  onPressed: alVerDetalle,
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: const Size(0, 44),
                                  ),
                                  child: const Text('Ver detalle'),
                                ),
                            ],
                          ),
                  ),
                  if (calculando)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  if (error != null)
                    OutlinedButton.icon(
                      onPressed: alReintentar,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: FilledButton(
                        onPressed:
                            calculando ||
                                r == null ||
                                (r.total <= 0 &&
                                    !r.lines.any((l) => l.acceptsBudget))
                            ? null
                            : alEnviar,
                        child: const Text('Enviar a mi planeador'),
                      ),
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
