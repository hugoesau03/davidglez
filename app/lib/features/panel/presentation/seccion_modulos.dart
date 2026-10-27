import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/panel_providers.dart';

String etiquetaModulo(ModuloPortal m) => switch (m) {
  ModuloPortal.cotizador => 'Cotizador',
  ModuloPortal.pagos => 'Pagos',
  ModuloPortal.invitados => 'Invitados y confirmaciones',
  ModuloPortal.avisos => 'Avisos',
  ModuloPortal.documentos => 'Documentos',
  ModuloPortal.programa => 'Programa del día',
};

/// Un interruptor por módulo del portal y su fecha de cierre (P10). Un módulo
/// apagado desaparece del portal; tras su cierre queda en solo lectura.
class SeccionModulos extends ConsumerWidget {
  const SeccionModulos({super.key, required this.eventoId});

  final UuidValue eventoId;

  Future<void> _guardar(
    BuildContext context,
    WidgetRef ref,
    EventModule m, {
    bool? activo,
    DateTime? cierre,
    bool quitarCierre = false,
  }) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(guardarModuloProvider)(
        eventoId,
        m.module,
        activo ?? m.active,
        quitarCierre ? null : (cierre ?? m.closesAt),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar el módulo.')),
      );
    }
  }

  Future<void> _elegirCierre(
    BuildContext context,
    WidgetRef ref,
    EventModule m,
  ) async {
    final ahora = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: m.closesAt?.toLocal() ?? ahora,
      firstDate: DateTime(ahora.year - 1),
      lastDate: DateTime(ahora.year + 5),
    );
    if (elegida == null || !context.mounted) return;
    await _guardar(context, ref, m, cierre: dom.fechaParaServidor(elegida));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modulos = ref.watch(modulosProvider(eventoId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                'Módulos del portal',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            modulos.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los módulos.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(modulosProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) => Column(
                children: [
                  for (final m in lista)
                    SwitchListTile(
                      value: m.active,
                      onChanged: (v) => _guardar(context, ref, m, activo: v),
                      title: Text(etiquetaModulo(m.module)),
                      subtitle: Row(
                        children: [
                          TextButton(
                            onPressed: () => _elegirCierre(context, ref, m),
                            child: Text(
                              m.closesAt == null
                                  ? 'Sin fecha de cierre'
                                  : 'Cierra el ${dom.formatoFechaEvento(m.closesAt!)}',
                            ),
                          ),
                          if (m.closesAt != null)
                            IconButton(
                              tooltip:
                                  'Quitar cierre de ${etiquetaModulo(m.module)}',
                              onPressed: () =>
                                  _guardar(context, ref, m, quitarCierre: true),
                              icon: const Icon(Icons.close, size: 18),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
