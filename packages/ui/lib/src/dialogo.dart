import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Diálogo con formulario de Aether: ancho fijo que se ajusta a la pantalla,
/// separación uniforme entre los campos (para que las etiquetas no se encimen)
/// y scroll cuando no cabe, por ejemplo con el teclado abierto en celular.
class DialogoAether extends StatelessWidget {
  const DialogoAether({
    super.key,
    required this.titulo,
    required this.contenido,
    required this.acciones,
    this.icono,
    this.ancho = 480,
  });

  final Widget titulo;

  /// Campos y textos del diálogo, de arriba abajo; la separación la pone el
  /// diálogo.
  final List<Widget> contenido;
  final List<Widget> acciones;
  final Widget? icono;

  /// Ancho máximo del contenido en pantallas grandes.
  final double ancho;

  static const espacio = 16.0;

  /// Debajo de este ancho los botones van uno debajo del otro.
  static const anchoAngosto = 600.0;

  @override
  Widget build(BuildContext context) {
    // Inset del tema (16 por lado) + padding del contenido (24 por lado).
    final disponible = MediaQuery.sizeOf(context).width - 2 * (16 + 24);
    final angosta = MediaQuery.sizeOf(context).width < anchoAngosto;
    return AlertDialog(
      scrollable: true,
      icon: icono,
      title: titulo,
      content: SizedBox(
        width: math.max(0, math.min(ancho, disponible)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < contenido.length; i++) ...[
              if (i > 0) const SizedBox(height: espacio),
              contenido[i],
            ],
          ],
        ),
      ),
      // En pantallas angostas con varios botones, uno debajo del otro a todo
      // lo ancho y el principal (el último) arriba, para que no se amontonen.
      actions: angosta && acciones.length > 1
          ? [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, a) in acciones.reversed.indexed) ...[
                    if (i > 0) const SizedBox(height: 8),
                    a,
                  ],
                ],
              ),
            ]
          : acciones,
    );
  }
}
