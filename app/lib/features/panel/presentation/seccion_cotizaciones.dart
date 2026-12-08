import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/permisos.dart';
import '../../../shared/servidor.dart';
import '../../../shared/widgets/extras_cotizacion.dart';
import '../data/panel_providers.dart';
import 'aviso_cambios.dart';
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
    final base = datoSiCargo(cotizaciones)
        ?.where((d) => d.quote.status == EstadoCotizacion.aceptada)
        .map((d) => d.quote)
        .fold<Quote?>(
          null,
          (a, b) => a == null || b.version > a.version ? b : a,
        );
    final gestion = ref.read(gestionCotizacionesProvider);
    final puedeCotizar = ref.watch(yoProvider).asData?.value.puedeCotizar;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EncabezadoTarjeta(
              'Cotización',
              accion:
                  base == null &&
                      (datoSiCargo(cotizaciones)?.isNotEmpty ?? false)
                  ? TextButton.icon(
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
                      label: const Text('Ajustar'),
                    )
                  : null,
              secundarias: [
                // Productos, fijos y precios especiales de este evento.
                if (puedeCotizar ?? false)
                  TextButton.icon(
                    onPressed: () => context.go(
                      '/panel/eventos/${eventoId.uuid}/cotizacion',
                    ),
                    icon: const Icon(Icons.checklist_rtl),
                    label: const Text('Qué se cotiza'),
                  ),
                if ((datoSiCargo(cotizaciones)?.length ?? 0) >= 2)
                  TextButton.icon(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => DialogoComparar(
                        versiones: datoSiCargo(cotizaciones)!,
                      ),
                    ),
                    icon: const Icon(Icons.compare_arrows),
                    label: const Text('Comparar versiones'),
                  ),
              ],
            ),
            if (puedeCotizar ?? false) _CierreCotizacion(eventoId: eventoId),
            // Lo que propuso el cliente, para aprobar o rechazar aquí mismo.
            AvisoCambios(eventoId: eventoId),
            ref
                .watch(extrasEventoProvider(eventoId))
                .when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => TextButton(
                    onPressed: () =>
                        ref.invalidate(extrasEventoProvider(eventoId)),
                    child: const Text('Reintentar cargar extras'),
                  ),
                  data: (extras) => ExtrasCotizacion(
                    base: base?.total,
                    extras: extras,
                    equipo: true,
                    guardar: puedeCotizar != true
                        ? null
                        : (
                            id,
                            revision,
                            accion,
                            nombre,
                            detalle,
                            monto,
                            fotos,
                          ) async {
                            await client.cambios.cambiarExtra(
                              eventoId,
                              id,
                              revision,
                              accion,
                              nombre,
                              detalle,
                              monto,
                              fotos: fotos,
                            );
                            ref.invalidate(extrasEventoProvider(eventoId));
                          },
                  ),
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
                          ListTile(
                            // Cada versión se abre en su pantalla, con lo
                            // elegido, las fotos y sus acciones.
                            onTap: () => context.go(
                              '/panel/eventos/${eventoId.uuid}'
                              '/cotizaciones/${d.quote.id!.uuid}',
                            ),
                            title: Text(
                              'Versión ${d.quote.version} · '
                              '${etiquetaEstadoCotizacion(d.quote.status)}',
                            ),
                            subtitle: Text(
                              '${d.quote.guests} invitados · '
                              '${d.lines.length} '
                              '${d.lines.length == 1 ? 'producto' : 'productos'}'
                              ' · ${dom.formatoMxn(d.quote.total)}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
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

/// Cerrar la cotización: el cliente ya no la cambia ni manda propuestas (el
/// cotizador de su portal queda en solo lectura). Se puede reabrir. Usa la
/// fecha de cierre del módulo Cotizador.
class _CierreCotizacion extends ConsumerWidget {
  const _CierreCotizacion({required this.eventoId});

  final UuidValue eventoId;

  Future<void> _guardar(
    BuildContext context,
    WidgetRef ref,
    EventModule? m,
    DateTime? cierre,
    String exito,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(guardarModuloProvider)(
        eventoId,
        ModuloPortal.cotizador,
        m?.active ?? true,
        cierre,
      );
      mensajes.showSnackBar(SnackBar(content: Text(exito)));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el cambio.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modulos = ref.watch(modulosProvider(eventoId)).asData?.value;
    if (modulos == null) return const SizedBox.shrink();
    final m = modulos
        .where((x) => x.module == ModuloPortal.cotizador)
        .firstOrNull;
    final cierre = m?.closesAt;
    final cerrada = cierre != null && DateTime.now().toUtc().isAfter(cierre);
    final tema = Theme.of(context);

    if (cerrada) {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(8, 4, 8, 8),
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        decoration: BoxDecoration(
          color: tema.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(Icons.lock_outline, color: tema.colorScheme.primary),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Cotización cerrada: el cliente ya no la cambia ni manda '
                'propuestas.',
              ),
            ),
            TextButton(
              onPressed: () => _guardar(
                context,
                ref,
                m,
                null,
                'Cotización reabierta: el cliente ya puede cambiarla.',
              ),
              child: const Text('Reabrir'),
            ),
          ],
        ),
      );
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 4),
        child: TextButton.icon(
          onPressed: () async {
            if (!await confirmarAccion(
                  context,
                  titulo: '¿Cerrar la cotización?',
                  mensaje:
                      'El cliente la verá, pero ya no podrá cambiarla ni '
                      'mandar propuestas. La puedes reabrir cuando quieras.',
                  confirmar: 'Cerrar cotización',
                ) ||
                !context.mounted) {
              return;
            }
            // El cierre vale al terminar el día que se guarda: se guarda
            // ayer para que cierre en este momento.
            final ayer = DateTime.now().subtract(const Duration(days: 1));
            await _guardar(
              context,
              ref,
              m,
              DateTime.utc(ayer.year, ayer.month, ayer.day),
              'Cotización cerrada.',
            );
          },
          icon: const Icon(Icons.lock_outline),
          label: const Text('Cerrar cotización'),
        ),
      ),
    );
  }
}
