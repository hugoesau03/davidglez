import 'dart:math' as math;
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart' show DialogoAether;
import '../../../shared/servidor.dart';
import '../../../shared/en_vivo.dart';
import '../data/panel_providers.dart';
import 'seccion_invitados.dart' show etiquetaRsvp;
import '../../portal/data/portal_providers.dart';

typedef DatosMesas = ({
  List<MesaEvento> mesas,
  List<InvitadoInfo> invitados,
  List<ElementoMapa> elementos,
});

const _formas = {
  'redonda': 'Redonda',
  'rectangular': 'Rectangular',
  'cuadrada': 'Cuadrada',
};

BorderRadius? _bordeForma(String forma, double ancho, double alto) =>
    forma == 'redonda'
    ? BorderRadius.all(Radius.elliptical(ancho / 2, alto / 2))
    : null;

final mapaMesasProvider = FutureProvider.autoDispose
    .family<DatosMesas, UuidValue>((ref, eventoId) async {
      refrescarEnVivo(ref);
      final mesas = await client.mesas.listar(eventoId);
      final invitados = await client.invitados.listar(eventoId);
      return (
        mesas: mesas,
        invitados: invitados,
        elementos: await client.mesas.elementos(eventoId),
      );
    });

final mapaMesasPortalProvider = FutureProvider.autoDispose
    .family<DatosMesas, String>((ref, token) async {
      refrescarEnVivo(ref);
      final mesas = await client.portal.mesas(token);
      final invitados = await client.portal.invitados(token);
      return (
        mesas: mesas,
        invitados: invitados,
        elementos: await client.portal.elementosMapa(token),
      );
    });

final historialMapaProvider = FutureProvider.autoDispose
    .family<List<CambioMapa>, ({UuidValue eventoId, String? token})>(
      (ref, acceso) => acceso.token == null
          ? client.mesas.historial(acceso.eventoId)
          : client.portal.historialMesas(acceso.token!),
    );

class MapaMesas extends ConsumerStatefulWidget {
  const MapaMesas({
    super.key,
    required this.eventoId,
    this.token,
    this.soloLectura = false,
  });
  final String? token;
  final bool soloLectura;
  final UuidValue eventoId;

  @override
  ConsumerState<MapaMesas> createState() => _MapaMesasState();
}

class _MapaMesasState extends ConsumerState<MapaMesas> {
  UuidValue? _seleccionada;
  bool _ocupado = false;
  final _posiciones = <UuidValue, Offset>{};
  final _buscar = TextEditingController();
  String _consulta = '';
  bool get _puedeAsignar => !widget.soloLectura && !_ocupado;
  AutoDisposeFutureProvider<DatosMesas> get _proveedor => widget.token == null
      ? mapaMesasProvider(widget.eventoId)
      : mapaMesasPortalProvider(widget.token!);

  Future<void> _asignarInvitado(UuidValue guestId, UuidValue? mesaId) =>
      widget.token == null
      ? client.mesas.asignar(widget.eventoId, guestId, mesaId)
      : client.portal.asignarMesa(widget.token!, guestId, mesaId);

  @override
  void dispose() {
    _buscar.dispose();
    super.dispose();
  }

