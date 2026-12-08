import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import '../../features/panel/presentation/editor_fotos.dart';
import '../../features/portal/data/portal_providers.dart';
import 'fotos_opcion.dart';

class ExtrasCotizacion extends StatefulWidget {
  const ExtrasCotizacion({
    super.key,
    required this.base,
    required this.extras,
    required this.equipo,
    this.guardar,
    this.token,
  });

  final int? base;
  final List<ExtraEvento> extras;
  final bool equipo;
  final GuardarExtra? guardar;
  final String? token;

  @override
  State<ExtrasCotizacion> createState() => _ExtrasCotizacionState();
}

class _ExtrasCotizacionState extends State<ExtrasCotizacion> {
  bool _ocupado = false;

  Future<void> _guardar(
    UuidValue id,
    int rev,
    EstadoExtra accion,
    String nombre,
    String detalle,
    int? monto, [
    List<String>? fotos,
  ]) async {
    if (_ocupado) return;
    setState(() => _ocupado = true);
    try {
      await widget.guardar!(id, rev, accion, nombre, detalle, monto, fotos);
      if (mounted && accion == EstadoExtra.solicitado) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Solicitud enviada a tu planeador.')),
        );
      }
    } on Object catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is AetherException
                  ? e.message
                  : 'No se pudo guardar el extra. Revisa la propuesta e inténtalo de nuevo.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  Future<void> _editar([ExtraEvento? previo]) async {
    final equipo = widget.equipo;
    var servicio = previo?.service ?? '';
    var detalle = previo?.detail ?? '';
    var monto = equipo ? previo?.amount : previo?.budget;
    var fotos = [...?previo?.inspirationPhotos];
    var subiendo = false;
    var montoValido = !equipo || monto != null;
    final enviar = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, actualizar) => AlertDialog(
          title: Text(
            equipo
                ? 'Proponer extra'
                : previo == null
                ? 'Solicitar algo'
                : 'Pedir ajuste',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                if (widget.token != null)
                  EditorFotos(
                    iniciales: fotos,
                    inspiracion: true,
                    subirFoto: (foto) => subirInspiracion(widget.token!, foto),
                    alCambiar: (v) => fotos = v,
                    alSubir: (v) => actualizar(() => subiendo = v),
                  ),
                TextFormField(
                  initialValue: servicio,
                  readOnly: previo != null,
                  maxLength: 120,
                  decoration: const InputDecoration(labelText: 'Servicio'),
                  onChanged: (v) => actualizar(() => servicio = v),
                ),
                TextFormField(
                  initialValue: detalle,
                  maxLines: 3,
                  maxLength: 1500,
                  decoration: const InputDecoration(
                    labelText: 'Qué incluye y en qué cantidad',
                  ),
                  onChanged: (v) => actualizar(() => detalle = v),
                ),
                TextFormField(
                  initialValue: monto == null ? '' : dom.pesosEditables(monto!),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: equipo
                        ? 'Precio final con impuestos (MXN)'
                        : 'Tu presupuesto total (opcional, MXN)',
                  ),
                  onChanged: (v) => actualizar(() {
                    monto = dom.centavosDeTexto(v);
                    montoValido =
                        (!equipo && v.trim().isEmpty) || (monto ?? 0) > 0;
                  }),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed:
                  servicio.trim().isNotEmpty &&
                      detalle.trim().isNotEmpty &&
                      montoValido &&
                      !subiendo
                  ? () => Navigator.pop(ctx, true)
                  : null,
              child: const Text('Enviar'),
            ),
          ],
        ),
      ),
    );
    if (enviar != true || !mounted) return;
    await _guardar(
      previo?.id ?? const Uuid().v4obj(),
      previo?.revision ?? 0,
      equipo ? EstadoExtra.ofertado : EstadoExtra.solicitado,
      servicio,
      detalle,
      monto,
      fotos,
    );
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.base;
    final extrasAceptados = widget.extras
        .where((e) => e.status == EstadoExtra.aceptado)
        .fold(0, (suma, e) => suma + e.amount!);
    final editable = widget.guardar != null && !_ocupado;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (base != null)
          ListTile(
            title: Text(
              'Total confirmado · ${dom.formatoMxn(base + extrasAceptados)}',
            ),
            subtitle: Text('Cotización base · ${dom.formatoMxn(base)}'),
          ),
        if (editable && (!widget.equipo || base != null))
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _editar(),
              icon: const Icon(Icons.add),
              label: Text(widget.equipo ? 'Proponer extra' : 'Solicitar algo'),
            ),
          ),
        for (final e in widget.extras)
          Card(
            child: ExpansionTile(
              title: Text(e.service),
              subtitle: Text(switch (e.status) {
                EstadoExtra.solicitado => 'Pendiente del planeador',
                EstadoExtra.ofertado =>
                  'Pendiente del cliente · ${dom.formatoMxn(e.amount!)}',
                EstadoExtra.aceptado =>
                  'Aceptado · ${dom.formatoMxn(e.amount!)}',
                EstadoExtra.rechazado => 'Declinado',
              }),
              childrenPadding: const EdgeInsets.all(12),
              children: [
                if (e.inspirationPhotos?.isNotEmpty ?? false)
                  MiniaturaFotos(
                    fotos: e.inspirationPhotos!,
                    nombre: e.service,
                  ),
                if (e.budget != null)
                  Text(
                    'Presupuesto del cliente · ${dom.formatoMxn(e.budget!)}',
                  ),
                for (final mensaje in e.history)
                  ListTile(dense: true, title: Text(mensaje)),
                if (editable &&
                    (e.status == EstadoExtra.solicitado ||
                        e.status == EstadoExtra.ofertado))
                  Wrap(
                    spacing: 8,
                    children: [
                      if (!widget.equipo &&
                          e.status == EstadoExtra.ofertado &&
                          base == null)
                        const Text(
                          'Acepta primero tu cotización para confirmar el extra.',
                        ),
                      if (!widget.equipo &&
                          e.status == EstadoExtra.ofertado &&
                          base != null)
                        FilledButton(
                          onPressed: () => _guardar(
                            e.id!,
                            e.revision,
                            EstadoExtra.aceptado,
                            e.service,
                            e.detail,
                            null,
                          ),
                          child: Text(
                            'Aceptar por ${dom.formatoMxn(e.amount!)}',
                          ),
                        ),
                      OutlinedButton(
                        onPressed: () => _editar(e),
                        child: Text(
                          widget.equipo ? 'Preparar oferta' : 'Pedir ajuste',
                        ),
                      ),
                      TextButton(
                        onPressed: () => _guardar(
                          e.id!,
                          e.revision,
                          EstadoExtra.rechazado,
                          e.service,
                          e.detail,
                          null,
                        ),
                        child: const Text('Declinar'),
                      ),
                    ],
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
