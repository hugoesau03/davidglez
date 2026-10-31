import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';

import '../../../shared/servidor.dart';
import '../data/panel_providers.dart';
import 'kanban_eventos.dart';
import 'agenda_screen.dart' show etiquetaTipoCita, horaTexto;
import 'etiquetas_evento.dart';
import 'secciones.dart';

/// Tablero del planeador: saludo, indicadores y próximos eventos.
class TableroScreen extends ConsumerWidget {
  const TableroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yo = ref.watch(yoProvider).value;
    final resumen = ref.watch(tableroProvider);
    final textos = Theme.of(context).textTheme;
    final colores = Theme.of(context).colorScheme;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () => ref.refresh(tableroProvider.future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Encabezado(nombre: yo?.name),
                    const SizedBox(height: 16),
                    Text(
                      yo == null ? 'Hola' : 'Hola, ${_primerNombre(yo.name)}',
                      style: textos.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Resumen de tu actividad',
                      style: textos.bodyLarge?.copyWith(
                        color: colores.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // En celular no hay menú lateral: las secciones que no
                    // caben en la barra inferior se abren desde aquí.
                    if (MediaQuery.sizeOf(context).width < 840) ...[
                      AccesosPanel(
                        secciones: seccionesPara(
                          yo?.role,
                        ).skip(seccionesEnBarra).toList(),
                      ),
                      const SizedBox(height: 20),
                    ],
                    resumen.when(
                      loading: () => const _CargandoTablero(),
                      error: (_, _) => _ErrorTablero(
                        onReintentar: () => ref.invalidate(tableroProvider),
                      ),
                      data: (r) => _ContenidoTablero(resumen: r),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _primerNombre(String nombre) =>
      nombre.trim().split(RegExp(r'\s+')).first;
}

class _Encabezado extends StatelessWidget {
  const _Encabezado({required this.nombre});

  final String? nombre;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Row(
      children: [
        // En escritorio el logo ya está en el menú lateral.
        if (MediaQuery.sizeOf(context).width < 840)
          const IsotipoAether(tamano: 26),
        const Spacer(),
        const IconButton(
          onPressed: null,
          tooltip: 'Avisos (próximamente)',
          icon: Icon(Icons.notifications_none),
        ),
        const SizedBox(width: 4),
        PopupMenuButton<void>(
          tooltip: 'Mi cuenta',
          offset: const Offset(0, 44),
          itemBuilder: (_) => [
            PopupMenuItem(
              onTap: () => client.auth.signOutDevice(),
              child: const Text('Cerrar sesión'),
            ),
          ],
          child: CircleAvatar(
            radius: 18,
            backgroundColor: colores.primary,
            foregroundColor: colores.onPrimary,
            child: Text(_iniciales(nombre ?? '')),
          ),
        ),
      ],
    );
  }
}

String _iniciales(String nombre) {
  final partes = nombre.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  return partes.take(2).map((p) => p[0].toUpperCase()).join();
}

class _ContenidoTablero extends StatelessWidget {
  const _ContenidoTablero({required this.resumen});

  final TableroResumen resumen;

  @override
  Widget build(BuildContext context) {
    final indicadores = [
      _Indicador(etiqueta: 'Eventos activos', valor: '${resumen.activeEvents}'),
      _Indicador(etiqueta: 'Prospectos', valor: '${resumen.prospects}'),
      if (resumen.monthRevenue != null)
        _Indicador(
          etiqueta: 'Ingresos del mes',
          valor: formatoPesos(resumen.monthRevenue!),
          icono: Icons.payments_outlined,
        ),
      if (resumen.pendingChanges > 0)
        _Indicador(
          etiqueta: 'Por aprobar',
          valor: '${resumen.pendingChanges}',
          icono: Icons.pending_actions_outlined,
        ),
      if (resumen.overduePayments != null && resumen.overduePayments! > 0)
        _Indicador(
          etiqueta: 'Pagos vencidos',
          valor: formatoPesos(resumen.overduePayments!),
          icono: Icons.warning_amber_outlined,
        ),
      if (resumen.inventoryShortages != null && resumen.inventoryShortages! > 0)
        _Indicador(
          etiqueta: 'Faltan artículos',
          valor: '${resumen.inventoryShortages}',
          icono: Icons.inventory_2_outlined,
        ),
      _Indicador(
        etiqueta: 'Eventos realizados',
        valor: '${resumen.completedEvents}',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Cuadricula(hijos: indicadores),
        const SizedBox(height: 20),
        _ProximosEventos(eventos: resumen.upcoming),
        const SizedBox(height: 20),
        const _KanbanDelTablero(),
        const SizedBox(height: 20),
        const CitasProximas(),
      ],
    );
  }
}

/// Dos columnas en celular y cuatro en pantallas anchas.
class _Cuadricula extends StatelessWidget {
  const _Cuadricula({required this.hijos});

  final List<Widget> hijos;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, medidas) {
        final columnas = medidas.maxWidth >= 720 ? 4 : 2;
        const espacio = 12.0;
        final ancho = (medidas.maxWidth - espacio * (columnas - 1)) / columnas;
        return Wrap(
          spacing: espacio,
          runSpacing: espacio,
          children: [for (final h in hijos) SizedBox(width: ancho, child: h)],
        );
      },
    );
  }
}

/// Tarjeta clara sobre el fondo oscuro, como en la especificación.
class _Indicador extends StatelessWidget {
  const _Indicador({required this.etiqueta, required this.valor, this.icono});

