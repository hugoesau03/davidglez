import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../../../shared/exportar_excel.dart';
import '../data/panel_providers.dart';
import 'dialogo_link_portal.dart' show baseDelPortal;

String etiquetaRsvp(EstadoRsvp e) => switch (e) {
  EstadoRsvp.pendiente => 'Pendiente',
  EstadoRsvp.enviado => 'Enviado',
  EstadoRsvp.confirmado => 'Confirmado',
  EstadoRsvp.noAsistira => 'No asistirá',
  EstadoRsvp.sinRespuesta => 'Sin respuesta',
};

/// Lista de invitados del evento: alta manual, importación pegando filas de
/// Excel/CSV, estado de confirmación y link de invitación de cada uno.
class SeccionInvitados extends ConsumerWidget {
  const SeccionInvitados({super.key, required this.eventoId, this.base});

  final UuidValue eventoId;

  /// Solo para pruebas: reemplaza [baseDelPortal].
  final String? base;

  Future<void> _intentar(
    BuildContext context,
    Future<void> Function() accion,
    String falla,
  ) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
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
    await _intentar(
      context,
      () => ref.read(gestionInvitadosProvider).agregar(eventoId, nuevos),
      'No pudimos agregar los invitados.',
    );
  }

  Future<void> _recordar(BuildContext context, WidgetRef ref) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      final n = await ref
          .read(gestionInvitadosProvider)
          .recordarPendientes(eventoId);
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            n == 0
                ? 'Todos los invitados ya respondieron o aún no reciben su invitación.'
                : '$n recordatorios en la cola de WhatsApp.',
          ),
        ),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos encolar los recordatorios.')),
      );
    }
  }

  Future<void> _exportar(BuildContext context, WidgetRef ref) async {
    final lista = datoSiCargo(ref.read(invitadosProvider(eventoId)));
    if (lista == null) return;
    final mensajes = ScaffoldMessenger.of(context);
    await compartirExcelDeCsv(
      csv: csvDeInvitados(lista),
      nombreArchivo: 'invitados',
      hoja: 'Invitados',
    );
    mensajes.showSnackBar(
      const SnackBar(content: Text('Lista exportada a Excel.')),
    );
  }

  Future<void> _editarInvitado(
    BuildContext context,
    WidgetRef ref,
    InvitadoInfo i,
  ) async {
    final r = await showDialog<(String, String?, int, String?)>(
      context: context,
      builder: (_) => DialogoEditarInvitado(invitado: i.guest),
    );
    if (r == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref
          .read(gestionInvitadosProvider)
          .actualizar(eventoId, i.guest.id!, r.$1, r.$2, r.$3, r.$4),
      'No pudimos guardar al invitado.',
    );
  }

  Future<void> _enviar(BuildContext context, WidgetRef ref) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      final n = await ref
          .read(gestionInvitadosProvider)
          .enviarInvitaciones(eventoId);
      mensajes.showSnackBar(
        SnackBar(
          content: Text(
            n == 0
                ? 'No hay invitaciones nuevas por enviar.'
                : '$n invitaciones en la cola de WhatsApp.',
          ),
        ),
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos encolar las invitaciones.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invitados = ref.watch(invitadosProvider(eventoId));
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text('Invitados', style: tema.textTheme.titleMedium),
              trailing: Wrap(
                children: [
                  TextButton.icon(
                    onPressed: () => _recordar(context, ref),
                    icon: const Icon(Icons.notifications_none),
                    label: const Text('Recordar'),
                  ),
                  IconButton(
                    tooltip: 'Exportar invitados',
                    onPressed: () => _exportar(context, ref),
                    icon: const Icon(Icons.file_download_outlined),
                  ),
                  TextButton.icon(
                    onPressed: () => _enviar(context, ref),
                    icon: const Icon(Icons.send),
                    label: const Text('Enviar invitaciones'),
                  ),
                  TextButton.icon(
                    onPressed: () => _agregar(context, ref),
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar'),
                  ),
                ],
              ),
            ),
            invitados.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: LinearProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('No pudimos cargar los invitados.'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(invitadosProvider(eventoId)),
                  child: const Text('Reintentar'),
                ),
              ),
              data: (lista) {
                if (lista.isEmpty) {
                  return const ListTile(title: Text('Aún no hay invitados.'));
                }
                final lugares = lista.fold<int>(
                  0,
                  (s, i) => s + i.guest.seatsAssigned,
                );
                final confirmados = lista.fold<int>(
                  0,
                  (s, i) => s + (i.guest.seatsConfirmed ?? 0),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        '${lista.length} invitaciones · $lugares lugares · '
                        '$confirmados confirmados',
                      ),
                    ),
                    for (final i in lista)
                      ListTile(
                        onTap: () => _editarInvitado(context, ref, i),
                        title: Text(i.guest.name),
                        subtitle: Text(
                          '${etiquetaRsvp(i.guest.rsvp)} · '
                          '${i.guest.seatsConfirmed ?? i.guest.seatsAssigned} '
                          'de ${i.guest.seatsAssigned} lugares'
                          '${i.guest.tableLabel == null ? '' : ' · Mesa ${i.guest.tableLabel}'}',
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
                            IconButton(
                              tooltip: 'Eliminar invitado',
                              onPressed: () async {
                                if (!await confirmarAccion(
                                      context,
                                      titulo: '¿Eliminar a ${i.guest.name}?',
                                      mensaje:
                                          'Se quitará de la lista y su QR de entrada dejará de servir.',
                                      confirmar: 'Eliminar',
                                      destructiva: true,
                                    ) ||
                                    !context.mounted) {
                                  return;
                                }
                                await _intentar(
                                  context,
                                  () => ref
                                      .read(gestionInvitadosProvider)
                                      .eliminar(eventoId, i.guest.id!),
                                  'No pudimos eliminar al invitado.',
                                );
                              },
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Pide filas `nombre, teléfono, lugares, mesa` (una por invitado); sirve para
/// uno solo o para pegar una lista completa de Excel.
class DialogoInvitados extends StatefulWidget {
  const DialogoInvitados({super.key});

  @override
  State<DialogoInvitados> createState() => _DialogoInvitadosState();
}

class _DialogoInvitadosState extends State<DialogoInvitados> {
  final _texto = TextEditingController();

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leido = dom.leerInvitadosCsv(_texto.text);
    final valido = leido.invitados.isNotEmpty && leido.errores.isEmpty;
    return AlertDialog(
      title: const Text('Agregar invitados'),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Una fila por invitación: nombre, teléfono, lugares, mesa. '
              'Puedes pegar la lista desde Excel.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _texto,
              autofocus: true,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(
                hintText: 'Ana López, 55 1234 5678, 4, 3',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            if (leido.errores.isNotEmpty)
              for (final e in leido.errores)
                Text(
                  e,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                )
            else if (leido.invitados.isNotEmpty)
              Text('${leido.invitados.length} invitaciones listas'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(context, [
                  for (final i in leido.invitados)
                    NuevoInvitado(
                      name: i.nombre,
                      phone: i.telefono,
                      seats: i.lugares,
                      tableLabel: i.mesa,
                    ),
                ])
              : null,
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}

/// La lista de invitados como CSV, para el banquete o para Excel.
String csvDeInvitados(List<InvitadoInfo> invitados) {
  String celda(String? v) {
    final t = v ?? '';
    return t.contains(RegExp(r'[",\n]')) ? '"${t.replaceAll('"', '""')}"' : t;
  }

  return [
    'Nombre,Teléfono,Lugares asignados,Lugares confirmados,Mesa,Estado',
    for (final i in invitados)
      [
        celda(i.guest.name),
        celda(i.guest.phone),
        '${i.guest.seatsAssigned}',
        '${i.guest.seatsConfirmed ?? ''}',
        celda(i.guest.tableLabel),
        etiquetaRsvp(i.guest.rsvp),
      ].join(','),
  ].join(String.fromCharCode(10));
}

class DialogoEditarInvitado extends StatefulWidget {
  const DialogoEditarInvitado({super.key, required this.invitado});

  final Guest invitado;

  @override
  State<DialogoEditarInvitado> createState() => _DialogoEditarInvitadoState();
}

class _DialogoEditarInvitadoState extends State<DialogoEditarInvitado> {
  late final _nombre = TextEditingController(text: widget.invitado.name);
  late final _telefono = TextEditingController(
    text: widget.invitado.phone ?? '',
  );
  late final _lugares = TextEditingController(
    text: '${widget.invitado.seatsAssigned}',
  );
  late final _mesa = TextEditingController(
    text: widget.invitado.tableLabel ?? '',
  );

  @override
  void dispose() {
    for (final c in [_nombre, _telefono, _lugares, _mesa]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lugares = int.tryParse(_lugares.text.trim());
    final valido =
        _nombre.text.trim().isNotEmpty &&
        lugares != null &&
        lugares >= 1 &&
        lugares <= 50;
    return AlertDialog(
      title: const Text('Editar invitado'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nombre,
            decoration: const InputDecoration(labelText: 'Nombre'),
            onChanged: (_) => setState(() {}),
          ),
          TextField(
            controller: _telefono,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'WhatsApp'),
          ),
          TextField(
            controller: _lugares,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Lugares'),
            onChanged: (_) => setState(() {}),
          ),
          TextField(
            controller: _mesa,
            decoration: const InputDecoration(labelText: 'Mesa'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(context, (
                  _nombre.text.trim(),
                  _telefono.text.trim().isEmpty ? null : _telefono.text.trim(),
                  lugares,
                  _mesa.text.trim().isEmpty ? null : _mesa.text.trim(),
                ))
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
