import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

/// Secciones del panel (ver "Aether Eventos · Pantallas.md": menú lateral en
/// escritorio y barra inferior en celular).
class SeccionPanel {
  const SeccionPanel(
    this.ruta,
    this.etiqueta,
    this.icono, {
    this.soloAdmin = false,
  });

  final String ruta;
  final String etiqueta;
  final IconData icono;

  /// Inventario, Rentabilidad y Configuración solo los ve el admin.
  final bool soloAdmin;
}

const seccionesPanel = [
  SeccionPanel('/panel', 'Inicio', Icons.home_outlined),
  SeccionPanel('/panel/eventos', 'Eventos', Icons.event_outlined),
  SeccionPanel('/panel/clientes', 'Clientes', Icons.people_outline),
  SeccionPanel(
    '/panel/formularios',
    'Formularios',
    Icons.request_quote_outlined,
  ),
  SeccionPanel('/panel/agenda', 'Agenda', Icons.calendar_month_outlined),
  SeccionPanel('/checkin', 'Check-in', Icons.qr_code_scanner),
  SeccionPanel(
    '/panel/inventario',
    'Inventario',
    Icons.inventory_2_outlined,
    soloAdmin: true,
  ),
  SeccionPanel(
    '/panel/rentabilidad',
    'Rentabilidad',
    Icons.insights_outlined,
    soloAdmin: true,
  ),
  SeccionPanel(
    '/panel/usuarios',
    'Usuarios',
    Icons.group_outlined,
    soloAdmin: true,
  ),
  SeccionPanel(
    '/panel/configuracion',
    'Configuración',
    Icons.settings_outlined,
    soloAdmin: true,
  ),
];

/// En celular la barra inferior muestra estas; el resto se abre desde los
/// accesos de Inicio.
const seccionesEnBarra = 4;

List<SeccionPanel> seccionesPara(Role? rol) => [
  for (final s in seccionesPanel)
    if (!s.soloAdmin || rol == Role.adminPlaneador) s,
];
