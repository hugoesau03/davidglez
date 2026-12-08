import '../../../shared/widgets/personalizacion_cotizacion.dart';
import 'solicitudes_cotizacion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../../shared/compartir_pdf.dart';
import '../../../shared/pdf_recibo.dart';
import '../../../shared/widgets/acciones_recibo.dart';
import '../../panel/presentation/agenda_screen.dart'
    show etiquetaTipoCita, horaTexto;
import '../../panel/presentation/etiquetas_evento.dart';
import '../../panel/presentation/seccion_programa.dart' show horaDeMinutos;
import '../data/portal_providers.dart';
import 'invitados_portal_screen.dart'
    show DatosInvitacion, InvitadosPortalContenido;
import '../../panel/presentation/campo_logo.dart' show LogoPlaneador;
import '../../../shared/widgets/aceptacion_cotizacion.dart';
import '../../../shared/widgets/linea_con_foto.dart';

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

enum PestanaPortal { inicio, cotizacion, pagos, invitados, agenda, avisos }

/// Pestañas que ve el cliente: Inicio siempre y solo los módulos que el
/// planeador dejó encendidos (CLAUDE.md sección 7). Máximo cinco para que
/// quepan a 390 px; el programa del día vive dentro de Inicio.
List<PestanaPortal> pestanasDelPortal(PortalEvent e) => [
  PestanaPortal.inicio,
  if (moduloActivo(e, ModuloPortal.cotizador)) PestanaPortal.cotizacion,
  if (moduloActivo(e, ModuloPortal.pagos)) PestanaPortal.pagos,
  // Invitados se habilita hasta que hay una cotización aceptada.
  if (moduloActivo(e, ModuloPortal.invitados) && (e.guestsEnabled ?? false))
    PestanaPortal.invitados,
  // Sus citas con el planeador. Avisos no es pestaña: va arriba, en la
  // campana, como notificaciones.
  PestanaPortal.agenda,
];

/// Los avisos se abren desde la campana de arriba.
bool avisosVisibles(PortalEvent e) => moduloActivo(e, ModuloPortal.avisos);

String etiquetaPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => 'Inicio',
  PestanaPortal.cotizacion => 'Cotización',
  PestanaPortal.pagos => 'Pagos',
  PestanaPortal.invitados => 'Invitados',
  PestanaPortal.agenda => 'Agenda',
  PestanaPortal.avisos => 'Avisos',
};

