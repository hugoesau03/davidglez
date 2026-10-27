import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/etiquetas_evento.dart';
import '../../../shared/compartir_pdf.dart';
import '../../panel/presentation/seccion_programa.dart' show horaDeMinutos;
import '../data/portal_providers.dart';

/// Color "#RRGGBB" de la marca del planeador; nulo si no es válido.
Color? colorDeMarca(String? hex) {
  if (hex == null) return null;
  final limpio = hex.trim().replaceFirst('#', '');
  if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(limpio)) return null;
  return Color(0xFF000000 | int.parse(limpio, radix: 16));
}

/// ¿El módulo está encendido en el portal? Sin información, sí.
bool moduloActivo(PortalEvent e, ModuloPortal m) =>
    e.modules.where((x) => x.module == m).firstOrNull?.active ?? true;

/// ¿El módulo cerró y el cliente solo puede mirarlo?
bool moduloSoloLectura(PortalEvent e, ModuloPortal m) =>
    e.modules.where((x) => x.module == m).firstOrNull?.readOnly ?? false;

/// Portal del cliente: entra con el link que le comparte su planeador, sin
/// cuenta ni contraseña (ver CLAUDE.md sección 1, regla 6).
class PortalScreen extends ConsumerWidget {
  const PortalScreen({super.key, required this.token, this.hoy});

  final String token;

  /// Solo para pruebas: fecha de "hoy".
  final DateTime? hoy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final evento = ref.watch(portalEventoProvider(token));
    return evento.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              e is AetherException
                  ? e.message
                  : 'No pudimos cargar tu evento. Intenta de nuevo.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      data: (e) => Theme(
        data: temaAether(
          brillo: Theme.of(context).brightness,
          familiaFuente: null,
          paleta: PaletaMarca(
            primario:
                colorDeMarca(e.primaryColor) ?? const PaletaMarca().primario,
            acento:
                colorDeMarca(e.secondaryColor) ?? const PaletaMarca().acento,
          ),
        ),
        child: _Portal(token: token, evento: e, hoy: hoy ?? DateTime.now()),
      ),
    );
  }
}

class _Portal extends ConsumerWidget {
  const _Portal({required this.token, required this.evento, required this.hoy});

  final String token;
  final PortalEvent evento;
  final DateTime hoy;

  Future<void> _responder(
    BuildContext context,
    WidgetRef ref,
    UuidValue quoteId,
    bool acepta,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(responderCotizacionProvider)(token, quoteId, acepta);
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            acepta
                ? '¡Gracias! Aceptaste tu cotización.'
                : 'Cotización rechazada.',
          ),
        ),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos enviar tu respuesta.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final cotizacion = evento.quote?.quote;
    return Scaffold(
      appBar: AppBar(title: Text(evento.tenantName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                etiquetaTipoEvento(evento.eventType),
                style: tema.textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                dom.textoDiasParaEvento(dom.diasParaEvento(evento.date, hoy)),
                style: tema.textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.event),
                      title: Text(dom.formatoFechaEvento(evento.date)),
                    ),
                    if (evento.place != null)
                      ListTile(
                        leading: const Icon(Icons.place),
                        title: Text(evento.place!),
                      ),
                    ListTile(
                      leading: const Icon(Icons.flag),
                      title: Text(etiquetaEstadoEvento(evento.status)),
                    ),
                  ],
                ),
              ),
              if (evento.pendingChange != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.hourglass_top),
                    title: const Text('Tu cotización está en revisión'),
                    subtitle: Text(evento.pendingChange!.description),
                    trailing: Text(
                      dom.formatoMxn(evento.pendingChange!.total),
                      style: tema.textTheme.titleMedium,
                    ),
                  ),
                ),
              ],
              if (evento.quoteFormId != null &&
                  moduloActivo(evento, ModuloPortal.cotizador) &&
                  !moduloSoloLectura(evento, ModuloPortal.cotizador)) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => context.go('/mi-evento/$token/cotizar'),
                  icon: const Icon(Icons.request_quote),
                  label: Text(
                    cotizacion == null
                        ? 'Armar mi cotización'
                        : 'Ajustar mi cotización',
                  ),
                ),
              ],
              if (moduloActivo(evento, ModuloPortal.invitados)) ...[
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => context.go('/mi-evento/$token/invitados'),
                  icon: const Icon(Icons.groups),
                  label: const Text('Mis invitados'),
                ),
              ],
              if (evento.payments.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Mis pagos', style: tema.textTheme.titleMedium),
                Card(
                  child: Column(
                    children: [
                      for (final p in evento.payments)
                        ListTile(
                          leading: Icon(
                            p.paid ? Icons.check_circle : Icons.schedule,
                          ),
                          title: Text(p.concept),
                          subtitle: Text(
                            p.paid
                                ? 'Pagado'
                                : 'Vence el ${dom.formatoFechaEvento(p.dueDate)}',
                          ),
                          trailing: Text(dom.formatoMxn(p.amount)),
                        ),
                    ],
                  ),
                ),
              ],
              if (evento.program.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Programa del día', style: tema.textTheme.titleMedium),
                Card(
                  child: Column(
                    children: [
                      for (final p in evento.program)
                        ListTile(
                          leading: Text(horaDeMinutos(p.minuteOfDay)),
                          title: Text(p.title),
                          subtitle: p.notes == null ? null : Text(p.notes!),
                        ),
                    ],
                  ),
                ),
              ],
              if (evento.tasks.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Pendientes', style: tema.textTheme.titleMedium),
                Card(
                  child: Column(
                    children: [
                      for (final t in evento.tasks)
                        ListTile(
                          leading: Icon(
                            t.done
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                          ),
                          title: Text(t.title),
                          subtitle: t.dueDate == null
                              ? null
                              : Text(
                                  'Para el ${dom.formatoFechaEvento(t.dueDate!)}',
                                ),
                        ),
                    ],
                  ),
                ),
              ],
              if (evento.announcements.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Avisos', style: tema.textTheme.titleMedium),
                for (final a in evento.announcements)
                  Card(
                    child: ListTile(
                      title: Text(a.title),
                      subtitle: Text(a.body),
                    ),
                  ),
              ],
              if (cotizacion != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.request_quote),
                        title: const Text('Tu cotización'),
                        subtitle: Text(
                          cotizacion.status == EstadoCotizacion.aceptada
                              ? 'Versión ${cotizacion.version} · Aceptada'
                              : 'Versión ${cotizacion.version}',
                        ),
                        trailing: Text(
                          dom.formatoMxn(cotizacion.total),
                          style: tema.textTheme.titleMedium,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: () => compartirPdfCotizacion(
                              planeador: evento.tenantName,
                              tipoEvento: evento.eventType,
                              fechaEvento: evento.date,
                              detalle: evento.quote!,
                              colorPrimario: colorDeMarca(
                                evento.primaryColor,
                              )?.toARGB32(),
                            ),
                            icon: const Icon(Icons.picture_as_pdf),
                            label: const Text('Descargar PDF'),
                          ),
                        ),
                      ),
                      if (cotizacion.status == EstadoCotizacion.enviada &&
                          !moduloSoloLectura(evento, ModuloPortal.cotizador))
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: Wrap(
                            spacing: 8,
                            children: [
                              FilledButton(
                                onPressed: () => _responder(
                                  context,
                                  ref,
                                  cotizacion.id!,
                                  true,
                                ),
                                child: const Text('Aceptar cotización'),
                              ),
                              OutlinedButton(
                                onPressed: () => _responder(
                                  context,
                                  ref,
                                  cotizacion.id!,
                                  false,
                                ),
                                child: const Text('Rechazar'),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
