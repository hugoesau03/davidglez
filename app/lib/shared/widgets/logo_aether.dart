import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

/// Logo del panel. Cuando exista `tenant_branding` en la app, aquí va el logo
/// y el nombre del planeador.
class LogoAether extends StatelessWidget {
  const LogoAether({super.key, this.conNombre = false, this.colorTexto});

  final bool conNombre;

  /// Nulo usa el color de texto del tema.
  final Color? colorTexto;

  @override
  Widget build(BuildContext context) {
    if (!conNombre) return const IsotipoAether(tamano: 26);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const IsotipoAether(tamano: 26),
        const SizedBox(width: 10),
        Text(
          'Aether Eventos',
          style: conPeso(
            context,
            Theme.of(context).textTheme.titleMedium,
            FontWeight.w800,
          ).copyWith(color: colorTexto),
        ),
      ],
    );
  }
}
