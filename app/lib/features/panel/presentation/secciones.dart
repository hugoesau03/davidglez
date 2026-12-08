import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

import '../../../shared/permisos.dart';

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

  /// Configuración (con Usuarios, Ajustes y Reglas dentro) solo la ve el
  /// admin.
  final bool soloAdmin;

  /// Permiso que la muestra a un usuario (no admin); nulo = siempre.
  String? get permiso => switch (ruta) {
    '/panel/eventos' => 'eventos',
    '/panel/agenda' => 'agenda',
    '/panel/clientes' => 'clientes',
    '/panel/catalogo' => 'formularios',
    '/panel/inventario' => 'inventario',
    '/panel/rentabilidad' => 'rentabilidad',
    _ => null,
  };
}

const seccionesPanel = [
  SeccionPanel('/panel', 'Inicio', Icons.home_outlined),
  SeccionPanel('/panel/eventos', 'Eventos', Icons.event_outlined),
  SeccionPanel('/panel/agenda', 'Agenda', Icons.calendar_month_outlined),
  SeccionPanel('/panel/clientes', 'Clientes', Icons.people_outline),
  SeccionPanel('/panel/catalogo', 'Catálogo', Icons.request_quote_outlined),
  SeccionPanel('/panel/inventario', 'Inventario', Icons.inventory_2_outlined),
  SeccionPanel('/panel/rentabilidad', 'Rentabilidad', Icons.insights_outlined),
  SeccionPanel(
    '/panel/configuracion',
    'Configuración',
    Icons.settings_outlined,
    soloAdmin: true,
  ),
];

/// En celular la barra inferior muestra estas (lo de todos los días); el
/// resto se abre desde los accesos de Inicio, salvo Configuración, que va en
/// el engrane del encabezado. El check-in se abre desde cada evento.
const seccionesEnBarra = 4;

/// Las secciones que ve [yo]: el admin todas; los demás, las de sus
/// permisos (Inicio siempre).
List<SeccionPanel> seccionesPara(AppUser? yo) => [
  for (final s in seccionesPanel)
    if (yo.esAdmin ||
        (!s.soloAdmin && (s.permiso == null || yo.tieneSeccion(s.permiso!))))
      s,
];
