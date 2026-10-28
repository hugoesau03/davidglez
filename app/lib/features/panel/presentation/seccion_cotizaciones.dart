import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/compartir_pdf.dart';
import '../data/panel_providers.dart';
import 'comparar_cotizaciones.dart';
import 'dialogo_ajustes.dart';

String etiquetaEstadoCotizacion(EstadoCotizacion e) => switch (e) {
  EstadoCotizacion.borrador => 'Borrador',
  EstadoCotizacion.enviada => 'Enviada',
  EstadoCotizacion.aceptada => 'Aceptada',
  EstadoCotizacion.rechazada => 'Rechazada',
  EstadoCotizacion.vencida => 'Vencida',
};

/// Versiones de la cotización del evento (P6): total, estado y acciones.
/// Las líneas ya enviadas conservan el precio de ese momento.
class SeccionCotizaciones extends ConsumerWidget {
  const SeccionCotizaciones({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
    String falla,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cotizaciones = ref.watch(cotizacionesProvider(eventoId));
    final gestion = ref.read(gestionCotizacionesProvider);
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text('Cotización', style: tema.textTheme.titleMedium),
              leading: (datoSiCargo(cotizaciones)?.isNotEmpty ?? false)
                  ? IconButton(
                      tooltip: 'Nueva versión con ajustes',
                      onPressed: () async {
                        final ajustes = await showDialog<List<AjusteManual>>(
                          context: context,
                          builder: (_) => const DialogoAjustes(),
                        );
                        if (ajustes == null || !context.mounted) return;
                        await _intentar(
                          context,
                          () =>
                              gestion.crearVersionConAjustes(eventoId, ajustes),
                          'No pudimos crear la versión.',
                        );
                      },
                      icon: const Icon(Icons.edit_note),
                    )
                  : null,
              trailing: (datoSiCargo(cotizaciones)?.length ?? 0) >= 2
                  ? TextButton.icon(
                      onPressed: () => showDialog<void>(
                        context: context,
                        builder: (_) => DialogoComparar(
                          versiones: datoSiCargo(cotizaciones)!,
                        ),
                      ),
                      icon: const Icon(Icons.compare_arrows),
                      label: const Text('Comparar'),
                    )
                  : null,
            ),
            cotizaciones.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar las cotizaciones.'),
                trailing: TextButton(
                  onPressed: () =>
                      ref.invalidate(cotizacionesProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => lista.isEmpty
                  ? const ListTile(title: Text('Aún no hay cotizaciones.'))
                  : Column(
                      children: [
                        for (final d in lista)
                          ExpansionTile(
                            title: Text(
                              'Versión ${d.quote.version} · '
                              '${etiquetaEstadoCotizacion(d.quote.status)}',
                            ),
                            subtitle: Text(
                              '${d.quote.guests} invitados · '
                              '${dom.formatoMxn(d.quote.total)}',
                            ),
                            childrenPadding: const EdgeInsets.fromLTRB(
                              16,
                              0,
                              16,
                              12,
                            ),
                            expandedCrossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              for (final l in d.lines)
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        l.quantity > 1
                                            ? '${l.optionName} × ${l.quantity}'
                                            : l.optionName,
                                      ),
                                    ),
                                    Text(dom.formatoMxn(l.amount)),
                                  ],
                                ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: () => compartirPdfCotizacion(
                                      planeador:
                                          ref.read(marcaProvider).value?.name ??
                                          'Cotización',
                                      tipoEvento: d.quote.eventType,
                                      fechaEvento: d.quote.eventDate,
                                      detalle: d,
                                    ),
                                    icon: const Icon(Icons.picture_as_pdf),
                                    label: const Text('PDF'),
                                  ),
                                  if (d.quote.status ==
                                          EstadoCotizacion.enviada ||
                                      d.quote.status ==
                                          EstadoCotizacion.aceptada)
                                    OutlinedButton.icon(
                                      onPressed: () => _intentar(
                                        context,
                                        () async {
                                          await gestion.enviarPorWhatsApp(
                                            d.quote.id!,
                                          );
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Aviso en la cola de WhatsApp',
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                        'No pudimos avisar por WhatsApp.',
                                      ),
                                      icon: const Icon(Icons.send),
                                      label: const Text('Enviar por WhatsApp'),
                                    ),
                                  if (d.quote.status ==
                                      EstadoCotizacion.borrador)
                                    FilledButton(
                                      onPressed: () => _intentar(
                                        context,
                                        () => gestion.enviar(
                                          eventoId,
                                          d.quote.id!,
                                        ),
                                        'No pudimos enviar la cotización.',
                                      ),
                                      child: const Text('Enviar al cliente'),
                                    ),
                                  if (d.quote.status ==
                                      EstadoCotizacion.enviada) ...[
                                    FilledButton(
                                      onPressed: () => _intentar(
                                        context,
                                        () => gestion.resolver(
                                          eventoId,
                                          d.quote.id!,
                                          true,
                                        ),
                                        'No pudimos registrar la aceptación.',
                                      ),
                                      child: const Text('Marcar aceptada'),
                                    ),
                                    OutlinedButton(
                                      onPressed: () => _intentar(
                                        context,
                                        () => gestion.resolver(
                                          eventoId,
                                          d.quote.id!,
                                          false,
                                        ),
                                        'No pudimos registrar el rechazo.',
                                      ),
                                      child: const Text('Marcar rechazada'),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
