import 'package:flutter/material.dart';

/// Bloque gris de carga. Las pantallas usan esqueletos en lugar de spinners
/// (ver "Aether Eventos · Pantallas.md", reglas para todas las pantallas).
class Esqueleto extends StatelessWidget {
  const Esqueleto({super.key, this.ancho, this.alto = 16, this.radio = 8});

  final double? ancho;
  final double alto;
  final double radio;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(radio),
      ),
    );
  }
}
