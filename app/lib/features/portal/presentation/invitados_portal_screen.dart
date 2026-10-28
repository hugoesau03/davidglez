import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../panel/presentation/dialogo_link_portal.dart' show baseDelPortal;
import '../../panel/presentation/seccion_invitados.dart'
    show DialogoInvitados, DialogoEditarInvitado, csvDeInvitados, etiquetaRsvp;
import '../../../shared/exportar_excel.dart';
import '../data/portal_providers.dart';

/// Teléfonos que aparecen en más de una invitación.
Set<String> telefonosRepetidos(List<InvitadoInfo> lista) {
  final vistos = <String>{};
  final repetidos = <String>{};
  for (final i in lista) {
    final t = i.guest.phone;
    if (t != null && !vistos.add(t)) repetidos.add(t);
  }
  return repetidos;
}

/// Resumen de confirmaciones: invitaciones, lugares asignados, confirmados,
/// que no asistirán y sin respuesta.
({
  int invitaciones,
  int lugares,
  int confirmados,
  int noAsisten,
  int sinRespuesta,
})
resumirInvitados(List<InvitadoInfo> lista) {
  var lugares = 0;
  var confirmados = 0;
  var no = 0;
  var sin = 0;
  for (final i in lista) {
    lugares += i.guest.seatsAssigned;
    switch (i.guest.rsvp) {
      case EstadoRsvp.confirmado:
        confirmados += i.guest.seatsConfirmed ?? 0;
      case EstadoRsvp.noAsistira:
        no++;
      default:
        sin++;
    }
  }
  return (
    invitaciones: lista.length,
    lugares: lugares,
    confirmados: confirmados,
    noAsisten: no,
    sinRespuesta: sin,
  );
}

/// El cliente carga y revisa a sus invitados desde el portal (C4).
class InvitadosPortalScreen extends StatelessWidget {
  const InvitadosPortalScreen({super.key, required this.token, this.base});

  final String token;

  /// Solo para pruebas: reemplaza [baseDelPortal].
  final String? base;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis invitados'),
        leading: IconButton(
          tooltip: 'Volver',
          onPressed: () => context.go('/mi-evento/$token'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [InvitadosPortalContenido(token: token, base: base)],
      ),
    );
  }
}

/// Contenido de la lista de invitados; vive en la pestaña del portal y en su
/// propia ruta.
class InvitadosPortalContenido extends ConsumerWidget {
  const InvitadosPortalContenido({
    super.key,
    required this.token,
    this.cupo,
    this.soloLectura = false,
    this.base,
  });

  final String token;

  /// Lugares totales que puede repartir (los de la cotización); nulo = sin tope.
  final int? cupo;
  final bool soloLectura;

  /// Solo para pruebas: reemplaza [baseDelPortal].
  final String? base;

