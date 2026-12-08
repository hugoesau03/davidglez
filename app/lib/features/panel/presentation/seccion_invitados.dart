import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../../../shared/exportar_excel.dart';
import 'mapa_mesas.dart';
import '../data/panel_providers.dart';
import 'dialogo_link_portal.dart' show baseDelPortal;
import '../../../shared/widgets/contadores_invitados.dart';
import '../../../shared/sitio.dart' show baseDelSitio;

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
    final r = await showDialog<(String, String?, int, String?, String)>(
      context: context,
      builder: (_) => DialogoEditarInvitado(invitado: i.guest),
    );
    if (r == null || !context.mounted) return;
    await _intentar(
      context,
      () => ref
          .read(gestionInvitadosProvider)
          .actualizar(eventoId, i.guest.id!, r.$1, r.$2, r.$3, r.$4, r.$5),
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EncabezadoTarjeta(
              'Invitados',
              accion: TextButton.icon(
                onPressed: () => _agregar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Agregar'),
              ),
              secundarias: [
                TextButton.icon(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) =>
                        Dialog.fullscreen(child: MapaMesas(eventoId: eventoId)),
                  ),
                  icon: const Icon(Icons.table_restaurant_outlined),
                  label: const Text('Mapa de mesas'),
                ),

                TextButton.icon(
                  onPressed: () => _enviar(context, ref),
                  icon: const Icon(Icons.send),
                  label: const Text('Enviar invitaciones'),
                ),
                TextButton.icon(
                  onPressed: () => _recordar(context, ref),
                  icon: const Icon(Icons.notifications_none),
                  label: const Text('Recordar'),
                ),
                TextButton.icon(
                  onPressed: () => _exportar(context, ref),
                  icon: const Icon(Icons.file_download_outlined),
                  label: const Text('Exportar'),
                ),
              ],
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
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ContadoresInvitados(lista: lista),
                    ),
                    for (final i in lista)
                      ListTile(
                        onTap: () => _editarInvitado(context, ref, i),
                        title: Text(i.guest.name),
                        subtitle: Text(
                          '${etiquetaRsvp(i.guest.rsvp)} · '
                          '${i.guest.seatsConfirmed ?? i.guest.seatsAssigned} '
                          'de ${i.guest.seatsAssigned} lugares'
                          '${i.guest.tableLabel == null ? '' : ' · Mesa ${i.guest.tableLabel}'}'
                          '\n${seguimientoInvitacion(i.guest)}',
                        ),
                        isThreeLine: true,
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
                                        '${base ?? baseDelSitio()}/invitacion/${i.token}',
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

/// Agregar invitados: un formulario por invitado (nombre, WhatsApp, lugares,
/// mesa y un texto personal para su invitación) y "Agregar otro" para seguir
/// sumando. Para listas largas se puede pegar desde Excel.
class DialogoInvitados extends StatefulWidget {
  const DialogoInvitados({super.key});

  @override
  State<DialogoInvitados> createState() => _DialogoInvitadosState();
}

class _FilaInvitado {
  final nombre = TextEditingController();
  final telefono = TextEditingController();
  final lugares = TextEditingController(text: '1');
  final mesa = TextEditingController();
  final mensaje = TextEditingController();
  final foco = FocusNode();

  List<TextEditingController> get campos => [
    nombre,
    telefono,
    lugares,
    mesa,
    mensaje,
  ];

  void dispose() {
    for (final c in campos) {
      c.dispose();
    }
    foco.dispose();
  }

  bool get vacia => nombre.text.trim().isEmpty && telefono.text.trim().isEmpty;

  int? get numLugares => int.tryParse(lugares.text.trim());

  bool get valida =>
      nombre.text.trim().isNotEmpty &&
      numLugares != null &&
      numLugares! >= 1 &&
      numLugares! <= 50;

  NuevoInvitado aNuevo() => NuevoInvitado(
    name: nombre.text.trim(),
    phone: telefono.text.trim().isEmpty ? null : telefono.text.trim(),
    seats: numLugares!,
    tableLabel: mesa.text.trim().isEmpty ? null : mesa.text.trim(),
    personalMessage: mensaje.text.trim().isEmpty ? null : mensaje.text.trim(),
  );
}

class _DialogoInvitadosState extends State<DialogoInvitados> {
  final _filas = <_FilaInvitado>[_FilaInvitado()];
  final _pegado = TextEditingController();
  bool _pegar = false;

  @override
  void dispose() {
    for (final f in _filas) {
      f.dispose();
    }
    _pegado.dispose();
    super.dispose();
  }

  void _otro() {
    final nueva = _FilaInvitado();
    setState(() => _filas.add(nueva));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) nueva.foco.requestFocus();
    });
  }

  void _quitar(_FilaInvitado f) => setState(() {
    _filas.remove(f);
    f.dispose();
  });

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    // Las filas en blanco no cuentan; las que tienen algo deben estar bien.
    final llenas = [
      for (final f in _filas)
        if (!f.vacia) f,
    ];
    final leido = dom.leerInvitadosCsv(_pegado.text);
    final listos = _pegar
        ? (leido.errores.isEmpty ? leido.invitados.length : 0)
        : (llenas.isNotEmpty && llenas.every((f) => f.valida)
              ? llenas.length
              : 0);

    return DialogoAether(
      titulo: const Text('Agregar invitados'),
      ancho: 560,
      contenido: [
        if (_pegar) ...[
          const Text(
            'Una fila por invitación: nombre, teléfono, lugares, mesa. '
            'Pégala desde Excel.',
          ),
          TextField(
            controller: _pegado,
            autofocus: true,
            minLines: 4,
            maxLines: 8,
            decoration: const InputDecoration(
              hintText: 'Ana López, 55 1234 5678, 4, 3',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          for (final e in leido.errores)
            Text(e, style: TextStyle(color: tema.colorScheme.error)),
        ] else ...[
          for (var i = 0; i < _filas.length; i++)
            _FormularioInvitado(
              key: ObjectKey(_filas[i]),
              numero: i + 1,
              fila: _filas[i],
              enfocar: i == 0,
              alCambiar: () => setState(() {}),
              alQuitar: _filas.length > 1 ? () => _quitar(_filas[i]) : null,
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: _otro,
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Agregar otro'),
            ),
          ),
        ],
        TextButton.icon(
          onPressed: () => setState(() => _pegar = !_pegar),
          icon: Icon(_pegar ? Icons.edit_note : Icons.content_paste),
          label: Text(
            _pegar ? 'Llenar uno por uno' : 'Pegar una lista de Excel',
          ),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: listos == 0
              ? null
              : () => Navigator.pop(
                  context,
                  _pegar
                      ? [
                          for (final i in leido.invitados)
                            NuevoInvitado(
                              name: i.nombre,
                              phone: i.telefono,
                              seats: i.lugares,
                              tableLabel: i.mesa,
                            ),
                        ]
                      : [for (final f in llenas) f.aNuevo()],
                ),
          child: Text(listos <= 1 ? 'Agregar' : 'Agregar $listos invitaciones'),
        ),
      ],
    );
  }
}

