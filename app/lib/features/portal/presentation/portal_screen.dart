import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/compartir_pdf.dart';
import '../../../shared/pdf_recibo.dart';
import '../../panel/presentation/agenda_screen.dart'
    show etiquetaTipoCita, horaTexto;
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

enum PestanaPortal { inicio, cotizacion, pagos, invitados, avisos }

/// Pestañas que ve el cliente: Inicio siempre y solo los módulos que el
/// planeador dejó encendidos (CLAUDE.md sección 7). Máximo cinco para que
/// quepan a 390 px; el programa del día vive dentro de Inicio.
List<PestanaPortal> pestanasDelPortal(PortalEvent e) => [
  PestanaPortal.inicio,
  if (moduloActivo(e, ModuloPortal.cotizador) &&
      (e.quoteFormId != null || e.quote != null))
    PestanaPortal.cotizacion,
  if (moduloActivo(e, ModuloPortal.pagos)) PestanaPortal.pagos,
  if (moduloActivo(e, ModuloPortal.invitados)) PestanaPortal.invitados,
  if (moduloActivo(e, ModuloPortal.avisos)) PestanaPortal.avisos,
];

String etiquetaPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => 'Inicio',
  PestanaPortal.cotizacion => 'Cotización',
  PestanaPortal.pagos => 'Pagos',
  PestanaPortal.invitados => 'Invitados',
  PestanaPortal.avisos => 'Avisos',
};

IconData iconoPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => Icons.home_outlined,
  PestanaPortal.cotizacion => Icons.request_quote_outlined,
  PestanaPortal.pagos => Icons.payments_outlined,
  PestanaPortal.invitados => Icons.groups_outlined,
  PestanaPortal.avisos => Icons.notifications_outlined,
};

/// Estado de la cita dicho para el cliente (el panel habla de WhatsApp).
String estadoCitaCliente(ConfirmacionCita c) => switch (c) {
  ConfirmacionCita.confirmada => 'Ya confirmaste esta cita.',
  ConfirmacionCita.reagendar =>
    'Pediste reagendar. Tu planeador te propondrá otra fecha.',
  _ => '¿Puedes asistir? Confírmanos con un toque.',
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
          familiaFuente: fuenteDelTema(context),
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
            // El cliente no tiene sesión: salir es dejar el link del portal,
            // así que se avisa que para volver necesita ese link.
            onPressed: () async {
              final salir = await confirmarAccion(
                context,
                titulo: '¿Salir de tu portal?',
                mensaje:
                    'Para volver a entrar necesitarás el link que te '
                    'compartió ${e.tenantName}.',
                confirmar: 'Salir',
              );
              if (salir && context.mounted) context.go('/login');
            },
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
              // La portada solo en Inicio; en las demás pestañas, su título
              // para que el cliente sepa dónde está sin repetir la portada.
              if (actual == PestanaPortal.inicio)
                _Portada(evento: e, hoy: widget.hoy)
              else
                TituloSeccion(etiquetaPestana(actual), primero: true),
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
        padding: const EdgeInsets.all(20),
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
            const SizedBox(height: 12),
            Text(
              dom.textoDiasParaEvento(dom.diasParaEvento(evento.date, hoy)),
              style: tema.textTheme.titleLarge,
            ),
            if (pagos.total > 0) ...[
              const SizedBox(height: 16),
              _BarraPagado(pagado: pagos.pagado, total: pagos.total),
            ],
          ],
        ),
      ),
    );
  }
}

/// Barra de avance de pagos con su texto; el lector de pantalla lee el texto.
class _BarraPagado extends StatelessWidget {
  const _BarraPagado({required this.pagado, required this.total});

  final int pagado;
  final int total;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : pagado / total,
            minHeight: 8,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text('Pagado ${dom.formatoMxn(pagado)} de ${dom.formatoMxn(total)}'),
    ],
  );
}