  Future<void> _intentar(
    BuildContext context,
    Future<String?> Function() accion,
    String falla,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      final aviso = await accion();
      if (aviso != null) mensajes.showSnackBar(SnackBar(content: Text(aviso)));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(SnackBar(content: Text(falla)));
    }
  }

  Future<void> _agregar(BuildContext context, WidgetRef ref) async {
    final nuevos = await showDialog<List<NuevoInvitado>>(
      context: context,
      builder: (_) => const DialogoInvitados(),
    );
    if (nuevos == null || !context.mounted) return;
    await _intentar(context, () async {
      await ref.read(agregarInvitadosPortalProvider)(token, nuevos);
      return null;
    }, 'No pudimos agregar los invitados.');
  }

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    InvitadoInfo i,
  ) async {
    final r = await showDialog<(String, String?, int, String?)>(
      context: context,
      builder: (_) => DialogoEditarInvitado(invitado: i.guest),
    );
    if (r == null || !context.mounted) return;
    await _intentar(context, () async {
      await ref
          .read(gestionInvitadosPortalProvider)
          .actualizar(token, i.guest.id!, r.$1, r.$2, r.$3, r.$4);
      return null;
    }, 'No pudimos guardar al invitado.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lista = ref.watch(portalInvitadosProvider(token));
    final gestion = ref.read(gestionInvitadosPortalProvider);
    final tema = Theme.of(context);
    return lista.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => Center(
        child: TextButton(
          onPressed: () => ref.invalidate(portalInvitadosProvider(token)),
          child: const Text('No pudimos cargar tus invitados. Reintentar'),
        ),
      ),
      data: (invitados) {
        final r = resumirInvitados(invitados);
        final repetidos = telefonosRepetidos(invitados);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: Text(
                  '${r.invitaciones} invitaciones · ${r.lugares}'
                  '${cupo == null ? '' : ' de $cupo'} lugares',
                ),
                subtitle: Text(
                  '${r.confirmados} personas confirmadas · '
                  '${r.noAsisten} no asistirán · ${r.sinRespuesta} sin respuesta',
                ),
              ),
            ),
            if (cupo != null && r.lugares > cupo!)
              Card(
                color: tema.colorScheme.errorContainer,
                child: ListTile(
                  leading: const Icon(Icons.warning_amber),
                  title: Text(
                    'Te pasaste por ${r.lugares - cupo!} lugares. Ajusta '
                    'tus invitados o habla con tu planeador.',
                  ),
                ),
              ),
            if (repetidos.isNotEmpty)
              Card(
                color: tema.colorScheme.errorContainer,
                child: const ListTile(
                  leading: Icon(Icons.warning_amber),
                  title: Text('Hay teléfonos repetidos en tu lista.'),
                ),
              ),
            if (!soloLectura)
              Wrap(
                spacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => _agregar(context, ref),
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar invitados'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _intentar(context, () async {
                      final n = await gestion.enviarInvitaciones(token);
                      return n == 0
                          ? 'No hay invitaciones nuevas por enviar.'
                          : '$n invitaciones en camino por WhatsApp.';
                    }, 'No pudimos enviar las invitaciones.'),
                    icon: const Icon(Icons.send),
                    label: const Text('Enviar confirmaciones'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _intentar(context, () async {
                      final n = await gestion.recordarPendientes(token);
                      return n == 0
                          ? 'Todos ya respondieron.'
                          : '$n recordatorios en camino por WhatsApp.';
                    }, 'No pudimos enviar los recordatorios.'),
                    icon: const Icon(Icons.notifications_none),
                    label: const Text('Recordar a quienes no responden'),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            if (invitados.isEmpty)
              const Card(
                child: ListTile(title: Text('Aún no has agregado invitados.')),
              ),
            for (final i in invitados)
              Card(
                child: ListTile(
                  onTap: soloLectura ? null : () => _editar(context, ref, i),
                  title: Text(i.guest.name),
                  subtitle: Text(
                    '${etiquetaRsvp(i.guest.rsvp)} · '
                    '${i.guest.seatsAssigned} lugares'
                    '${i.guest.tableLabel == null ? '' : ' · Mesa ${i.guest.tableLabel}'}'
                    '${repetidos.contains(i.guest.phone) ? ' · Teléfono repetido' : ''}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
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
                      if (!soloLectura)
                        IconButton(
                          tooltip: 'Quitar invitado',
                          onPressed: () => _intentar(context, () async {
                            await gestion.eliminar(token, i.guest.id!);
                            return null;
                          }, 'No pudimos quitar al invitado.'),
                          icon: const Icon(Icons.delete_outline),
                        ),
                    ],
                  ),
                ),
              ),
            if (invitados.isNotEmpty)
              TextButton.icon(
                onPressed: () async {
                  final mensajes = ScaffoldMessenger.of(context);
                  await compartirExcelDeCsv(
                    csv: csvDeInvitados(invitados),
                    nombreArchivo: 'mis-invitados',
                    hoja: 'Invitados',
                  );
                  mensajes.showSnackBar(
                    const SnackBar(content: Text('Lista exportada a Excel')),
                  );
                },
                icon: const Icon(Icons.file_download_outlined),
                label: const Text('Exportar a Excel'),
              ),
          ],
        );
      },
    );
  }
}