  Future<void> _hacer(Future<void> Function() accion) async {
    if (!_puedeAsignar) return;
    setState(() => _ocupado = true);
    try {
      await accion();
      if (!mounted) return;
      ref.invalidate(invitadosProvider(widget.eventoId));
      if (widget.token != null) {
        ref.invalidate(portalInvitadosProvider(widget.token!));
      }
      final actualizados = await ref.refresh(_proveedor.future);
      if (!actualizados.mesas.any((m) => m.id == _seleccionada)) {
        _seleccionada = null;
      }
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is AetherException
                  ? e.message
                  : 'No pudimos guardar el cambio. Intenta de nuevo.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _ocupado = false;
          _posiciones.clear();
        });
      }
    }
  }

  Future<void> _editar({
    MesaEvento? mesa,
    ElementoMapa? elemento,
    String? tipo,
  }) async {
    final esMesa = mesa != null || (elemento == null && tipo == null);
    final esTexto = (elemento?.shape ?? tipo) == 'texto';
    final etiqueta = esMesa
        ? 'mesa'
        : esTexto
        ? 'texto'
        : 'figura';
    var nombre = mesa?.label ?? elemento?.label ?? '';
    var capacidad = mesa?.capacity ?? 10;
    var forma = mesa?.shape ?? elemento?.shape ?? tipo ?? 'redonda';
    var ancho = mesa?.width ?? elemento?.width ?? 170.0;
    var alto = mesa?.height ?? elemento?.height ?? 160.0;
    TextFormField dimension(
      String rotulo,
      double valor,
      ValueChanged<double> alCambiar,
    ) => TextFormField(
      key: ValueKey(rotulo),
      initialValue: valor == valor.truncateToDouble()
          ? valor.toStringAsFixed(0)
          : valor.toString(),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: rotulo),
      onChanged: (v) => alCambiar(double.tryParse(v.replaceAll(',', '.')) ?? 0),
    );
    final accion = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, actualizar) {
          final campoAncho = dimension(
            forma == 'cuadrada' ? 'Lado (80 a 800)' : 'Ancho (80 a 800)',
            ancho,
            (v) => actualizar(() => ancho = v),
          );
          final campoAlto = dimension(
            'Alto (60 a 800)',
            alto,
            (v) => actualizar(() => alto = v),
          );
          return DialogoAether(
            titulo: Text(
              mesa == null && elemento == null
                  ? 'Agregar $etiqueta'
                  : 'Editar $etiqueta',
            ),
            contenido: [
              TextFormField(
                initialValue: nombre,
                readOnly: mesa != null,
                maxLength: esMesa ? 40 : 120,
                decoration: InputDecoration(
                  labelText: esMesa
                      ? 'Nombre o número'
                      : esTexto
                      ? 'Texto'
                      : 'Etiqueta (opcional)',
                ),
                onChanged: (v) => actualizar(() => nombre = v.trim()),
              ),
              if (esMesa)
                TextFormField(
                  initialValue: '$capacidad',
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Lugares disponibles',
                  ),
                  onChanged: (v) =>
                      actualizar(() => capacidad = int.tryParse(v) ?? 0),
                ),
              if (!esTexto)
                DropdownButtonFormField<String>(
                  initialValue: forma,
                  decoration: const InputDecoration(labelText: 'Forma'),
                  items: [
                    for (final f in _formas.entries)
                      DropdownMenuItem(value: f.key, child: Text(f.value)),
                  ],
                  onChanged: (v) => actualizar(() => forma = v!),
                ),
              if (forma != 'cuadrada' && MediaQuery.sizeOf(ctx).width >= 480)
                Row(
                  children: [
                    Expanded(child: campoAncho),
                    const SizedBox(width: DialogoAether.espacio),
                    Expanded(child: campoAlto),
                  ],
                )
              else ...[
                campoAncho,
                if (forma != 'cuadrada') campoAlto,
              ],
            ],
            acciones: [
              if (elemento != null)
                TextButton(
                  onPressed: () => Navigator.pop(ctx, 'eliminar'),
                  child: const Text('Eliminar'),
                ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed:
                    ((!esMesa && !esTexto) || nombre.isNotEmpty) &&
                        capacidad > 0 &&
                        capacidad <= 100 &&
                        ancho >= 80 &&
                        ancho <= 800 &&
                        (forma == 'cuadrada' || alto >= 60 && alto <= 800)
                    ? () => Navigator.pop(ctx, 'guardar')
                    : null,
                child: const Text('Guardar'),
              ),
            ],
          );
        },
      ),
    );
    if (accion == null || !mounted) return;
    final token = widget.token;
    if (accion == 'eliminar' && elemento != null) {
      await _hacer(
        () => token == null
            ? client.mesas.eliminarElemento(widget.eventoId, elemento.id!)
            : client.portal.eliminarElementoMapaPortal(token, elemento.id!),
      );
      return;
    }
    final datos = ref.read(_proveedor).value;
    final cantidad =
        (datos?.mesas.length ?? 0) + (datos?.elementos.length ?? 0);
    final id = mesa?.id ?? elemento?.id ?? const Uuid().v4obj();
    final x = mesa?.x ?? elemento?.x ?? 40.0 + (cantidad % 7) * 210;
    final y =
        mesa?.y ??
        elemento?.y ??
        math.min(3500.0, 40.0 + (cantidad ~/ 7) * 180);
    final altura = forma == 'cuadrada' ? ancho : alto;
    await _hacer(() async {
      if (esMesa) {
        final nueva = await _guardarMesa(
          id,
          nombre,
          capacidad,
          x,
          y,
          forma: forma,
          ancho: ancho,
          alto: altura,
        );
        _seleccionada = nueva.id;
      } else {
        await _guardarElemento(id, forma, nombre, x, y, ancho, altura);
      }
    });
  }

  Future<MesaEvento> _guardarMesa(
    UuidValue id,
    String nombre,
    int capacidad,
    double x,
    double y, {
    String? forma,
    double? ancho,
    double? alto,
  }) {
    final token = widget.token;
    return token == null
        ? client.mesas.guardar(
            widget.eventoId,
            id,
            nombre,
            capacidad,
            x,
            y,
            shape: forma,
            width: ancho,
            height: alto,
          )
        : client.portal.guardarMesa(
            token,
            id,
            nombre,
            capacidad,
            x,
            y,
            shape: forma,
            width: ancho,
            height: alto,
          );
  }

  Future<void> _guardarElemento(
    UuidValue id,
    String forma,
    String nombre,
    double x,
    double y,
    double ancho,
    double alto,
  ) {
    final token = widget.token;
    return token == null
        ? client.mesas.guardarElemento(
            widget.eventoId,
            id,
            forma,
            nombre,
            x,
            y,
            ancho,
            alto,
          )
        : client.portal.guardarElementoMapaPortal(
            token,
            id,
            forma,
            nombre,
            x,
            y,
            ancho,
            alto,
          );
  }

  Future<void> _asignar(MesaEvento mesa, List<InvitadoInfo> invitados) async {
    final elegido = await showDialog<Guest>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Asignar a mesa ${mesa.label}'),
        content: SizedBox(
          width: 440,
          height: 380,
          child: _ElegirInvitado(
            invitados: invitados
                .where((i) => i.guest.tableLabel != mesa.label)
                .toList(),
            alElegir: (g) => Navigator.pop(ctx, g),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
    if (elegido == null || !mounted) return;
    await _hacer(() => _asignarInvitado(elegido.id!, mesa.id));
  }

  Future<void> _historial() => showDialog<void>(
    context: context,
    builder: (ctx) => Consumer(
      builder: (ctx, ref, _) {
        final proveedor = historialMapaProvider((
          eventoId: widget.eventoId,
          token: widget.token,
        ));
        final cambios = ref.watch(proveedor);
        return AlertDialog(
          title: const Text('Historial de cambios'),
          content: SizedBox(
            width: 560,
            height: math.min(520, MediaQuery.sizeOf(ctx).height * 0.6),
            child: cambios.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(
                child: TextButton(
                  onPressed: () => ref.invalidate(proveedor),
                  child: const Text('Reintentar cargar el historial'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const Center(
                      child: Text(
                        'Todavía no hay cambios registrados en el mapa.',
                      ),
                    )
                  : ListView.separated(
                      itemCount: lista.length,
                      separatorBuilder: (_, _) => const Divider(height: 20),
                      itemBuilder: (_, indice) {
                        final cambio = lista[indice];
                        final fecha = cambio.createdAt.toLocal();
                        String dos(int n) => n.toString().padLeft(2, '0');
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cambio.description),
                            const SizedBox(height: 6),
                            Text(
                              '${cambio.author} · ${dos(fecha.day)}/${dos(fecha.month)}/${fecha.year} · ${dos(fecha.hour)}:${dos(fecha.minute)}',
                              style: Theme.of(ctx).textTheme.bodySmall,
                            ),
                          ],
                        );
                      },
                    ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final datos = ref.watch(_proveedor);
    return Scaffold(
      appBar: AppBar(
        leading: CloseButton(onPressed: () => Navigator.pop(context)),
        title: const Text('Mapa de mesas'),
        actions: [
          IconButton(
            tooltip: 'Historial de cambios',
            onPressed: _historial,
            icon: const Icon(Icons.history),
          ),
          IconButton(
            tooltip: 'Actualizar mapa',
            onPressed: _ocupado ? null : () => ref.invalidate(_proveedor),
            icon: const Icon(Icons.refresh),
          ),
          if (!widget.soloLectura)
            PopupMenuButton<String>(
              tooltip: 'Agregar al mapa',
              icon: const Icon(Icons.add),
              enabled: _puedeAsignar && datos.hasValue,
              onSelected: (tipo) => _editar(tipo: tipo == 'mesa' ? null : tipo),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'mesa', child: Text('Agregar mesa')),
                PopupMenuItem(
                  value: 'rectangular',
                  child: Text('Agregar figura'),
                ),
                PopupMenuItem(value: 'texto', child: Text('Agregar texto')),
              ],
            ),
        ],
      ),
      body: datos.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(_proveedor),
            child: const Text('Reintentar cargar el mapa'),
          ),
        ),
        data: (d) {
          final mesa = d.mesas.where((m) => m.id == _seleccionada).firstOrNull;
          final invitados = mesa == null
              ? d.invitados.where((i) => i.guest.tableLabel == null).toList()
              : d.invitados
                    .where((i) => i.guest.tableLabel == mesa.label)
                    .toList();
          final panel = _panel(mesa, invitados, d);
          final plano = _plano(d);
          return Column(
            children: [
              if (_ocupado) const LinearProgressIndicator(minHeight: 2),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: TextField(
                  controller: _buscar,
                  decoration: const InputDecoration(
                    labelText: 'Buscar invitado o mesa',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (v) =>
                      setState(() => _consulta = v.trim().toLowerCase()),
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (_, espacio) => espacio.maxWidth >= 900
                      ? Row(
                          children: [
                            Expanded(child: plano),
                            SizedBox(width: 340, child: panel),
                          ],
                        )
                      : Column(
                          children: [
                            Expanded(child: plano),
                            SizedBox(height: 250, child: panel),
                          ],
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _plano(DatosMesas datos) {
    if (datos.mesas.isEmpty && datos.elementos.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                !widget.soloLectura
                    ? 'Empieza el plano con una mesa, una figura o un texto.'
                    : 'Tu planeador está preparando las mesas del evento.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              if (!widget.soloLectura)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: _puedeAsignar ? () => _editar() : null,
                      icon: const Icon(Icons.table_restaurant_outlined),
                      label: const Text('Agregar mesa'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _puedeAsignar
                          ? () => _editar(tipo: 'rectangular')
                          : null,
                      icon: const Icon(Icons.category_outlined),
                      label: const Text('Agregar figura'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _puedeAsignar
                          ? () => _editar(tipo: 'texto')
                          : null,
                      icon: const Icon(Icons.text_fields),
                      label: const Text('Agregar texto'),
                    ),
                  ],
                ),
            ],
          ),
        ),
      );
    }
    final ancho = datos.mesas.fold<double>(
      datos.elementos.fold<double>(
        1600,
        (v, e) => math.max(v, e.x + e.width + 80),
      ),
      (v, m) => math.max(v, m.x + m.width + 80),
    );
    final alto = datos.mesas.fold<double>(
      datos.elementos.fold<double>(
        1100,
        (v, e) => math.max(v, e.y + e.height + 80),
      ),
      (v, m) => math.max(v, m.y + m.height + 80),
    );
    return InteractiveViewer(
      constrained: false,
      minScale: 0.25,
      maxScale: 2.5,
      boundaryMargin: const EdgeInsets.all(80),
      child: Container(
        width: ancho,
        height: alto,
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        child: Stack(
          children: [
            for (final e in datos.elementos)
              if (e.shape != 'texto') _elemento(e, ancho, alto),
            for (final m in datos.mesas) _mesa(m, datos.invitados, ancho, alto),
            for (final e in datos.elementos)
              if (e.shape == 'texto') _elemento(e, ancho, alto),
          ],
        ),
      ),
    );
  }

  Widget _mesa(
    MesaEvento mesa,
    List<InvitadoInfo> invitados,
    double ancho,
    double alto,
  ) {
    final lista = invitados
        .where((i) => i.guest.tableLabel == mesa.label)
        .toList();
    final lugares = lista.fold<int>(0, (s, i) => s + i.guest.seatsAssigned);
    final coincide =
        _consulta.isEmpty ||
        mesa.label.toLowerCase().contains(_consulta) ||
        lista.any((i) => i.guest.name.toLowerCase().contains(_consulta));
    final color = lugares > mesa.capacity
        ? Theme.of(context).colorScheme.error
        : lugares == mesa.capacity
        ? Theme.of(context).colorScheme.tertiary
        : Theme.of(context).colorScheme.primary;
    return _arrastrable(
      id: mesa.id!,
      origen: Offset(mesa.x, mesa.y),
      limite: Size(ancho - mesa.width, alto - mesa.height),
      alTocar: () => setState(() => _seleccionada = mesa.id),
      alMover: (p) async {
        _seleccionada = mesa.id;
        await _guardarMesa(mesa.id!, mesa.label, mesa.capacity, p.dx, p.dy);
      },
      child: Opacity(
        opacity: coincide ? 1 : 0.3,
        child: Semantics(
          button: true,
          label: 'Mesa ${mesa.label}, $lugares de ${mesa.capacity} lugares',
          child: Container(
            width: mesa.width,
            height: mesa.height,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: _bordeForma(mesa.shape, mesa.width, mesa.height),
              color: color.withValues(alpha: 0.15),
              border: Border.all(
                color: color,
                width: _seleccionada == mesa.id ? 4 : 1.5,
              ),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Mesa ${mesa.label}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '$lugares / ${mesa.capacity} lugares',
                    style: TextStyle(color: color),
                  ),
                  for (final i in lista.take(2))
                    Text(
                      i.guest.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (lista.length > 2)
                    Text('+${lista.length - 2} invitaciones'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _elemento(ElementoMapa e, double ancho, double alto) {
    final color = Theme.of(context).colorScheme;
    final esTexto = e.shape == 'texto';
    return _arrastrable(
      id: e.id!,
      origen: Offset(e.x, e.y),
      limite: Size(ancho - e.width, alto - e.height),
      alTocar: _puedeAsignar ? () => _editar(elemento: e) : null,
      alMover: (p) => _guardarElemento(
        e.id!,
        e.shape,
        e.label,
        p.dx,
        p.dy,
        e.width,
        e.height,
      ),
      child: Semantics(
        label: e.label.isEmpty ? _formas[e.shape] : null,
        child: Container(
          width: e.width,
          height: e.height,
          padding: const EdgeInsets.all(8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: esTexto ? Colors.transparent : color.secondaryContainer,
            borderRadius: _bordeForma(e.shape, e.width, e.height),
            border: esTexto ? null : Border.all(color: color.outline),
          ),
          child: Text(
            e.label,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
          ),
        ),
      ),
    );
  }

  Widget _arrastrable({
    required UuidValue id,
    required Offset origen,
    required Size limite,
    required VoidCallback? alTocar,
    required Future<void> Function(Offset) alMover,
    required Widget child,
  }) {
    final posicion = _posiciones[id] ?? origen;
    return Positioned(
      left: posicion.dx,
      top: posicion.dy,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: alTocar,
        onPanUpdate: !_puedeAsignar
            ? null
            : (detalle) => setState(() {
                final actual = (_posiciones[id] ?? origen) + detalle.delta;
                _posiciones[id] = Offset(
                  actual.dx.clamp(0, math.min(3500, limite.width)),
                  actual.dy.clamp(0, math.min(3500, limite.height)),
                );
              }),
        onPanCancel: !_puedeAsignar
            ? null
            : () => setState(() => _posiciones.remove(id)),
        onPanEnd: !_puedeAsignar
            ? null
            : (_) {
                final p = _posiciones[id];
                if (p != null) _hacer(() => alMover(p));
              },
        child: child,
      ),
    );
  }

  Widget _panel(
    MesaEvento? mesa,
    List<InvitadoInfo> invitados,
    DatosMesas datos,
  ) {
    final visibles = invitados.where(
      (i) =>
          _consulta.isEmpty ||
          i.guest.name.toLowerCase().contains(_consulta) ||
          (mesa?.label.toLowerCase().contains(_consulta) ?? false),
    );
    final lugares = invitados.fold<int>(0, (s, i) => s + i.guest.seatsAssigned);
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: Column(
        children: [
          ListTile(
            title: Text(mesa == null ? 'Sin mesa' : 'Mesa ${mesa.label}'),
            subtitle: Text(
              mesa == null
                  ? '${invitados.length} invitaciones por asignar'
                  : '$lugares de ${mesa.capacity} lugares asignados${lugares > mesa.capacity ? " · Capacidad excedida" : ""}',
            ),
            trailing: mesa == null
                ? null
                : IconButton(
                    tooltip: 'Ver sin mesa',
                    onPressed: () => setState(() => _seleccionada = null),
                    icon: const Icon(Icons.people_outline),
                  ),
          ),
          if (mesa != null)
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: !_puedeAsignar
                      ? null
                      : () => _asignar(mesa, datos.invitados),
                  child: const Text('Asignar invitados'),
                ),
                if (!widget.soloLectura)
                  TextButton(
                    onPressed: _puedeAsignar ? () => _editar(mesa: mesa) : null,
                    child: const Text('Editar mesa'),
                  ),
                if (invitados.isEmpty && !widget.soloLectura)
                  TextButton(
                    onPressed: _ocupado
                        ? null
                        : () => _hacer(() async {
                            final token = widget.token;
                            if (token == null) {
                              await client.mesas.eliminar(
                                widget.eventoId,
                                mesa.id!,
                              );
                            } else {
                              await client.portal.eliminarMesa(token, mesa.id!);
                            }
                            _seleccionada = null;
                          }),
                    child: const Text('Eliminar mesa'),
                  ),
              ],
            ),
          Expanded(
            child: ListView(
              children: [
                for (final i in visibles)
                  ListTile(
                    title: Text(i.guest.name),
                    subtitle: Text(
                      '${i.guest.seatsAssigned} lugares · ${etiquetaRsvp(i.guest.rsvp)}',
                    ),
                    trailing: widget.soloLectura
                        ? null
                        : mesa == null
                        ? PopupMenuButton<UuidValue>(
                            tooltip: 'Asignar mesa',
                            onSelected: (id) =>
                                _hacer(() => _asignarInvitado(i.guest.id!, id)),
                            itemBuilder: (_) => [
                              for (final m in datos.mesas)
                                PopupMenuItem(
                                  value: m.id,
                                  child: Text('Mesa ${m.label}'),
                                ),
                            ],
                          )
                        : IconButton(
                            tooltip: 'Quitar de esta mesa',
                            icon: const Icon(Icons.person_remove_outlined),
                            onPressed: !_puedeAsignar
                                ? null
                                : () => _hacer(
                                    () => _asignarInvitado(i.guest.id!, null),
                                  ),
                          ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ElegirInvitado extends StatefulWidget {
  const _ElegirInvitado({required this.invitados, required this.alElegir});
  final List<InvitadoInfo> invitados;
  final ValueChanged<Guest> alElegir;
  @override
  State<_ElegirInvitado> createState() => _ElegirInvitadoState();
}

class _ElegirInvitadoState extends State<_ElegirInvitado> {
  String _buscar = '';
  @override
  Widget build(BuildContext context) => Column(
    children: [
      TextField(
        decoration: const InputDecoration(labelText: 'Buscar invitado'),
        onChanged: (v) => setState(() => _buscar = v.toLowerCase()),
      ),
      Expanded(
        child: ListView(
          children: [
            for (final i in widget.invitados.where(
              (i) => i.guest.name.toLowerCase().contains(_buscar),
            ))
              ListTile(
                title: Text(i.guest.name),
                subtitle: Text(
                  '${i.guest.seatsAssigned} lugares · ${i.guest.tableLabel == null ? "Sin mesa" : "Mesa ${i.guest.tableLabel}"}',
                ),
                onTap: () => widget.alElegir(i.guest),
              ),
          ],
        ),
      ),
    ],
  );
}