IconData iconoPestana(PestanaPortal p) => switch (p) {
  PestanaPortal.inicio => Icons.home_outlined,
  PestanaPortal.cotizacion => Icons.request_quote_outlined,
  PestanaPortal.pagos => Icons.payments_outlined,
  PestanaPortal.invitados => Icons.groups_outlined,
  PestanaPortal.agenda => Icons.event_outlined,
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
          const Scaffold(body: ListaEsqueleto(cantidad: 4, alto: 110)),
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

  /// La última pestaña elegida: sigue marcada mientras se ven los avisos.
  PestanaPortal _base = PestanaPortal.inicio;

  Future<void> _elegir(PestanaPortal p) async {
    setState(() {
      _actual = p;
      if (p != PestanaPortal.avisos) _base = p;
    });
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
    final actual =
        pestanas.contains(_actual) ||
            (_actual == PestanaPortal.avisos && avisosVisibles(e))
        ? _actual
        : PestanaPortal.inicio;
    final marcada = pestanas.contains(_base) ? _base : PestanaPortal.inicio;
    final sinLeer = e.announcements.where((a) => a.unread).length;
    final ancho = MediaQuery.sizeOf(context).width;
    // Tableta y escritorio: menú lateral como el del panel; celular: barra
    // abajo. En escritorio el menú va desplegado con sus nombres.
    final lateral = ancho >= _anchoTableta && pestanas.length >= 2;
    final desplegado = ancho >= _anchoEscritorio;

    Future<void> salir() async {
      // El cliente no tiene sesión: salir es dejar el link del portal, así
      // que se avisa que para volver necesita ese link.
      final ok = await confirmarAccion(
        context,
        titulo: '¿Salir de tu portal?',
        mensaje:
            'Para volver a entrar necesitarás el link que te '
            'compartió ${e.tenantName}.',
        confirmar: 'Salir',
      );
      if (ok && context.mounted) context.go('/login');
    }

    Widget icono(PestanaPortal p) => Icon(iconoPestana(p));

    // Avisos como notificaciones: campana arriba con los que no ha leído.
    final campana = avisosVisibles(e)
        ? IconButton(
            tooltip: sinLeer == 0 ? 'Avisos' : 'Avisos, $sinLeer sin leer',
            onPressed: () => _elegir(PestanaPortal.avisos),
            icon: Badge(
              isLabelVisible: sinLeer > 0,
              label: Text('$sinLeer'),
              child: Icon(
                sinLeer > 0 ? Icons.notifications : Icons.notifications_none,
              ),
            ),
          )
        : null;

    final pantalla = Scaffold(
      appBar: lateral
          ? (campana == null
                ? null
                : AppBar(
                    automaticallyImplyLeading: false,
                    actions: [campana, const SizedBox(width: 16)],
                  ))
          : AppBar(
              // El logo del planeador (para fondo claro si lo tiene); si no
              // tiene logo, su nombre.
              title: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 180, maxHeight: 40),
                child: LogoPlaneador(
                  logo: Theme.of(context).brightness == Brightness.dark
                      ? e.logoUrl
                      : e.logoOnLightUrl ?? e.logoUrl,
                  nombre: e.tenantName,
                  colorTexto: Theme.of(context).colorScheme.onSurface,
                  alto: 40,
                ),
              ),
              actions: [
                ?campana,
                IconButton(
                  tooltip: 'Salir',
                  icon: const Icon(Icons.logout),
                  onPressed: salir,
                ),
              ],
            ),
      bottomNavigationBar: lateral || pestanas.length < 2
          ? null
          // Solo se redondean las esquinas que no tocan el borde.
          : ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(_radioMenu),
              ),
              child: NavigationBar(
                selectedIndex: pestanas.indexOf(marcada),
                onDestinationSelected: (i) => _elegir(pestanas[i]),
                destinations: [
                  for (final p in pestanas)
                    NavigationDestination(
                      icon: icono(p),
                      label: etiquetaPestana(p),
                    ),
                ],
              ),
            ),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: desplegado ? 880 : 720),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                lateral ? 24 : 16,
                lateral ? 24 : 16,
                lateral ? 24 : 16,
                24,
              ),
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
                    hoy: widget.hoy,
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
                  PestanaPortal.agenda => _Agenda(
                    token: widget.token,
                    evento: e,
                    hoy: widget.hoy,
                  ),
                  PestanaPortal.avisos => _Avisos(evento: e),
                },
              ],
            ),
          ),
        ),
      ),
    );

    if (!lateral) return ConFondoPanel(child: pantalla);
    return ConFondoPanel(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              right: Radius.circular(_radioMenu),
            ),
            child: NavigationRail(
              extended: desplegado,
              minExtendedWidth: 220,
              labelType: desplegado ? null : NavigationRailLabelType.all,
              selectedIndex: pestanas.indexOf(marcada),
              onDestinationSelected: (i) => _elegir(pestanas[i]),
              leading: Padding(
                padding: const EdgeInsets.fromLTRB(8, 16, 8, 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: desplegado ? 180 : 64,
                    maxHeight: 64,
                  ),
                  child: LogoPlaneador(
                    logo: e.logoUrl,
                    nombre: desplegado
                        ? e.tenantName
                        : e.tenantName.isEmpty
                        ? ''
                        : e.tenantName.characters.first,
                    colorTexto: Colors.white,
                  ),
                ),
              ),
              trailing: Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: desplegado
                        ? TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: Theme.of(
                                context,
                              ).navigationRailTheme.selectedIconTheme?.color,
                            ),
                            onPressed: salir,
                            icon: const Icon(Icons.logout),
                            label: const Text('Salir'),
                          )
                        : IconButton(
                            tooltip: 'Salir',
                            color: Theme.of(
                              context,
                            ).navigationRailTheme.selectedIconTheme?.color,
                            onPressed: salir,
                            icon: const Icon(Icons.logout),
                          ),
                  ),
                ),
              ),
              destinations: [
                for (final p in pestanas)
                  NavigationRailDestination(
                    icon: icono(p),
                    label: Text(etiquetaPestana(p)),
                  ),
              ],
            ),
          ),
          Expanded(child: pantalla),
        ],
      ),
    );
  }
}

/// Desde este ancho el portal usa menú lateral (como el panel).
const _anchoTableta = 600.0;

/// Desde este ancho el menú lateral va desplegado con sus nombres.
const _anchoEscritorio = 1200.0;

