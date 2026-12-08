import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'shell_panel.dart' show anchoTableta;

/// Flecha para regresar a Inicio en las secciones que en celular se abren
/// desde sus accesos (no están en la barra de abajo). Con menú lateral
/// (tableta y escritorio) no hace falta y no se muestra.
class VolverAInicio extends StatelessWidget {
  const VolverAInicio({super.key});

  /// La flecha, o nulo si hay menú lateral (para `AppBar.leading`).
  static Widget? siHaceFalta(BuildContext context) =>
      MediaQuery.sizeOf(context).width < anchoTableta
      ? const VolverAInicio()
      : null;

  @override
  Widget build(BuildContext context) =>
      BackButton(onPressed: () => context.go('/panel'));
}
