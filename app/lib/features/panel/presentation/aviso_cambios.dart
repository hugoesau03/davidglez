import 'dart:convert';
import '../../../shared/widgets/fotos_opcion.dart';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';

/// Dentro de la tarjeta Cotización, cuando el cliente propuso una: detalle,
/// nuevo total y botones Aprobar / Rechazar (ver "Pantallas" P5).
class AvisoCambios extends ConsumerWidget {
  const AvisoCambios({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<void> _resolver(
    BuildContext context,
    Future<void> Function() accion,
    String exito,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
      mensajes.showSnackBar(SnackBar(content: Text(exito)));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos resolver el cambio.')),
      );
    }
  }

  Future<void> _enviar(
    BuildContext context,
    ResolverCambios resolver,
    QuoteChangeRequest cambio,
  ) async {
    final etiquetas = cambio.budgetLabels ?? {};
    if (etiquetas.isEmpty) {
      return _resolver(
        context,
        () => resolver.aprobar(eventoId, cambio.id!),
        'Oferta enviada al cliente',
      );
    }
    final solicitud = QuoteCalculationRequest.fromJson(
      jsonDecode(cambio.proposal) as Map<String, dynamic>,
    );
    final presupuestos = solicitud.customerBudgets ?? {};
    final precios = <String, int>{};
    final enviar = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, actualizar) => AlertDialog(
          title: const Text('Preparar oferta'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final e in etiquetas.entries)
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Precio total de ${e.value} (MXN)',
                      helperText:
                          'Presupuesto: ${dom.formatoMxn(presupuestos[e.key] ?? 0)} · Antes de reglas e IVA',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (v) => actualizar(
                      () => precios[e.key] = dom.centavosDeTexto(v) ?? 0,
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: etiquetas.keys.every((k) => (precios[k] ?? 0) > 0)
                  ? () => Navigator.pop(context, true)
                  : null,
              child: const Text('Enviar oferta'),
            ),
          ],
        ),
      ),
    );
    if (enviar == true && context.mounted) {
      await _resolver(
        context,
        () => resolver.enviarConPrecios(eventoId, cambio.id!, precios),
        'Oferta enviada al cliente',
      );
    }
  }

  List<Widget> _referencias(QuoteChangeRequest cambio) {
    final propuesta = jsonDecode(cambio.proposal) as Map<String, dynamic>;
    final notas = (propuesta['customizationNotes'] as Map?) ?? {};
    final fotos = (propuesta['inspirationPhotos'] as Map?) ?? {};
    return [
      for (final id in {...notas.keys, ...fotos.keys})
        ListTile(
          title: Text(notas[id] as String? ?? 'Fotos de inspiración'),
          leading: MiniaturaFotos.o(
            List<String>.from(fotos[id] as List? ?? []),
            'Inspiración del cliente',
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cambios = ref.watch(cambiosPendientesProvider(eventoId));
    final lista = cambios.value ?? const <QuoteChangeRequest>[];
    if (lista.isEmpty) return const SizedBox.shrink();

    final tema = Theme.of(context);
    final resolver = ref.read(resolverCambiosProvider);
    return Column(
      children: [
        for (final c in lista)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(8, 4, 8, 8),
            decoration: BoxDecoration(
              color: tema.colorScheme.tertiary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.mark_chat_unread_outlined,
                        size: 20,
                        color: tema.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'El cliente propuso una cotización',
                          style: tema.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(c.description),
                  ..._referencias(c),
                  const SizedBox(height: 8),
                  Text(
                    (c.budgetLabels?.isNotEmpty ?? false)
                        ? 'Estimado sin servicios por cotizar: ${dom.formatoMxn(c.total)}'
                        : 'Estimado: ${dom.formatoMxn(c.total)}',
                    style: tema.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton(
                        onPressed: () => _enviar(context, resolver, c),
                        child: const Text('Enviar oferta al cliente'),
                      ),
                      OutlinedButton(
                        onPressed: () => _resolver(
                          context,
                          () => resolver.rechazar(eventoId, c.id!),
                          'Propuesta rechazada',
                        ),
                        child: const Text('Rechazar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