/// Esquinas del menú que no tocan el borde de la pantalla.
const _radioMenu = 24.0;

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
              (evento.eventTypeName ?? etiquetaTipoEvento(evento.eventType)),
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
    required this.hoy,
  });

  final String token;
  final PortalEvent evento;
  final ValueChanged<PestanaPortal> alIr;
  final DateTime hoy;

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
    final telefono = dom.normalizarTelefono(evento.contactPhone);
    final pestanas = pestanasDelPortal(evento);
    final verPrograma =
        moduloActivo(evento, ModuloPortal.programa) &&
        evento.program.isNotEmpty;
    final proximoPago = ([
      for (final p in evento.payments)
        if (!p.paid) p,
    ]..sort((a, b) => a.dueDate.compareTo(b.dueDate))).firstOrNull;
    final verCotizacion = pestanas.contains(PestanaPortal.cotizacion);
    final armar =
        verCotizacion &&
        evento.acceptedBaseTotal == null &&
        !moduloSoloLectura(evento, ModuloPortal.cotizador);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // En qué va (no aplica a un evento perdido).
        if (evento.status != EstadoEvento.perdido) ...[
          const TituloSeccion('Así va tu evento'),
          _Avance(estado: evento.status),
        ],
        if (proximoPago != null &&
            moduloActivo(evento, ModuloPortal.pagos)) ...[
          const TituloSeccion('Tu próximo pago'),
          _ProximoPago(
            pago: proximoPago,
            hoy: hoy,
            alVer: pestanas.contains(PestanaPortal.pagos)
                ? () => alIr(PestanaPortal.pagos)
                : null,
          ),
        ],
        if (verCotizacion) ...[
          const TituloSeccion('Tu cotización'),
          _CotizacionVistazo(
            evento: evento,
            alVer: () => alIr(PestanaPortal.cotizacion),
            alArmar: armar
                ? () => context.go('/mi-evento/$token/cotizar')
                : null,
          ),
        ],
        if (pestanas.contains(PestanaPortal.invitados)) ...[
          const TituloSeccion('Tus invitados'),
          _ResumenInvitados(
            token: token,
            cupo: evento.guestsQuota,
            alVer: () => alIr(PestanaPortal.invitados),
          ),
        ] else if (moduloActivo(evento, ModuloPortal.invitados)) ...[
          const TituloSeccion('Tus invitados'),
          const Card(
            child: ListTile(
              leading: Icon(Icons.lock_outline),
              title: Text(
                'Podrás agregar invitados cuando la cotización esté aceptada.',
              ),
            ),
          ),
        ],
        if (cita != null) ...[
          TituloSeccion(
            'Tu próxima cita',
            accion: TextButton(
              onPressed: () => alIr(PestanaPortal.agenda),
              child: const Text('Ver agenda'),
            ),
          ),
          _TarjetaCita(token: token, cita: cita),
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
            accion: avisosVisibles(evento)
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
        if (telefono != null) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () =>
                ref.read(abrirUrlProvider)(Uri(scheme: 'tel', path: telefono)),
            icon: const Icon(Icons.phone_outlined),
            label: Text('Llamar al planeador · $telefono'),
          ),
        ],
      ],
    );
  }
}

/// En qué va el evento: Cotizado → Confirmado → En planeación → Realizado.
class _Avance extends StatelessWidget {
  const _Avance({required this.estado});

  final EstadoEvento estado;

  static const _pasos = [
    (EstadoEvento.cotizado, 'Cotizado'),
    (EstadoEvento.confirmado, 'Confirmado'),
    (EstadoEvento.enPlaneacion, 'En planeación'),
    (EstadoEvento.realizado, 'Realizado'),
  ];

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final actual = _pasos.indexWhere((p) => p.$1 == estado);
    return Semantics(
      label: actual < 0
          ? 'Tu evento aún no se cotiza'
          : 'Tu evento va en ${_pasos[actual].$2}',
      excludeSemantics: true,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < _pasos.length; i++)
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 2,
                              color: i == 0
                                  ? Colors.transparent
                                  : i <= actual
                                  ? colores.primary
                                  : colores.outlineVariant,
                            ),
                          ),
                          Icon(
                            i < actual
                                ? Icons.check_circle
                                : i == actual
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            size: 22,
                            color: i <= actual
                                ? colores.primary
                                : colores.outlineVariant,
                          ),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: i == _pasos.length - 1
                                  ? Colors.transparent
                                  : i < actual
                                  ? colores.primary
                                  : colores.outlineVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _pasos[i].$2,
                        textAlign: TextAlign.center,
                        style: tema.textTheme.labelSmall?.copyWith(
                          fontWeight: i == actual ? FontWeight.w700 : null,
                          color: i <= actual
                              ? colores.onSurface
                              : colores.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// El siguiente pago pendiente: cuánto y para cuándo.
class _ProximoPago extends StatelessWidget {
  const _ProximoPago({required this.pago, required this.hoy, this.alVer});

  final PortalPago pago;
  final DateTime hoy;
  final VoidCallback? alVer;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final vencido = dom.diasParaEvento(pago.dueDate, hoy) < 0;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        leading: Icon(
          vencido ? Icons.warning_amber_rounded : Icons.payments_outlined,
          color: vencido ? tema.colorScheme.error : tema.colorScheme.primary,
        ),
        title: Text(
          '${dom.formatoMxn(pago.amount)} · ${pago.concept}',
          style: tema.textTheme.titleMedium,
        ),
        subtitle: Text(
          vencido
              ? 'Venció el ${dom.formatoFechaEvento(pago.dueDate)}'
              : 'Para el ${dom.formatoFechaEvento(pago.dueDate)}',
          style: vencido ? TextStyle(color: tema.colorScheme.error) : null,
        ),
        trailing: alVer == null
            ? null
            : TextButton(onPressed: alVer, child: const Text('Ver pagos')),
      ),
    );
  }
}