/// Los datos de un invitado dentro del diálogo.
class _FormularioInvitado extends StatelessWidget {
  const _FormularioInvitado({
    super.key,
    required this.numero,
    required this.fila,
    required this.enfocar,
    required this.alCambiar,
    required this.alQuitar,
  });

  final int numero;
  final _FilaInvitado fila;
  final bool enfocar;
  final VoidCallback alCambiar;
  final VoidCallback? alQuitar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final lugares = fila.numLugares;
    final lugaresMal =
        fila.lugares.text.trim().isNotEmpty &&
        (lugares == null || lugares < 1 || lugares > 50);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
      decoration: BoxDecoration(
        border: Border.all(color: tema.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Invitado $numero',
                  style: tema.textTheme.titleSmall,
                ),
              ),
              if (alQuitar != null)
                IconButton(
                  tooltip: 'Quitar invitado $numero',
                  onPressed: alQuitar,
                  icon: const Icon(Icons.close),
                ),
            ],
          ),
          TextField(
            controller: fila.nombre,
            focusNode: fila.foco,
            autofocus: enfocar,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nombre'),
            onChanged: (_) => alCambiar(),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: fila.telefono,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'WhatsApp (opcional)',
              hintText: '55 1234 5678',
            ),
            onChanged: (_) => alCambiar(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: fila.lugares,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Lugares',
                    errorText: lugaresMal ? 'De 1 a 50' : null,
                  ),
                  onChanged: (_) => alCambiar(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: fila.mesa,
                  decoration: const InputDecoration(
                    labelText: 'Mesa (opcional)',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: fila.mensaje,
            minLines: 2,
            maxLines: 4,
            maxLength: 500,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Texto personal (opcional)',
              hintText:
                  'Sale en su invitación. Ej.: Tía Rosa, sin ti no '
                  'sería lo mismo.',
            ),
          ),
        ],
      ),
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
  late final _mensaje = TextEditingController(
    text: widget.invitado.personalMessage ?? '',
  );

  @override
  void dispose() {
    for (final c in [_nombre, _telefono, _lugares, _mesa, _mensaje]) {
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
    return DialogoAether(
      titulo: const Text('Editar invitado'),
      contenido: [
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
        TextField(
          controller: _mensaje,
          minLines: 2,
          maxLines: 4,
          maxLength: 500,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Texto personal (opcional)',
            helperText: 'Sale en su invitación.',
          ),
        ),
      ],
      acciones: [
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
                  _mensaje.text.trim(),
                ))
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
