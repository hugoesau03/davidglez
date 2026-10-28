import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/compartir_pdf.dart';
import '../../../shared/pdf_recibo.dart';
import '../../panel/presentation/agenda_screen.dart'
    show etiquetaConfirmacion, etiquetaTipoCita, horaTexto;
import '../../panel/presentation/etiquetas_evento.dart';
import '../../panel/presentation/seccion_programa.dart' show horaDeMinutos;
import '../data/portal_providers.dart';
import 'invitados_portal_screen.dart'
    show DatosInvitacion, InvitadosPortalContenido;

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

enum PestanaPortal { inicio, cotizacion, pagos, invitados, avisos, programa }

/// Pestañas que ve el cliente: Inicio siempre y solo los módulos que el
/// planeador dejó encendidos (CLAUDE.md sección 7).
List<PestanaPortal> pestanasDelPortal(PortalEvent e) => [
  PestanaPortal.inicio,
  if (moduloActivo(e, ModuloPortal.cotizador) &&
      (e.quoteFormId != null || e.quote != null))
    PestanaPortal.cotizacion,
  if (moduloActivo(e, ModuloPortal.pagos)) PestanaPortal.pagos,
  if (moduloActivo(e, ModuloPortal.invitados)) PestanaPortal.invitados,
  if (moduloActivo(e, ModuloPortal.avisos)) PestanaPortal.avisos,
  if (moduloActivo(e, ModuloPortal.programa)) PestanaPortal.programa,
];

String etiquetaPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => 'Inicio',
  PestanaPortal.cotizacion => 'Cotización',
  PestanaPortal.pagos => 'Pagos',
  PestanaPortal.invitados => 'Invitados',
  PestanaPortal.avisos => 'Avisos',
  PestanaPortal.programa => 'Programa',
};

IconData iconoPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => Icons.home_outlined,
  PestanaPortal.cotizacion => Icons.request_quote_outlined,
  PestanaPortal.pagos => Icons.payments_outlined,
  PestanaPortal.invitados => Icons.groups_outlined,
  PestanaPortal.avisos => Icons.notifications_outlined,
  PestanaPortal.programa => Icons.schedule_outlined,
};

/// Totales del plan de pagos del cliente (centavos).
({int total, int pagado, int saldo}) totalesDePagos(List<PortalPago> pagos) {
  final total = pagos.fold<int>(0, (s, p) => s + p.amount);
  final pagado = pagos
      .where((p) => p.paid)
      .fold<int>(0, (s, p) => s + p.amount);
  return (total: total, pagado: pagado, saldo: total - pagado);
}

/// Portal del cliente: entra con el link que comparte su planeador, sin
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

class _Portal extends ConsumerStatefulWidget {
  const _Portal({required this.token, required this.evento, required this.hoy});

  final String token;
  final PortalEvent evento;
  final DateTime hoy;

  @override
  ConsumerState<_Portal> createState() => _PortalState();
}

class _PortalState extends ConsumerState<_Portal> {
  PestanaPortal _actual = PestanaPortal.inicio;

  Future<void> _elegir(PestanaPortal p) async {
    setState(() => _actual = p);
    if (p == PestanaPortal.avisos &&
        widget.evento.announcements.any((a) => a.unread)) {
      try {
        await ref.read(marcarAvisosLeidosProvider)(widget.token);
      } on Object {
        // Marcar como leído es secundario: si falla, no se le dice al cliente.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.evento;
    final pestanas = pestanasDelPortal(e);
    final actual = pestanas.contains(_actual) ? _actual : PestanaPortal.inicio;
    final sinLeer = e.announcements.where((a) => a.unread).length;
    return Scaffold(
      appBar: AppBar(
        title: Text(e.tenantName),
        actions: [
          IconButton(
            tooltip: 'Salir',
            icon: const Icon(Icons.logout),
            // El cliente no tiene sesión: salir es dejar el link del portal.
            onPressed: () => context.go('/login'),
          ),
        ],
      ),
      bottomNavigationBar: pestanas.length < 2
          ? null
          : NavigationBar(
              selectedIndex: pestanas.indexOf(actual),
              onDestinationSelected: (i) => _elegir(pestanas[i]),
              destinations: [
                for (final p in pestanas)
                  NavigationDestination(
                    icon: p == PestanaPortal.avisos && sinLeer > 0
                        ? Badge(
                            label: Text('$sinLeer'),
                            child: Icon(iconoPestana(p)),
                          )
                        : Icon(iconoPestana(p)),
                    label: etiquetaPestana(p),
                  ),
              ],
            ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _Portada(evento: e, hoy: widget.hoy),
              const SizedBox(height: 16),
              switch (actual) {
                PestanaPortal.inicio => _Inicio(
                  token: widget.token,
                  evento: e,
                  alIr: _elegir,
                ),
                PestanaPortal.cotizacion => _Cotizacion(
                  token: widget.token,
                  evento: e,
                ),
                PestanaPortal.pagos => _Pagos(evento: e),
                PestanaPortal.invitados => InvitadosPortalContenido(
                  token: widget.token,
                  cupo: e.guestsQuota,
                  invitacion: DatosInvitacion(
                    mensaje: e.inviteMessage,
                    vestimenta: e.inviteDressCode,
                    regalos: e.inviteGiftLinks,
                  ),
                  soloLectura: moduloSoloLectura(e, ModuloPortal.invitados),
                ),
                PestanaPortal.avisos => _Avisos(evento: e),
                PestanaPortal.programa => _Programa(evento: e),
              },
            ],
          ),
        ),
      ),
    );
  }
}

