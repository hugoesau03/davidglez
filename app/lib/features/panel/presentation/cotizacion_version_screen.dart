import '../../../shared/widgets/personalizacion_cotizacion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/compartir_pdf.dart';
import '../data/panel_providers.dart';
import 'acciones_panel.dart';
import 'seccion_cotizaciones.dart' show etiquetaEstadoCotizacion;
import '../../../shared/widgets/aceptacion_cotizacion.dart';
import '../../../shared/widgets/linea_con_foto.dart';

/// P6 · Una versión de la cotización del evento: lo que se eligió, con sus
/// fotos, agrupado por categoría, los totales y lo que se puede hacer con
/// ella (PDF, WhatsApp, enviar, aceptar o rechazar).
class CotizacionVersionScreen extends ConsumerWidget {
  const CotizacionVersionScreen({
    super.key,
    required this.eventoId,
    required this.quoteId,
  });

  final UuidValue eventoId;
  final UuidValue quoteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cotizaciones = ref.watch(cotizacionesProvider(eventoId));
    final detalle = cotizaciones.asData?.value
        .where((d) => d.quote.id == quoteId)
        .firstOrNull;
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/eventos/${eventoId.uuid}'),
        ),
        title: Text(
          detalle == null ? 'Cotización' : 'Versión ${detalle.quote.version}',
        ),
        actions: const [AccionesPanel()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: cotizaciones.hasError && detalle == null
              ? Center(
                  child: EstadoError(
                    mensaje: 'No pudimos cargar la cotización.',
                    alReintentar: () =>
                        ref.invalidate(cotizacionesProvider(eventoId)),
                  ),
                )
              : !cotizaciones.hasValue
              ? const ListaEsqueleto(cantidad: 4, alto: 96)
              : detalle == null
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Esta versión ya no existe.'),
                  ),
                )
              : _Detalle(eventoId: eventoId, detalle: detalle),
        ),
      ),
    );
  }
}

class _Detalle extends ConsumerWidget {
  const _Detalle({required this.eventoId, required this.detalle});

  final UuidValue eventoId;
  final QuoteDetail detalle;

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
    String falla, {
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
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final q = detalle.quote;
    final gestion = ref.read(gestionCotizacionesProvider);
    // Por categoría, en el orden en que llegan las líneas.
    final porCategoria = <UuidValue, List<QuoteLine>>{};
    for (final l in detalle.lines) {
      porCategoria.putIfAbsent(l.categoryId, () => []).add(l);
    }
    final fotos = detalle.optionPhotos ?? const <String, List<String>>{};

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        PersonalizacionCotizacion(detalle: detalle),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        etiquetaEstadoCotizacion(q.status),
                        style: tema.textTheme.titleMedium,
                      ),
                    ),
                    Text(
                      dom.formatoMxn(q.total),
                      style: tema.textTheme.headlineSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${q.guests} invitados · '
                  '${dom.formatoFechaEvento(q.eventDate)}',
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                AceptacionCotizacion(estado: q.status),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => compartirPdfCotizacion(
                        planeador:
                            ref.read(marcaProvider).value?.name ?? 'Cotización',
                        tipoEvento: q.eventType,
                        fechaEvento: q.eventDate,
                        detalle: detalle,
                      ),
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text('PDF'),
                    ),
                    if (q.status == EstadoCotizacion.enviada ||
                        q.status == EstadoCotizacion.aceptada)
                      OutlinedButton.icon(
                        onPressed: () => _intentar(
                          context,
                          () => gestion.enviarPorWhatsApp(q.id!),
                          'No pudimos avisar por WhatsApp.',
                          exito: 'Aviso en la cola de WhatsApp',
                        ),
                        icon: const Icon(Icons.send),
                        label: const Text('Enviar por WhatsApp'),
                      ),
                    if (q.status == EstadoCotizacion.borrador)
                      FilledButton(
                        onPressed: () => _intentar(
                          context,
                          () => gestion.enviar(eventoId, q.id!),
                          'No pudimos enviar la cotización.',
                        ),
                        child: const Text('Enviar al cliente'),
                      ),
                    if (q.status == EstadoCotizacion.vencida ||
                        q.status == EstadoCotizacion.rechazada)
                      FilledButton(
                        onPressed: () => _intentar(
                          context,
                          () => gestion.reabrir(eventoId, q.id!),
                          'No pudimos reabrir la cotización.',
                          exito: 'Cotización reabierta',
                        ),
                        child: const Text('Reabrir cotización'),
                      ),
                    if (q.status == EstadoCotizacion.enviada) ...[
                      FilledButton(
                        onPressed: () => _intentar(
                          context,
                          () => gestion.resolver(eventoId, q.id!, true),
                          'No pudimos registrar la aceptación.',
                        ),
                        child: const Text('Marcar aceptada'),
                      ),
                      OutlinedButton(
                        onPressed: () => _intentar(
                          context,
                          () => gestion.resolver(eventoId, q.id!, false),
                          'No pudimos registrar el rechazo.',
                        ),
                        child: const Text('Marcar rechazada'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (detalle.lines.isEmpty)
          const EstadoVacio(
            icono: Icons.receipt_long_outlined,
            titulo: 'Sin productos',
            mensaje: 'Esta versión no tiene productos con precio.',
          ),
        for (final lineas in porCategoria.values) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
            child: Text(
              lineas.first.categoryName,
              style: tema.textTheme.titleLarge,
            ),
          ),
          for (final l in lineas)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LineaConFoto(
                linea: l,
                fotos: fotos[l.optionId.toString()] ?? const [],
              ),
            ),
        ],
        const SizedBox(height: 8),
        _Totales(q: q),
      ],
    );
  }
}

class _Totales extends StatelessWidget {
  const _Totales({required this.q});

  final Quote q;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    Widget fila(String texto, int monto, {bool fuerte = false}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              texto,
              style: fuerte ? tema.textTheme.titleMedium : null,
            ),
          ),
          Text(
            dom.formatoMxn(monto),
            style: fuerte ? tema.textTheme.titleMedium : null,
          ),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            fila('Subtotal', q.subtotal),
            for (final a in q.adjustments) fila(a.name, a.amount),
            fila(q.ivaIncluido ? 'IVA incluido' : 'IVA', q.iva),
            const Divider(),
            fila('Total', q.total, fuerte: true),
          ],
        ),
      ),
    );
  }
}
