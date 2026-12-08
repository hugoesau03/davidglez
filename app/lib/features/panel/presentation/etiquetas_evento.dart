import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

/// Tipos de evento del planeador (Configuración → Tipos de evento), en su
/// orden. Se llenan al abrir el panel; mientras tanto se usan los tipos base.
List<EventType> _tipos = const [];

/// Guarda los tipos del planeador para nombrarlos en toda la app.
void recordarTiposEvento(List<EventType> tipos) => _tipos = List.of(tipos);

/// Claves de los tipos activos, para elegir uno (alta, filtros, formularios,
/// permisos).
List<String> get tiposDeEvento => _tipos.isEmpty
    ? dom.tiposEventoConNombre.keys.toList()
    : [
        for (final t in _tipos)
          if (t.active) t.key,
      ];

final _pareceClave = RegExp(r'^[a-z0-9_]+$');

/// "Boda" para `boda`, con el nombre que le puso el planeador. Una clave
/// desconocida se muestra legible ("baby_shower" → "Baby shower"); un texto
/// que ya es un nombre se deja tal cual.
String etiquetaTipoEvento(String tipo) {
  for (final t in _tipos) {
    if (t.key == tipo) return t.name;
  }
  final base = dom.tiposEventoConNombre[tipo];
  if (base != null) return base;
  if (tipo.isEmpty || !_pareceClave.hasMatch(tipo)) return tipo;
  final texto = tipo.replaceAll('_', ' ');
  return texto[0].toUpperCase() + texto.substring(1);
}

String etiquetaEstadoEvento(EstadoEvento estado) => switch (estado) {
  EstadoEvento.prospecto => 'Prospecto',
  EstadoEvento.cotizado => 'Cotizado',
  EstadoEvento.confirmado => 'Confirmado',
  EstadoEvento.enPlaneacion => 'En planeación',
  EstadoEvento.realizado => 'Realizado',
  EstadoEvento.perdido => 'Perdido',
};

Color colorEstadoEvento(EstadoEvento estado, ColorScheme colores) =>
    switch (estado) {
      EstadoEvento.prospecto => colores.onSurfaceVariant,
      EstadoEvento.cotizado => colores.tertiary,
      EstadoEvento.confirmado || EstadoEvento.enPlaneacion => colores.primary,
      EstadoEvento.realizado => colores.secondary,
      EstadoEvento.perdido => colores.error,
    };

// Colores iniciales para los tipos existentes y los nuevos sin personalizar.
const coloresTiposEvento = <Color>[
  Color(0xFFB44C83),
  Color(0xFF8561C5),
  Color(0xFF3286AC),
  Color(0xFF2A947C),
  Color(0xFFBD7B2B),
  Color(0xFF536DC0),
  Color(0xFFBE5B4C),
  Color(0xFF647C45),
];

Color colorTipoEvento(String tipo) {
  final configurado = _tipos.where((t) => t.key == tipo).firstOrNull?.color;
  final hex = configurado == null
      ? null
      : int.tryParse(configurado.replaceFirst('#', ''), radix: 16);
  if (hex != null) return Color(0xFF000000 | hex);
  final indice = dom.tiposEventoConNombre.keys.toList().indexOf(tipo);
  final estable = tipo.codeUnits.fold<int>(
    0,
    (valor, letra) => (valor * 31 + letra) % 65521,
  );
  return coloresTiposEvento[(indice >= 0 ? indice : estable) %
      coloresTiposEvento.length];
}