/// Tu cotización de un vistazo: total, quién la aceptó y a dónde ir.
class _CotizacionVistazo extends StatelessWidget {
  const _CotizacionVistazo({
    required this.evento,
    required this.alVer,
    required this.alArmar,
  });

  final PortalEvent evento;
  final VoidCallback? alVer;
  final VoidCallback? alArmar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final q = evento.quote?.quote;
    final cambio = evento.pendingChange;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (q != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${q.guests} invitados',
                      style: tema.textTheme.bodyMedium?.copyWith(
                        color: tema.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text(
                    dom.formatoMxn(q.total),
                    style: tema.textTheme.headlineSmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AceptacionCotizacion(estado: q.status, vistaCliente: true),
            ] else if (cambio == null)
              Text(
                'Aún no tienes cotización. Elige lo que quieres y ve el '
                'precio al momento.',
                style: tema.textTheme.bodyMedium,
              ),
            if (cambio != null) ...[
              if (q != null) const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.hourglass_top,
                    size: 18,
                    color: tema.colorScheme.secondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tu cambio por ${dom.formatoMxn(cambio.total)} está en '
                      'revisión',
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (q == null && cambio == null && alArmar != null)
                  FilledButton.icon(
                    onPressed: alArmar,
                    icon: const Icon(Icons.request_quote),
                    label: const Text('Arma tu cotización'),
                  ),
                if ((q != null || cambio != null) && alVer != null)
                  OutlinedButton(
                    onPressed: alVer,
                    child: const Text('Ver mi cotización'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Cómo van los invitados: confirmados, pendientes y lugares usados.
class _ResumenInvitados extends ConsumerWidget {
  const _ResumenInvitados({
    required this.token,
    required this.cupo,
    required this.alVer,
  });

  final String token;
  final int? cupo;
  final VoidCallback alVer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final lista = ref.watch(portalInvitadosProvider(token)).asData?.value;
    if (lista == null) return const SizedBox.shrink();
    final invitaciones = lista.length;
    final lugares = lista.fold<int>(0, (s, i) => s + i.guest.seatsAssigned);
    final confirmados = lista
        .where((i) => i.guest.rsvp == EstadoRsvp.confirmado)
        .fold<int>(0, (s, i) => s + (i.guest.seatsConfirmed ?? 0));
    final pendientes = lista
        .where(
          (i) =>
              i.guest.rsvp != EstadoRsvp.confirmado &&
              i.guest.rsvp != EstadoRsvp.noAsistira,
        )
        .length;
    Widget dato(String valor, String etiqueta) => Expanded(
      child: Column(
        children: [
          Text(valor, style: tema.textTheme.headlineSmall),
          Text(
            etiqueta,
            textAlign: TextAlign.center,
            style: tema.textTheme.bodySmall?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: alVer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: invitaciones == 0
              ? Row(
                  children: [
                    Icon(
                      Icons.group_add_outlined,
                      color: tema.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text('Ya puedes cargar a tus invitados.'),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                )
              : Row(
                  children: [
                    dato('$confirmados', 'confirmados'),
                    dato('$pendientes', 'por responder'),
                    dato(
                      cupo == null ? '$lugares' : '$lugares de $cupo',
                      'lugares',
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Una cita con el planeador: qué, cuándo y dónde, si ya la confirmó, y
/// botones para confirmar o pedir reagendar (si aún aplica).
class _TarjetaCita extends ConsumerWidget {
  const _TarjetaCita({
    required this.token,
    required this.cita,
    this.pasada = false,
  });

  final String token;
  final PortalCita cita;

  /// Ya pasó: se muestra sin botones.
  final bool pasada;

  Future<void> _responder(
    BuildContext context,
    WidgetRef ref,
    bool confirma,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(responderCitaProvider)(token, cita.id, confirma);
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
    final inicio = cita.startsAt.toLocal();
    final puedeConfirmar =
        !pasada && cita.confirmation != ConfirmacionCita.confirmada;
    final puedeReagendar =
        !pasada && cita.confirmation != ConfirmacionCita.reagendar;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${etiquetaTipoCita(cita.type)} · ${cita.title}',
              style: tema.textTheme.titleMedium?.copyWith(
                color: pasada ? tema.colorScheme.onSurfaceVariant : null,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${dom.formatoFechaEvento(dom.fechaParaServidor(inicio))}'
              ' a las ${horaTexto(inicio)}'
              '${cita.durationMinutes == null ? '' : ' · ${cita.durationMinutes} min'}'
              '${cita.place == null ? '' : ' · ${cita.place}'}',
            ),
            if (!pasada) ...[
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
            ],
            if (puedeConfirmar || puedeReagendar) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  if (puedeConfirmar)
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _responder(context, ref, true),
                        child: const Text('Confirmar'),
                      ),
                    ),
                  if (puedeConfirmar && puedeReagendar)
                    const SizedBox(width: 8),
                  if (puedeReagendar)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _responder(context, ref, false),
                        child: const Text('Reagendar'),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Agenda: sus citas con el planeador (visitas, degustaciones, pruebas,
/// juntas). Primero las que vienen; abajo las que ya pasaron.
class _Agenda extends StatelessWidget {
  const _Agenda({required this.token, required this.evento, required this.hoy});

  final String token;
  final PortalEvent evento;
  final DateTime hoy;

  @override
  Widget build(BuildContext context) {
    final citas = evento.appointments ?? const <PortalCita>[];
    final proximas = [
      for (final c in citas)
        if (c.startsAt.isAfter(hoy)) c,
    ];
    final pasadas = [
      for (final c in citas.reversed)
        if (!c.startsAt.isAfter(hoy)) c,
    ];
    if (citas.isEmpty) {
      return const EstadoVacio(
        icono: Icons.event_outlined,
        titulo: 'Aún no tienes citas',
        mensaje:
            'Cuando tu planeador agende una visita, degustación o junta '
            'contigo, aparecerá aquí para que la confirmes.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (proximas.isNotEmpty) ...[
          const TituloSeccion('Próximas'),
          for (final c in proximas)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _TarjetaCita(token: token, cita: c),
            ),
        ],
        if (pasadas.isNotEmpty) ...[
          const TituloSeccion('Pasadas'),
          for (final c in pasadas)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _TarjetaCita(token: token, cita: c, pasada: true),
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
    final puedeEditar = !moduloSoloLectura(evento, ModuloPortal.cotizador);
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
        SolicitudesCotizacion(token: token, evento: evento),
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
                (evento.pendingChange?.proposal?.customerBudgets?.isNotEmpty ??
                        false)
                    ? 'Por cotizar'
                    : dom.formatoMxn(evento.pendingChange!.total),
                style: tema.textTheme.titleMedium,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Lo enviado queda en revisión; lo demás lo puede seguir cotizando.
          if (cotizacion == null && puedeEditar)
            OutlinedButton.icon(
              onPressed: irAlCotizador,
              icon: const Icon(Icons.add),
              label: const Text('Editar mi selección'),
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
                  const SizedBox(height: 12),
                  AceptacionCotizacion(
                    estado: cotizacion.status,
                    vistaCliente: true,
                  ),
                  const SizedBox(height: 8),
                  // Lo que eligió, por categoría y con sus fotos.
                  DesgloseConFotos(detalle: evento.quote!),
                  PersonalizacionCotizacion(detalle: evento.quote!),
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
                  if (puedeEditar && evento.acceptedBaseTotal == null) ...[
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
                            tipoEvento:
                                evento.eventTypeName ?? evento.eventType,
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
                        AccionesRecibo(
                          concepto: p.concept,
                          generarPdf: () => generarPdfRecibo(
                            planeador: evento.tenantName,
                            logoUrl: evento.logoUrl,
                            logoOnLightUrl: evento.logoOnLightUrl,
                            concepto: p.concept,
                            monto: p.amount,
                            fechaPago: p.paidAt?.toLocal() ?? p.dueDate,
                            tipoEvento:
                                (evento.eventTypeName ??
                                etiquetaTipoEvento(evento.eventType)),
                            fechaEvento: evento.date,
                            metodo: p.method,
                            colorPrimario: colorDeMarca(
                              evento.primaryColor,
                            )?.toARGB32(),
                          ),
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
