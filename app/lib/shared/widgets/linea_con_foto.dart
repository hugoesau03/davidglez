import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

import '../../features/panel/presentation/formulario_editor_screen.dart'
    show etiquetaUnidad;
import 'fotos_opcion.dart';

/// Un producto elegido: foto (al tocarla, la galería), grupo, cantidad e
/// importe.
class LineaConFoto extends StatelessWidget {
  const LineaConFoto({super.key, required this.linea, required this.fotos});

  final QuoteLine linea;
  final List<String> fotos;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final l = linea;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            if (fotos.isEmpty)
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: colores.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: colores.onSurfaceVariant,
                ),
              )
            else
              MiniaturaFotos(fotos: fotos, nombre: l.optionName, tamano: 80),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.optionName, style: tema.textTheme.titleMedium),
                  Text(
                    l.fieldLabel,
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: colores.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${l.quantity} × ${dom.formatoMxn(l.unitPrice)} · '
                    '${etiquetaUnidad(l.unit)}',
                    style: tema.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(dom.formatoMxn(l.amount), style: tema.textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

/// Las líneas de una cotización agrupadas por categoría, cada una con su
/// foto. Lo usan el panel (cada versión) y el portal del cliente.
class DesgloseConFotos extends StatelessWidget {
  const DesgloseConFotos({super.key, required this.detalle});

  final QuoteDetail detalle;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final porCategoria = <UuidValue, List<QuoteLine>>{};
    for (final l in detalle.lines) {
      porCategoria.putIfAbsent(l.categoryId, () => []).add(l);
    }
    final fotos = detalle.optionPhotos ?? const <String, List<String>>{};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final lineas in porCategoria.values) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
            child: Text(
              lineas.first.categoryName,
              style: tema.textTheme.titleMedium,
            ),
          ),
          for (final l in lineas)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: LineaConFoto(
                linea: l,
                fotos: fotos[l.optionId.toString()] ?? const [],
              ),
            ),
        ],
      ],
    );
  }
}