/// Portada: nombre del evento, fecha, lugar, días que faltan y barra de pagado.
class _Portada extends StatelessWidget {
  const _Portada({required this.evento, required this.hoy});

  final PortalEvent evento;
  final DateTime hoy;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final pagos = totalesDePagos(evento.payments);
    return Card(
      color: tema.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              etiquetaTipoEvento(evento.eventType),
              style: tema.textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              '${dom.formatoFechaEvento(evento.date)}'
              '${evento.place == null ? '' : ' · ${evento.place}'}',
            ),
            const SizedBox(height: 4),
            Text(
              dom.textoDiasParaEvento(dom.diasParaEvento(evento.date, hoy)),
              style: tema.textTheme.titleMedium,
            ),
            if (pagos.total > 0) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(value: pagos.pagado / pagos.total),
              const SizedBox(height: 4),
              Text(
                'Pagado ${dom.formatoMxn(pagos.pagado)} de '
                '${dom.formatoMxn(pagos.total)}',
                style: tema.textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// C1 · Inicio: lo que necesita atención y el resumen del evento.
class _Inicio extends ConsumerWidget {
  const _Inicio({
    required this.token,
    required this.evento,
    required this.alIr,
  });

  final String token;
  final PortalEvent evento;
  final ValueChanged<PestanaPortal> alIr;

  Future<void> _responderCita(
    BuildContext context,
    WidgetRef ref,
    PortalCita c,
    bool confirma,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(responderCitaProvider)(token, c.id, confirma);
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            confirma
                ? 'Cita confirmada. ¡Te esperamos!'
                : 'Avisamos a tu planeador que necesitas reagendar.',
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
    final cita = evento.nextAppointment;
    final pendientes = [
      for (final t in evento.tasks)
        if (!t.done) t,
    ];
    final aviso = evento.announcements.firstOrNull;
    final cotizacion = evento.quote;
    final categorias = {
      for (final l in cotizacion?.lines ?? const <QuoteLine>[]) l.categoryName,
    };
    final whatsapp = evento.contactWhatsapp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cita != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tu próxima cita', style: tema.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    '${etiquetaTipoCita(cita.type)} · ${cita.title}\n'
                    '${dom.formatoFechaEvento(dom.fechaParaServidor(cita.startsAt.toLocal()))}'
                    ' a las ${horaTexto(cita.startsAt.toLocal())}'
                    '${cita.place == null ? '' : ' · ${cita.place}'}',
                  ),
                  const SizedBox(height: 4),
                  Text(
                    etiquetaConfirmacion(cita.confirmation),
                    style: tema.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (cita.confirmation != ConfirmacionCita.confirmada)
                        FilledButton(
                          onPressed: () =>
                              _responderCita(context, ref, cita, true),
                          child: const Text('Confirmar cita'),
                        ),
                      if (cita.confirmation != ConfirmacionCita.reagendar)
                        OutlinedButton(
                          onPressed: () =>
                              _responderCita(context, ref, cita, false),
                          child: const Text('Reagendar'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        if (pendientes.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Pendientes', style: tema.textTheme.titleMedium),
          Card(
            child: Column(
              children: [
                for (final t in pendientes)
                  ListTile(
                    leading: const Icon(Icons.radio_button_unchecked),
                    title: Text(t.title),
                    subtitle: t.dueDate == null
                        ? null
                        : Text('Para el ${dom.formatoFechaEvento(t.dueDate!)}'),
                  ),
              ],
            ),
          ),
        ],
        if (aviso != null) ...[
          const SizedBox(height: 16),
          Text('Último aviso', style: tema.textTheme.titleMedium),
          Card(
            child: ListTile(
              onTap: pestanasDelPortal(evento).contains(PestanaPortal.avisos)
                  ? () => alIr(PestanaPortal.avisos)
                  : null,
              title: Text(aviso.title),
              subtitle: Text(aviso.body, maxLines: 2),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Text('Resumen de tu evento', style: tema.textTheme.titleMedium),
        Card(
          child: Column(
            children: [
              if (categorias.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.category_outlined),
                  title: Text(categorias.join(' · ')),
                ),
              if (cotizacion != null)
                ListTile(
                  leading: const Icon(Icons.request_quote_outlined),
                  title: Text(
                    'Total ${dom.formatoMxn(cotizacion.quote.total)}',
                  ),
                  subtitle: Text('${cotizacion.quote.guests} invitados'),
                ),
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: Text(etiquetaEstadoEvento(evento.status)),
              ),
            ],
          ),
        ),
        if (whatsapp != null && whatsapp.isNotEmpty) ...[
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => ref.read(abrirUrlProvider)(
              dom.enlaceWhatsapp(
                telefono: whatsapp,
                mensaje: 'Hola, soy cliente de ${evento.tenantName}.',
              ),
            ),
            icon: const Icon(Icons.chat_outlined),
            label: const Text('Escribir a mi planeador'),
          ),
        ],
      ],
    );
  }
}

/// C2 · lo del cotizador: propuesta en revisión, cotización vigente y accesos.
class _Cotizacion extends ConsumerWidget {
  const _Cotizacion({required this.token, required this.evento});

  final String token;
  final PortalEvent evento;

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (evento.pendingChange != null)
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
        if (evento.quoteFormId != null &&
            !moduloSoloLectura(evento, ModuloPortal.cotizador)) ...[
          const SizedBox(height: 8),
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
        if (cotizacion != null) ...[
          const SizedBox(height: 8),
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
                          onPressed: () =>
                              _responder(context, ref, cotizacion.id!, true),
                          child: const Text('Aceptar cotización'),
                        ),
                        OutlinedButton(
                          onPressed: () =>
                              _responder(context, ref, cotizacion.id!, false),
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
    );
  }
}

/// C3 · Pagos: total, pagado, saldo y el plan.
class _Pagos extends StatelessWidget {
  const _Pagos({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final t = totalesDePagos(evento.payments);
    if (evento.payments.isEmpty) {
      final anticipo = evento.depositHint;
      return Card(
        child: ListTile(
          leading: const Icon(Icons.payments_outlined),
          title: const Text(
            'Tu plan de pagos aparece cuando confirmes tu evento.',
          ),
          subtitle: anticipo == null
              ? null
              : Text('Tu anticipo será de ${dom.formatoMxn(anticipo)}.'),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: ListTile(
            title: Text('Total ${dom.formatoMxn(t.total)}'),
            subtitle: Text(
              'Pagado ${dom.formatoMxn(t.pagado)} · Saldo ${dom.formatoMxn(t.saldo)}',
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Mis pagos', style: tema.textTheme.titleMedium),
        Card(
          child: Column(
            children: [
              for (final p in evento.payments)
                ListTile(
                  leading: Icon(p.paid ? Icons.check_circle : Icons.schedule),
                  title: Text(p.concept),
                  subtitle: Text(
                    p.paid
                        ? 'Pagado'
                        : 'Vence el ${dom.formatoFechaEvento(p.dueDate)}',
                  ),
                  trailing: p.paid
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(dom.formatoMxn(p.amount)),
                            IconButton(
                              tooltip: 'Descargar recibo',
                              onPressed: () => compartirPdfRecibo(
                                planeador: evento.tenantName,
                                concepto: p.concept,
                                monto: p.amount,
                                fechaPago: p.paidAt?.toLocal() ?? p.dueDate,
                                tipoEvento: etiquetaTipoEvento(
                                  evento.eventType,
                                ),
                                fechaEvento: evento.date,
                                metodo: p.method,
                                colorPrimario: colorDeMarca(
                                  evento.primaryColor,
                                )?.toARGB32(),
                              ),
                              icon: const Icon(Icons.receipt_long_outlined),
                            ),
                          ],
                        )
                      : Text(dom.formatoMxn(p.amount)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// C5 · Avisos, del más nuevo al más viejo; los no leídos resaltados.
class _Avisos extends StatelessWidget {
  const _Avisos({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    if (evento.announcements.isEmpty) {
      return const Card(child: ListTile(title: Text('Aún no tienes avisos.')));
    }
    return Column(
      children: [
        for (final a in evento.announcements)
          Card(
            color: a.unread ? tema.colorScheme.secondaryContainer : null,
            child: ListTile(
              title: Text(a.title),
              subtitle: Text(
                '${a.body}\n${dom.formatoFechaEvento(dom.fechaParaServidor(a.createdAt.toLocal()))}',
              ),
              isThreeLine: true,
              trailing: a.unread ? const Icon(Icons.fiber_new) : null,
            ),
          ),
      ],
    );
  }
}

/// C7 · Programa del día, solo para consultar.
class _Programa extends StatelessWidget {
  const _Programa({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    if (evento.program.isEmpty) {
      return const Card(
        child: ListTile(
          title: Text('Tu planeador aún no arma el programa del día.'),
        ),
      );
    }
    return Card(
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
    );
  }
}