  final String etiqueta;
  final String valor;
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fondo = tema.colorScheme.surfaceContainer;
    final texto = tema.colorScheme.onSurface;
    final textoSuave = tema.colorScheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: tema.colorScheme.secondary.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        children: [
          if (icono != null) ...[
            Icon(icono, color: tema.colorScheme.secondary),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etiqueta,
                  style: tema.textTheme.bodyMedium?.copyWith(color: textoSuave),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    valor,
                    style: tema.textTheme.headlineSmall?.copyWith(color: texto),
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

class _ProximosEventos extends StatelessWidget {
  const _ProximosEventos({required this.eventos});

  final List<ProximoEvento> eventos;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fondo = tema.colorScheme.surfaceContainer;
    final texto = tema.colorScheme.onSurface;
    final textoSuave = tema.colorScheme.onSurfaceVariant;

    return Container(
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: tema.colorScheme.secondary.withValues(alpha: 0.6),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              'Próximos eventos',
              style: tema.textTheme.titleMedium?.copyWith(
                color: texto,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (eventos.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Aún no tienes eventos próximos. Aparecerán aquí cuando registres uno o llegue un prospecto.',
              ),
            ),
          for (final e in eventos)
            ListTile(
              leading: CircleAvatar(
                backgroundColor: tema.colorScheme.primary.withValues(
                  alpha: 0.12,
                ),
                foregroundColor: tema.colorScheme.primary,
                child: Text(_iniciales(e.clientName)),
              ),
              title: Text(
                '${etiquetaTipoEvento(e.type)} · ${e.clientName}',
                style: TextStyle(color: texto, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                [
                  formatoFechaEvento(e.date),
                  if (e.guests != null) '${e.guests} invitados',
                ].join(' · '),
                style: TextStyle(color: textoSuave),
              ),
            ),
        ],
      ),
    );
  }
}

class _CargandoTablero extends StatelessWidget {
  const _CargandoTablero();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Cuadricula(
          hijos: [
            for (var i = 0; i < 4; i++) const Esqueleto(alto: 84, radio: 14),
          ],
        ),
        const SizedBox(height: 20),
        const Esqueleto(alto: 200, radio: 16),
      ],
    );
  }
}

class _ErrorTablero extends StatelessWidget {
  const _ErrorTablero({required this.onReintentar});

  final VoidCallback onReintentar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        const Text(
          'No pudimos cargar tu resumen. Revisa tu conexión e intenta de nuevo.',
        ),
        const SizedBox(height: 8),
        TextButton(onPressed: onReintentar, child: const Text('Reintentar')),
      ],
    );
  }
}

/// Kanban del tablero con los eventos del planeador; nada si aún no cargan.
class _KanbanDelTablero extends ConsumerWidget {
  const _KanbanDelTablero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventos = ref.watch(eventosProvider).value;
    if (eventos == null || eventos.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Eventos por etapa',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        KanbanEventos(eventos: eventos),
      ],
    );
  }
}

/// Citas de hoy y de mañana, para verlas sin entrar a la agenda.
class CitasProximas extends ConsumerWidget {
  const CitasProximas({super.key, this.hoy});

  /// Solo para pruebas.
  final DateTime? hoy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ahora = hoy ?? DateTime.now();
    final inicio = DateTime(ahora.year, ahora.month, ahora.day);
    final citas = ref.watch(
      citasProvider((
        desde: inicio,
        hasta: DateTime(inicio.year, inicio.month, inicio.day + 2),
      )),
    );
    final lista = [
      for (final c in datoSiCargo(citas) ?? const <CitaInfo>[])
        if (c.appointment.status != EstadoCita.cancelada) c,
    ];
    if (lista.isEmpty) return const SizedBox.shrink();
    final manana = DateTime(inicio.year, inicio.month, inicio.day + 1);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Citas de hoy y mañana',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final c in lista)
              ListTile(
                dense: true,
                leading: Text(
                  c.appointment.startsAt.toLocal().isBefore(manana)
                      ? 'Hoy'
                      : 'Mañana',
                ),
                title: Text(
                  '${etiquetaTipoCita(c.appointment.type)} · '
                  '${c.clientName ?? c.appointment.title}',
                ),
                subtitle: Text(horaTexto(c.appointment.startsAt.toLocal())),
              ),
          ],
        ),
      ),
    );
  }
}

/// Cuadrícula de accesos a las secciones del panel (en celular).
class AccesosPanel extends StatelessWidget {
  const AccesosPanel({super.key, required this.secciones});

  final List<SeccionPanel> secciones;

  @override
  Widget build(BuildContext context) {
    if (secciones.isEmpty) return const SizedBox.shrink();
    final tema = Theme.of(context);
    return LayoutBuilder(
      builder: (context, medidas) {
        const separacion = 10.0;
        final columnas = medidas.maxWidth >= 560 ? 4 : 3;
        final ancho =
            (medidas.maxWidth - separacion * (columnas - 1)) / columnas;
        return Wrap(
          spacing: separacion,
          runSpacing: separacion,
          children: [
            for (final s in secciones)
              SizedBox(
                width: ancho,
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => context.go(s.ruta),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 6,
                      ),
                      child: Column(
                        children: [
                          Icon(s.icono, color: tema.colorScheme.secondary),
                          const SizedBox(height: 8),
                          Text(
                            s.etiqueta,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tema.textTheme.labelLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
