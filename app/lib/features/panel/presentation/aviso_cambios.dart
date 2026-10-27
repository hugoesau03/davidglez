import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';

/// Aviso en el expediente cuando el cliente propuso una cotización: detalle,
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
          Card(
            color: tema.colorScheme.tertiary.withValues(alpha: 0.15),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'El cliente propuso una cotización',
                    style: tema.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(c.description),
                  const SizedBox(height: 8),
                  Text(
                    'Nuevo total: ${dom.formatoMxn(c.total)}',
                    style: tema.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      FilledButton(
                        onPressed: () => _resolver(
                          context,
                          () => resolver.aprobar(eventoId, c.id!),
                          'Cotización aprobada y enviada al cliente',
                        ),
                        child: const Text('Aprobar'),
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
