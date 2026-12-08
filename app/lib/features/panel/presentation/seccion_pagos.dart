import 'dart:typed_data';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../../../shared/pdf_recibo.dart';
import '../../../shared/widgets/acciones_recibo.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

const _metodos = ['efectivo', 'transferencia', 'tarjeta', 'cheque'];

/// Plan de pagos del evento (P7). Solo lo ve el admin.
class SeccionPagos extends ConsumerWidget {
  const SeccionPagos({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<bool> _intentar(
    BuildContext context,
    Future<void> Function() accion,
    String falla,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
      return true;
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
    return false;
  }

  Future<Uint8List> _recibo(WidgetRef ref, EventPayment p) async {
    final evento = datoSiCargo(ref.read(eventoDetalleProvider(eventoId)));
    final marca = await ref
        .read(marcaPanelProvider.future)
        .then<MarcaTenant?>((valor) => valor, onError: (Object _) => null);
    final color = dom.colorHexAEntero(marca?.primaryColor);
    return generarPdfRecibo(
      planeador: marca?.name ?? 'Recibo',
      logoUrl: marca?.logoUrl,
      logoOnLightUrl: marca?.logoOnLightUrl,
      colorPrimario: color == null ? null : 0xFF000000 | color,
      concepto: p.concept,
      monto: p.amount,
      fechaPago: p.paidAt?.toLocal() ?? p.dueDate,
      tipoEvento: etiquetaTipoEvento(evento?.type ?? ''),
      fechaEvento: evento?.date ?? p.dueDate,
      metodo: p.method,
      cliente: evento?.clientName,
      folio: p.id?.uuid.substring(0, 8).toUpperCase(),
    );
  }

  Future<void> _agregar(BuildContext context, WidgetRef ref) async {
    final datos = await showDialog<(String, int, DateTime)>(
      context: context,
      builder: (_) => const _DialogoPago(),
    );
    if (datos == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref
          .read(gestionPagosProvider)
          .agregar(eventoId, datos.$1, datos.$2, datos.$3),
      'No pudimos agregar el pago.',
    );
  }

  Future<void> _cobrar(
    BuildContext context,
    WidgetRef ref,
    EventPayment pago,
  ) async {
    final metodo = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text('¿Cómo pagó? ${dom.formatoMxn(pago.amount)}'),
        children: [
          for (final m in _metodos)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, m),
              child: Text(m),
            ),
        ],
      ),
    );
    if (metodo == null || !context.mounted) return;
    final primero =
        (datoSiCargo(ref.read(pagosProvider(eventoId)))?.paid ?? 0) == 0;
    final registrado = await _intentar(
      context,
      () =>
          ref.read(gestionPagosProvider).registrar(eventoId, pago.id!, metodo),
      'No pudimos registrar el pago.',
    );
    if (!registrado || !primero || !context.mounted) return;
    // El primer pago confirma el evento si aún no lo está (CLAUDE.md §5).
    final estado = datoSiCargo(
      ref.read(eventoDetalleProvider(eventoId)),
    )?.status;
    if (estado != EstadoEvento.prospecto && estado != EstadoEvento.cotizado) {
      return;
    }
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => DialogoAether(
        titulo: const Text('¿Confirmar el evento?'),
        contenido: [
          const Text(
            'Con el primer pago registrado se aparta la fecha y se reserva el '
            'inventario.',
          ),
        ],
        acciones: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Todavía no'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    if (confirmar != true || !context.mounted) return;
    await _intentar(context, () async {
      // Un prospecto pasa primero por Cotizado (CLAUDE.md sección 5).
      if (estado == EstadoEvento.prospecto) {
        await ref.read(cambiarEtapaProvider)(
          eventoId,
          EstadoEvento.cotizado,
          null,
        );
      }
      await ref.read(cambiarEtapaProvider)(
        eventoId,
        EstadoEvento.confirmado,
        null,
      );
    }, 'No pudimos confirmar el evento.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pagos = ref.watch(pagosProvider(eventoId));
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text('Pagos', style: tema.textTheme.titleMedium),
              trailing: TextButton.icon(
                onPressed: () => _agregar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Agregar'),
              ),
            ),
            pagos.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los pagos.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(pagosProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (r) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (r.payments.isEmpty)
                    ListTile(
                      title: const Text('Aún no hay plan de pagos.'),
                      trailing: TextButton(
                        onPressed: () => _intentar(
                          context,
                          () => ref
                              .read(gestionPagosProvider)
                              .generarPlanBase(eventoId),
                          'No pudimos generar el plan.',
                        ),
                        child: const Text('Generar plan base'),
                      ),
                    )
                  else ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 4,
                        children: [
                          Text('Pagado ${dom.formatoMxn(r.paid)}'),
                          Text('Pendiente ${dom.formatoMxn(r.pending)}'),
                          if (r.overdue > 0)
                            Text(
                              'Vencido ${dom.formatoMxn(r.overdue)}',
                              style: TextStyle(color: tema.colorScheme.error),
                            ),
                        ],
                      ),
                    ),
                    for (final p in r.payments)
                      ListTile(
                        leading: Icon(
                          p.status == EstadoPago.pagado
                              ? Icons.check_circle
                              : Icons.schedule,
                        ),
                        title: Text(
                          '${p.concept} · ${dom.formatoMxn(p.amount)}',
                        ),
                        subtitle: Text(
                          p.status == EstadoPago.pagado
                              ? 'Pagado${p.method == null ? '' : ' (${p.method})'}'
                              : 'Vence el ${dom.formatoFechaEvento(p.dueDate)}',
                        ),
                        trailing: p.status == EstadoPago.pagado
                            ? AccionesRecibo(
                                concepto: p.concept,
                                generarPdf: () => _recibo(ref, p),
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextButton(
                                    onPressed: () => _cobrar(context, ref, p),
                                    child: const Text('Registrar pago'),
                                  ),
                                  IconButton(
                                    tooltip: 'Enviar recordatorio',
                                    onPressed: () => _intentar(
                                      context,
                                      () async {
                                        await ref
                                            .read(gestionPagosProvider)
                                            .enviarRecordatorio(p.id!);
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Recordatorio en la cola de WhatsApp',
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      'No pudimos enviar el recordatorio.',
                                    ),
                                    icon: const Icon(Icons.notifications_none),
                                  ),
                                  IconButton(
                                    tooltip: 'Eliminar pago',
                                    onPressed: () async {
                                      if (!await confirmarAccion(
                                            context,
                                            titulo:
                                                '¿Eliminar el pago "${p.concept}"?',
                                            mensaje:
                                                'Se quitará del plan de pagos que ve el cliente.',
                                            confirmar: 'Eliminar',
                                            destructiva: true,
                                          ) ||
                                          !context.mounted) {
                                        return;
                                      }
                                      await _intentar(
                                        context,
                                        () => ref
                                            .read(gestionPagosProvider)
                                            .eliminar(eventoId, p.id!),
                                        'No pudimos eliminar el pago.',
                                      );
                                    },
                                    icon: const Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogoPago extends StatefulWidget {
  const _DialogoPago();

  @override
  State<_DialogoPago> createState() => _DialogoPagoState();
}

class _DialogoPagoState extends State<_DialogoPago> {
  final _concepto = TextEditingController();
  final _monto = TextEditingController();
  DateTime? _vence;

  @override
  void dispose() {
    _concepto.dispose();
    _monto.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _vence ?? hoy,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 5),
    );
    if (elegida != null) setState(() => _vence = elegida);
  }

  @override
  Widget build(BuildContext context) {
    final centavos = dom.centavosDeTexto(_monto.text);
    final valido =
        _concepto.text.trim().isNotEmpty &&
        centavos != null &&
        centavos > 0 &&
        _vence != null;
    return DialogoAether(
      titulo: const Text('Nuevo pago'),
      contenido: [
        TextField(
          controller: _concepto,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Concepto'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _monto,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Monto (MXN)'),
          onChanged: (_) => setState(() {}),
        ),
        OutlinedButton.icon(
          onPressed: _elegirFecha,
          icon: const Icon(Icons.calendar_today),
          label: Text(
            _vence == null
                ? 'Fecha límite'
                : dom.formatoFechaEvento(dom.fechaParaServidor(_vence!)),
          ),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(context, (
                  _concepto.text.trim(),
                  centavos,
                  dom.fechaParaServidor(_vence!),
                ))
              : null,
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}
