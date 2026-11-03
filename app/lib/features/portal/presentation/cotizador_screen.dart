import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/formulario_editor_screen.dart'
    show etiquetaUnidad;
import '../data/portal_providers.dart';
import 'detalle_cotizacion.dart';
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
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => context.go(rutaVolver ?? '/mi-evento/$token'),
        ),
        title: const Text('Tu cotización'),
      ),
      body: switch ((evento, formulario)) {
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

  QuoteForm get _form => widget.formulario.form;

  @override
  void initState() {
    super.initState();
    final inicial = 100.clamp(_form.guestsMin, _form.guestsMax);
    _r = RespuestasCotizador(
      invitados: inicial,
      categorias: {
        for (final c in widget.formulario.categories) c.category.id!,
      },
    );
    _calcular();
  }

  @override
  void dispose() {
    _espera?.cancel();
    super.dispose();
  }

  void _cambiar(RespuestasCotizador nuevas) {
    setState(() => _r = nuevas);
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
          formId: _form.id!,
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
        _r.aSolicitud(
          formId: _form.id!,
          fechaEvento: widget.evento.date,
          tipoEvento: widget.evento.eventType,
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

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Column(
      children: [
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _Invitados(
                    form: _form,
                    valor: _r.invitados,
                    alCambiar: (n) => _cambiar(_r.conInvitados(n)),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '¿Qué quieres cotizar?',
                    style: tema.textTheme.titleMedium,
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final c in widget.formulario.categories)
                        FilterChip(
                          label: Text(c.category.name),
                          selected: _r.categorias.contains(c.category.id),
                          onSelected: (_) =>
                              _cambiar(_r.alternarCategoria(c.category.id!)),
                        ),
                    ],
                  ),
                  for (final c in widget.formulario.categories)
                    if (_r.categorias.contains(c.category.id))
                      _SeccionCategoria(
                        categoria: c,
                        respuestas: _r,
                        alCambiar: _cambiar,
                      ),
                ],
              ),
            ),
          ),
        ),
        _BarraTotal(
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
          alEnviar: _enviando ? null : _enviar,
        ),
      ],
    );
  }
}

class _Invitados extends StatelessWidget {
  const _Invitados({
    required this.form,
    required this.valor,
    required this.alCambiar,
  });

  final QuoteForm form;
  final int valor;
  final ValueChanged<int> alCambiar;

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
              onPressed: valor - paso < form.guestsMin
                  ? null
                  : () => alCambiar(valor - paso),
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
              onPressed: valor + paso > form.guestsMax
                  ? null
                  : () => alCambiar(valor + paso),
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
    required this.respuestas,
    required this.alCambiar,
  });

  final CategoriaCompleta categoria;
  final RespuestasCotizador respuestas;
  final ValueChanged<RespuestasCotizador> alCambiar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(categoria.category.name, style: tema.textTheme.titleLarge),
          for (final campo in categoria.fields)
            if (campo.options.isNotEmpty)
              _Campo(
                campo: campo,
                respuestas: respuestas,
                alCambiar: alCambiar,
              ),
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
  });

  final CampoCompleto campo;
  final RespuestasCotizador respuestas;
  final ValueChanged<RespuestasCotizador> alCambiar;

  String _precio(QuoteOption o) =>
      '${dom.formatoMxn(o.price)} · ${etiquetaUnidad(o.unit)}';

  @override
  Widget build(BuildContext context) {
    final f = campo.field;
    final id = f.id!;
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
                groupValue: respuestas.unica[id],
                onChanged: (v) => alCambiar(respuestas.elegirUnica(id, v!)),
                child: Column(
                  children: [
                    for (final o in campo.options)
                      RadioListTile<UuidValue>(
                        value: o.id!,
                        title: Text(o.name),
                        subtitle: Text(_precio(o)),
                        secondary: _Foto.o(o.photoUrl),
                      ),
                  ],
                ),
              )
            else
              for (final o in campo.options)
                if (f.type == TipoCampo.multiple)
                  CheckboxListTile(
                    value: respuestas.multiple[id]?.contains(o.id) ?? false,
                    onChanged: (_) =>
                        alCambiar(respuestas.alternarMultiple(id, o.id!)),
                    title: Text(o.name),
                    subtitle: Text(_precio(o)),
                    secondary: _Foto.o(o.photoUrl),
                  )
                else
                  ListTile(
                    leading: _Foto.o(o.photoUrl),
                    title: Text(o.name),
                    subtitle: Text(_precio(o)),
                    trailing: _Cantidad(
                      valor: respuestas.cantidadDe(id, o.id!),
                      maximo: o.maxQuantity,
                      alCambiar: (n) =>
                          alCambiar(respuestas.fijarCantidad(id, o.id!, n)),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

/// Miniatura de la opción.
class _Foto extends StatelessWidget {
  const _Foto(this.url);

  /// La miniatura, o nulo si la opción no tiene foto (sin hueco).
  static Widget? o(String? url) =>
      url == null || url.isEmpty ? null : _Foto(url);

  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => const SizedBox.square(dimension: 56),
      ),
    );
  }
}

class _Cantidad extends StatelessWidget {
  const _Cantidad({
    required this.valor,
    required this.maximo,
    required this.alCambiar,
  });

  final int valor;
  final int? maximo;
  final ValueChanged<int> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Quitar uno',
          onPressed: valor == 0 ? null : () => alCambiar(valor - 1),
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
          onPressed: maximo != null && valor >= maximo!
              ? null
              : () => alCambiar(valor + 1),
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }
}

class _BarraTotal extends StatelessWidget {
  const _BarraTotal({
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

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final r = resultado;
    final diferencia = r == null
        ? null
        : diferenciaContraActual(r.total, totalActual);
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
                          Text('Total', style: tema.textTheme.labelMedium),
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
                    onPressed: calculando || r == null || r.total <= 0
                        ? null
                        : alEnviar,
                    child: const Text('Enviar a mi planeador'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
