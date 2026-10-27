import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../panel/presentation/dialogo_link_portal.dart' show baseDelPortal;
import '../../panel/presentation/seccion_invitados.dart'
    show DialogoInvitados, etiquetaRsvp;
import '../data/portal_providers.dart';

/// El cliente carga y revisa a sus invitados desde el portal.
class InvitadosPortalScreen extends ConsumerWidget {
  const InvitadosPortalScreen({super.key, required this.token, this.base});

  final String token;

  /// Solo para pruebas: reemplaza [baseDelPortal].
  final String? base;

  Future<void> _agregar(BuildContext context, WidgetRef ref) async {
    final nuevos = await showDialog<List<NuevoInvitado>>(
      context: context,
      builder: (_) => const DialogoInvitados(),
    );
    if (nuevos == null || !context.mounted) return;
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(agregarInvitadosPortalProvider)(token, nuevos);
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos agregar los invitados.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lista = ref.watch(portalInvitadosProvider(token));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis invitados'),
        leading: IconButton(
          tooltip: 'Volver',
          onPressed: () => context.go('/mi-evento/$token'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _agregar(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Agregar invitados'),
      ),
      body: lista.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(portalInvitadosProvider(token)),
            child: const Text('No pudimos cargar tus invitados. Reintentar'),
          ),
        ),
        data: (invitados) => invitados.isEmpty
            ? const Center(child: Text('Aún no has agregado invitados.'))
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  for (final i in invitados)
                    Card(
                      child: ListTile(
                        title: Text(i.guest.name),
                        subtitle: Text(
                          '${etiquetaRsvp(i.guest.rsvp)} · '
                          '${i.guest.seatsAssigned} lugares',
                        ),
                        trailing: IconButton(
                          tooltip: 'Copiar link de invitación',
                          onPressed: () async {
                            final mensajes = ScaffoldMessenger.of(context);
                            await Clipboard.setData(
                              ClipboardData(
                                text:
                                    '${base ?? baseDelPortal()}/invitado/${i.token}',
                              ),
                            );
                            mensajes.showSnackBar(
                              const SnackBar(content: Text('Link copiado')),
                            );
                          },
                          icon: const Icon(Icons.link),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