/// C1 · Inicio: primero lo que necesita al cliente (cita, pendientes, avisos)
/// y después el resumen, el programa y el contacto.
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
      mensajes.showSnackBar(const SnackBar(content: Text(_sinConexion)));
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
    final hechos = evento.tasks.length - pendientes.length;
    final aviso = evento.announcements.firstOrNull;
    final cotizacion = evento.quote;
    final categorias = {
      for (final l in cotizacion?.lines ?? const <QuoteLine>[]) l.categoryName,
    };
    final whatsapp = evento.contactWhatsapp;
    final pestanas = pestanasDelPortal(evento);
    final verPrograma =
        moduloActivo(evento, ModuloPortal.programa) &&
        evento.program.isNotEmpty;
    final puedeConfirmar =
        cita != null && cita.confirmation != ConfirmacionCita.confirmada;
    final puedeReagendar =
        cita != null && cita.confirmation != ConfirmacionCita.reagendar;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (cita != null) ...[
          const TituloSeccion('Tu próxima cita'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${etiquetaTipoCita(cita.type)} · ${cita.title}',
                    style: tema.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${dom.formatoFechaEvento(dom.fechaParaServidor(cita.startsAt.toLocal()))}'
                    ' a las ${horaTexto(cita.startsAt.toLocal())}'
                    '${cita.place == null ? '' : ' · ${cita.place}'}',
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        cita.confirmation == ConfirmacionCita.confirmada
                            ? Icons.check_circle
                            : Icons.info_outline,
                        size: 18,
                        color: tema.colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          estadoCitaCliente(cita.confirmation),
                          style: tema.textTheme.bodyMedium?.copyWith(
                            color: tema.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (puedeConfirmar || puedeReagendar) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (puedeConfirmar)
                          Expanded(
                            child: FilledButton(
                              onPressed: () =>
                                  _responderCita(context, ref, cita, true),
                              child: const Text('Confirmar'),
                            ),
                          ),
                        if (puedeConfirmar && puedeReagendar)
                          const SizedBox(width: 8),
                        if (puedeReagendar)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  _responderCita(context, ref, cita, false),
                              child: const Text('Reagendar'),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
        if (pendientes.isNotEmpty) ...[
          TituloSeccion(
            hechos == 0
                ? 'Pendientes'
                : 'Pendientes · $hechos de ${evento.tasks.length} listos',
          ),
          Card(
            child: Column(
              children: [
                for (final t in pendientes)
                  ListTile(
                    leading: Icon(
                      Icons.pending_actions_outlined,
                      color: tema.colorScheme.secondary,
                    ),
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
          TituloSeccion(
            'Último aviso',
            accion: pestanas.contains(PestanaPortal.avisos)
                ? TextButton(
                    onPressed: () => alIr(PestanaPortal.avisos),
                    child: const Text('Ver todos'),
                  )
                : null,
          ),
          Card(
            child: ListTile(
              title: Text(aviso.title),
              subtitle: Text(
                aviso.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: aviso.unread ? const _Nuevo() : null,
            ),
          ),
        ],
        const TituloSeccion('Resumen de tu evento'),
        Card(
          child: Column(
            children: [
              if (categorias.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.category_outlined),
                  title: const Text('Lo que incluye'),
                  subtitle: Text(categorias.join(' · ')),
                ),
              if (cotizacion != null)
                ListTile(
                  leading: const Icon(Icons.request_quote_outlined),
                  title: Text(
                    'Total ${dom.formatoMxn(cotizacion.quote.total)}',
                  ),
                  subtitle: Text('${cotizacion.quote.guests} invitados'),
                  trailing: pestanas.contains(PestanaPortal.cotizacion)
                      ? const Icon(Icons.chevron_right)
                      : null,
                  onTap: pestanas.contains(PestanaPortal.cotizacion)
                      ? () => alIr(PestanaPortal.cotizacion)
                      : null,
                ),
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Estado'),
                subtitle: Text(etiquetaEstadoEvento(evento.status)),
              ),
            ],
          ),
        ),
        if (verPrograma) ...[
          const TituloSeccion('Programa del día'),
          _Programa(evento: evento),
        ],
        if (whatsapp != null && whatsapp.isNotEmpty) ...[
          const SizedBox(height: 24),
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

const _sinConexion =
    'No pudimos enviar tu respuesta. Revisa tu conexión e intenta de nuevo.';

/// Etiqueta "Nuevo" (con texto, no solo color).
class _Nuevo extends StatelessWidget {
  const _Nuevo();

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: tema.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Nuevo',
        style: conPeso(context, tema.textTheme.labelMedium, FontWeight.w700),
      ),
    );
  }
}

/// Fila de un desglose: etiqueta a la izquierda y monto a la derecha.
class _FilaMonto extends StatelessWidget {
  const _FilaMonto(this.etiqueta, this.monto, {this.fuerte = false});

  final String etiqueta;
  final int monto;
  final bool fuerte;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final estilo = fuerte ? t.titleMedium : t.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(etiqueta, style: estilo)),
          Text(dom.formatoMxn(monto), style: estilo),
        ],
      ),
    );
  }
}

