import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'fotos_opcion.dart';

class PersonalizacionCotizacion extends StatelessWidget {
  const PersonalizacionCotizacion({super.key, required this.detalle});
  final QuoteDetail detalle;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final linea in detalle.lines)
        if ((detalle
                    .quote
                    .customizationNotes?[linea.optionId.toString()]
                    ?.isNotEmpty ??
                false) ||
            (detalle
                    .quote
                    .inspirationPhotos?[linea.optionId.toString()]
                    ?.isNotEmpty ??
                false))
          ListTile(
            title: Text('Personalización de ${linea.optionName}'),
            subtitle: Text(
              detalle.quote.customizationNotes?[linea.optionId.toString()] ??
                  '',
            ),
            leading: MiniaturaFotos.o(
              detalle.quote.inspirationPhotos?[linea.optionId.toString()] ?? [],
              linea.optionName,
            ),
          ),
    ],
  );
}
