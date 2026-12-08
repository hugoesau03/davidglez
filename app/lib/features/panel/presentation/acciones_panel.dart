import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';
import 'campo_logo.dart' show LogoPlaneador;
import 'notificaciones_screen.dart' show CampanaNotificaciones;
import 'shell_panel.dart' show anchoEscritorio;

/// Herramientas de arriba a la derecha en todas las pantallas del panel:
/// notificaciones, Configuración (solo el admin) y Mi cuenta.
class AccionesPanel extends ConsumerWidget {
  const AccionesPanel({super.key, this.margenFinal = 12});

  /// Espacio después del avatar (en la barra de arriba hace falta).
  final double margenFinal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yo = ref.watch(yoProvider).asData?.value;
    final colores = Theme.of(context).colorScheme;
    final iniciales = (yo?.name ?? '')
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CampanaNotificaciones(),
        if (yo.esAdmin)
          IconButton(
            tooltip: 'Configuración',
            onPressed: () => context.go('/panel/configuracion'),
            icon: const Icon(Icons.settings_outlined),
          ),
        const SizedBox(width: 4),
        // Mi cuenta: datos, permisos, contraseña y cerrar sesión.
        Tooltip(
          message: 'Mi cuenta',
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => context.go('/panel/cuenta'),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: colores.primary,
              foregroundColor: colores.onPrimary,
              child: Text(iniciales),
            ),
          ),
        ),
        SizedBox(width: margenFinal),
      ],
    );
  }
}

/// Logo del planeador arriba a la izquierda en celular y tableta (en
/// escritorio está en el menú lateral).
class LogoCelular extends ConsumerWidget {
  const LogoCelular({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marca = ref.watch(marcaPanelProvider).asData?.value;
    if (marca == null) return const SizedBox(height: 32);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 160, maxHeight: 36),
      child: LogoPlaneador(
        // Va sobre fondo claro, salvo en modo oscuro.
        logo: Theme.of(context).brightness == Brightness.dark
            ? marca.logoUrl
            : marca.logoOnLightUrl ?? marca.logoUrl,
        nombre: marca.name,
        colorTexto: Theme.of(context).colorScheme.onSurface,
        alto: 36,
      ),
    );
  }
}

/// Barra de arriba del panel. En celular y tableta va en dos renglones: arriba el logo
/// del planeador y las herramientas; abajo la flecha de regreso (si hay) y el
/// título, para que no lo tapen los botones.
class BarraPanel extends StatelessWidget implements PreferredSizeWidget {
  const BarraPanel({
    super.key,
    this.leading,
    this.title,
    this.actions,
    this.fecha = true,
  });

  /// Muestra la fecha de hoy. Inventario la quita porque tiene su propio
  /// selector de fecha en el mismo lugar.
  final bool fecha;

  final Widget? leading;
  final Widget? title;
  final List<Widget>? actions;

  static const _altoTitulo = 48.0;

  /// Se mide con la vista (no con el contexto) porque el Scaffold pide la
  /// altura antes de construir la barra.
  static bool get _angosta {
    final vistas = WidgetsBinding.instance.platformDispatcher.views;
    if (vistas.isEmpty) return false;
    final v = vistas.first;
    return v.physicalSize.width / v.devicePixelRatio < anchoEscritorio;
  }

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (_angosta && title != null ? _altoTitulo : 0),
  );

  @override
  Widget build(BuildContext context) {
    if (!_angosta || title == null) {
      return AppBar(
        leading: leading,
        title: title,
        actions: [if (fecha) const FechaHoy(), ...?actions],
      );
    }
    final estilo = Theme.of(context).textTheme.headlineSmall;
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: const LogoCelular(),
      actions: actions,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(_altoTitulo),
        child: SizedBox(
          height: _altoTitulo,
          child: Row(
            children: [
              // La flecha de regreso va junto al título, en el segundo renglón.
              if (leading != null) leading! else const SizedBox(width: 16),
              Expanded(
                child: DefaultTextStyle.merge(
                  style: estilo,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  child: Semantics(header: true, child: title!),
                ),
              ),
              if (fecha) const FechaHoy(),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fecha de hoy con el mismo aspecto que el selector de fecha de Inventario,
/// pero solo informativa.
class FechaHoy extends StatelessWidget {
  const FechaHoy({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final color = tema.colorScheme.primary;
    // El formato lee la parte UTC (así viajan las fechas de evento): se pasa
    // el día local a medianoche UTC para no mostrar mañana después de las 6 pm.
    final ahora = DateTime.now();
    final hoy = DateTime.utc(ahora.year, ahora.month, ahora.day);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.calendar_today, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            dom.formatoFechaEvento(hoy),
            style: tema.textTheme.labelLarge?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