/// C2 · lo del cotizador: propuesta en revisión, cotización vigente y accesos.
/// Si hay una cotización por responder, aceptar es la acción principal.
class _Cotizacion extends ConsumerWidget {
  const _Cotizacion({required this.token, required this.evento});

  final String token;
  final PortalEvent evento;

  Future<void> _responder(
    BuildContext context,
    WidgetRef ref,
    Quote cotizacion,
    bool acepta,
  ) async {
    final seguro = await confirmarAccion(
      context,
      titulo: acepta ? '¿Aceptar tu cotización?' : '¿Rechazar la cotización?',
      mensaje: acepta
          ? 'Aceptas la versión ${cotizacion.version} por '
                '${dom.formatoMxn(cotizacion.total)}. Tu planeador recibirá '
                'el aviso para seguir con tu evento.'
          : 'Tu planeador recibirá el aviso. Si solo quieres cambiar algo, '
                'mejor usa "Ajustar mi cotización".',
      confirmar: acepta ? 'Aceptar' : 'Rechazar',
      destructiva: !acepta,
    );
    if (!seguro || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(responderCotizacionProvider)(
        token,
        cotizacion.id!,
        acepta,
      );
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            acepta
                ? '¡Gracias! Aceptaste tu cotización.'
                : 'Cotización rechazada. Avisamos a tu planeador.',
          ),
        ),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(const SnackBar(content: Text(_sinConexion)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final cotizacion = evento.quote?.quote;
    final puedeEditar =
        evento.quoteFormId != null &&
        !moduloSoloLectura(evento, ModuloPortal.cotizador);
    final porResponder =
        cotizacion != null &&
        cotizacion.status == EstadoCotizacion.enviada &&
        !moduloSoloLectura(evento, ModuloPortal.cotizador);
    final ajustar = cotizacion == null
        ? 'Armar mi cotización'
        : 'Ajustar mi cotización';
    void irAlCotizador() => context.go('/mi-evento/$token/cotizar');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (evento.pendingChange != null) ...[
          Card(
            child: ListTile(
              leading: Icon(
                Icons.hourglass_top,
                color: tema.colorScheme.secondary,
              ),
              title: const Text('Tu cambio está en revisión'),
              subtitle: Text(evento.pendingChange!.description),
              trailing: Text(
                dom.formatoMxn(evento.pendingChange!.total),
                style: tema.textTheme.titleMedium,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (cotizacion == null && evento.pendingChange == null)
          EstadoVacio(
            icono: Icons.request_quote_outlined,
            titulo: 'Aún no tienes cotización',
            mensaje: puedeEditar
                ? 'Elige lo que quieres para tu evento y ve el precio al '
                      'momento.'
                : 'Tu planeador te la enviará muy pronto.',
            accion: puedeEditar
                ? FilledButton.icon(
                    onPressed: irAlCotizador,
                    icon: const Icon(Icons.request_quote),
                    label: Text(ajustar),
                  )
                : null,
          )
        else if (cotizacion != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Tu cotización · versión ${cotizacion.version}',
                          style: tema.textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        etiquetaCotizacionCliente(cotizacion.status),
                        style: tema.textTheme.labelLarge?.copyWith(
                          color: tema.colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${cotizacion.guests} invitados',
                    style: tema.textTheme.bodyMedium?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Divider(height: 24),
                  if (cotizacion.iva > 0) ...[
                    _FilaMonto('Subtotal', cotizacion.base),
                    _FilaMonto('IVA', cotizacion.iva),
                  ],
                  _FilaMonto('Total', cotizacion.total, fuerte: true),
                  const SizedBox(height: 16),
                  if (porResponder) ...[
                    FilledButton(
                      onPressed: () =>
                          _responder(context, ref, cotizacion, true),
                      child: const Text('Aceptar cotización'),
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (puedeEditar) ...[
                    OutlinedButton.icon(
                      onPressed: irAlCotizador,
                      icon: const Icon(Icons.tune),
                      label: Text(ajustar),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      Expanded(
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
                          icon: const Icon(Icons.picture_as_pdf_outlined),
                          label: const Text('Descargar PDF'),
                        ),
                      ),
                      if (porResponder)
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: tema.colorScheme.error,
                            ),
                            onPressed: () =>
                                _responder(context, ref, cotizacion, false),
                            child: const Text('Rechazar'),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Estado de la cotización dicho para el cliente.
String etiquetaCotizacionCliente(EstadoCotizacion e) => switch (e) {
  EstadoCotizacion.aceptada => 'Aceptada',
  EstadoCotizacion.enviada => 'Por responder',
  EstadoCotizacion.rechazada => 'Rechazada',
  EstadoCotizacion.vencida => 'Vencida',
  EstadoCotizacion.borrador => 'En preparación',
};

/// C3 · Pagos: cuánto falta, el próximo pago y el plan completo.
class _Pagos extends StatelessWidget {
  const _Pagos({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final t = totalesDePagos(evento.payments);
    if (evento.payments.isEmpty) {
      final anticipo = evento.depositHint;
      final porConfirmar =
          evento.status == EstadoEvento.prospecto ||
          evento.status == EstadoEvento.cotizado;
      return EstadoVacio(
        icono: Icons.payments_outlined,
        titulo: porConfirmar
            ? 'Tu plan de pagos aparece cuando confirmes tu evento.'
            : 'Tu planeador está preparando tu plan de pagos.',
        mensaje: porConfirmar
            ? (anticipo == null
                  ? null
                  : 'Tu anticipo será de ${dom.formatoMxn(anticipo)}.')
            : 'Aquí verás las fechas y los montos en cuanto esté listo.',
      );
    }
    final proximo = evento.payments.where((p) => !p.paid).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.saldo == 0 ? '¡Todo pagado!' : 'Te falta pagar',
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (t.saldo > 0)
                  Text(
                    dom.formatoMxn(t.saldo),
                    style: tema.textTheme.headlineMedium,
                  ),
                const SizedBox(height: 12),
                _BarraPagado(pagado: t.pagado, total: t.total),
                if (proximo != null) ...[
                  const Divider(height: 32),
                  Text('Próximo pago', style: tema.textTheme.labelLarge),
                  const SizedBox(height: 4),
                  Text(
                    '${proximo.concept} · ${dom.formatoMxn(proximo.amount)}',
                    style: tema.textTheme.titleMedium,
                  ),
                  Text('Vence el ${dom.formatoFechaEvento(proximo.dueDate)}'),
                ],
              ],
            ),
          ),
        ),
        const TituloSeccion('Mis pagos'),
        Card(
          child: Column(
            children: [
              for (final p in evento.payments)
                ListTile(
                  leading: Icon(
                    p.paid ? Icons.check_circle : Icons.schedule,
                    color: p.paid ? tema.colorScheme.secondary : null,
                  ),
                  title: Text(p.concept),
                  subtitle: Text(
                    p.paid
                        ? 'Pagado'
                        : 'Vence el ${dom.formatoFechaEvento(p.dueDate)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        dom.formatoMxn(p.amount),
                        style: tema.textTheme.titleSmall,
                      ),
                      if (p.paid)
                        IconButton(
                          tooltip: 'Descargar recibo',
                          onPressed: () => compartirPdfRecibo(
                            planeador: evento.tenantName,
                            concepto: p.concept,
                            monto: p.amount,
                            fechaPago: p.paidAt?.toLocal() ?? p.dueDate,
                            tipoEvento: etiquetaTipoEvento(evento.eventType),
                            fechaEvento: evento.date,
                            metodo: p.method,
                            colorPrimario: colorDeMarca(
                              evento.primaryColor,
                            )?.toARGB32(),
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// C5 · Avisos, del más nuevo al más viejo; los no leídos marcados "Nuevo".
class _Avisos extends StatelessWidget {
  const _Avisos({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    if (evento.announcements.isEmpty) {
      return const EstadoVacio(
        icono: Icons.notifications_none,
        titulo: 'Aún no tienes avisos.',
        mensaje: 'Aquí verás lo que tu planeador te comparta.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final a in evento.announcements) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(a.title, style: tema.textTheme.titleMedium),
                      ),
                      if (a.unread) const _Nuevo(),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dom.formatoFechaEvento(
                      dom.fechaParaServidor(a.createdAt.toLocal()),
                    ),
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(a.body),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

/// C7 · Programa del día, solo para consultar (dentro de Inicio).
class _Programa extends StatelessWidget {
  const _Programa({required this.evento});

  final PortalEvent evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: Column(
        children: [
          for (final p in evento.program)
            ListTile(
              leading: SizedBox(
                width: 56,
                child: Text(
                  horaDeMinutos(p.minuteOfDay),
                  style: tema.textTheme.titleSmall?.copyWith(
                    color: tema.colorScheme.secondary,
                  ),
                ),
              ),
              title: Text(p.title),
              subtitle: p.notes == null ? null : Text(p.notes!),
            ),
        ],
      ),
    );
  }
}
