import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

const _tiposDeEvento = {
  'boda': 'Boda',
  'xv_anos': 'XV años',
  'bautizo': 'Bautizo',
  'primera_comunion': 'Primera comunión',
  'empresarial': 'Empresarial',
  'renta': 'Renta de mobiliario',
};

List<String> get tiposDeEvento => _tiposDeEvento.keys.toList();

String etiquetaTipoEvento(String tipo) => _tiposDeEvento[tipo] ?? tipo;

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
