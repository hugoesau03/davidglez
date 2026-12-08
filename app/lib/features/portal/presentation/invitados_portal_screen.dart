import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/dialogo_link_portal.dart' show baseDelPortal;
import '../../panel/presentation/seccion_invitados.dart'
    show DialogoInvitados, DialogoEditarInvitado, csvDeInvitados, etiquetaRsvp;
import '../../../shared/exportar_excel.dart';
import '../../panel/presentation/mapa_mesas.dart';
import '../data/portal_providers.dart';
import '../../../shared/widgets/contadores_invitados.dart';
import '../../../shared/sitio.dart' show baseDelSitio;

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
    this.invitacion,
  });

  /// Lo que el cliente ya personalizó de la invitación (mensaje, vestimenta y
  /// regalos); nulo si el contenedor no lo conoce.
  final DatosInvitacion? invitacion;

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

  Future<void> _mapa(BuildContext context, WidgetRef ref) async {
    await _intentar(context, () async {
      final evento = await ref.read(portalEventoProvider(token).future);
      if (!context.mounted) return null;
      await showDialog<void>(
        context: context,
        builder: (_) => Dialog.fullscreen(
          child: MapaMesas(
            eventoId: evento.eventId,
            token: token,
            soloLectura: soloLectura,
          ),
        ),
      );
      ref.invalidate(portalInvitadosProvider(token));
      return null;
    }, 'No pudimos abrir el mapa de mesas.');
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
    final r = await showDialog<(String, String?, int, String?, String)>(
      context: context,
      builder: (_) => DialogoEditarInvitado(invitado: i.guest),
    );
    if (r == null || !context.mounted) return;
    await _intentar(context, () async {
      await ref
          .read(gestionInvitadosPortalProvider)
          .actualizar(token, i.guest.id!, r.$1, r.$2, r.$3, r.$4, r.$5);
      return null;
    }, 'No pudimos guardar al invitado.');
  }

  Future<void> _personalizar(BuildContext context, WidgetRef ref) async {
    final r = await showDialog<DatosInvitacion>(
      context: context,
      builder: (_) => DialogoPersonalizarInvitacion(inicial: invitacion),
    );
    if (r == null || !context.mounted) return;
    await _intentar(context, () async {
      await ref
          .read(gestionInvitadosPortalProvider)
          .personalizarInvitacion(token, r.mensaje, r.vestimenta, r.regalos);
      return 'Invitación actualizada';
    }, 'No pudimos guardar la invitación.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lista = ref.watch(portalInvitadosProvider(token));
    final gestion = ref.read(gestionInvitadosPortalProvider);
    final tema = Theme.of(context);
    return lista.when(
      loading: () => const ListaEsqueleto(cantidad: 6, alto: 72),
      error: (_, _) => Center(
        child: EstadoError(
          mensaje: 'No pudimos cargar tus invitados.',
          alReintentar: () => ref.invalidate(portalInvitadosProvider(token)),
        ),
      ),
      data: (invitados) {
        final r = resumirInvitados(invitados);
        final repetidos = telefonosRepetidos(invitados);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (invitados.isEmpty)
              EstadoVacio(
                icono: Icons.groups_outlined,
                titulo: 'Aún no has agregado invitados.',
                mensaje: soloLectura
                    ? null
                    : 'Agrega a quienes quieres invitar. Después les mandamos '
                          'su confirmación por WhatsApp.',
                accion: soloLectura
                    ? null
                    : FilledButton.icon(
                        onPressed: () => _agregar(context, ref),
                        icon: const Icon(Icons.add),
                        label: const Text('Agregar invitados'),
                      ),
              )
            else
              ContadoresInvitados(lista: invitados, cupo: cupo),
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
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, espacio) {
                final escritorio = espacio.maxWidth >= 760;
                final anchoAccion = escritorio
                    ? (espacio.maxWidth - 24) / 3
                    : espacio.maxWidth;
                final anchoEnvio = escritorio
                    ? (espacio.maxWidth - 12) / 2
                    : espacio.maxWidth;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        if (!soloLectura && invitados.isNotEmpty)
                          SizedBox(
                            width: anchoAccion,
                            child: FilledButton.icon(
                              onPressed: () => _agregar(context, ref),
                              icon: const Icon(Icons.add),
                              label: const Text('Agregar invitados'),
                            ),
                          ),
                        SizedBox(
                          width: anchoAccion,
                          child: OutlinedButton.icon(
                            onPressed: () => _mapa(context, ref),
                            icon: const Icon(Icons.table_restaurant_outlined),
                            label: const Text('Mapa de mesas'),
                          ),
                        ),
                        if (!soloLectura)
                          SizedBox(
                            width: anchoAccion,
                            child: OutlinedButton.icon(
                              onPressed: () => _personalizar(context, ref),
                              icon: const Icon(Icons.palette_outlined),
                              label: const Text('Personalizar invitación'),
                            ),
                          ),
                      ],
                    ),
                    if (!soloLectura && invitados.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          SizedBox(
                            width: anchoEnvio,
                            child: OutlinedButton.icon(
                              onPressed: () => _intentar(context, () async {
                                final n = await gestion.enviarInvitaciones(
                                  token,
                                );
                                return n == 0
                                    ? 'No hay invitaciones nuevas por enviar.'
                                    : '$n invitaciones en camino por WhatsApp.';
                              }, 'No pudimos enviar las invitaciones.'),
                              icon: const Icon(Icons.send),
                              label: const Text('Enviar confirmaciones'),
                            ),
                          ),
                          SizedBox(
                            width: anchoEnvio,
                            child: OutlinedButton.icon(
                              onPressed: () => _intentar(context, () async {
                                final n = await gestion.recordarPendientes(
                                  token,
                                );
                                return n == 0
                                    ? 'Todos ya respondieron.'
                                    : '$n recordatorios en camino por WhatsApp.';
                              }, 'No pudimos enviar los recordatorios.'),
                              icon: const Icon(Icons.notifications_none),
                              label: const Text(
                                'Recordar a quienes no responden',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            for (final i in invitados)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: soloLectura ? null : () => _editar(context, ref, i),
                  title: Text(i.guest.name),
                  subtitle: Text(
                    '${etiquetaRsvp(i.guest.rsvp)} · '
                    '${i.guest.seatsAssigned} lugares'
                    '${i.guest.tableLabel == null ? '' : ' · Mesa ${i.guest.tableLabel}'}'
                    '${repetidos.contains(i.guest.phone) ? ' · Teléfono repetido' : ''}'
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
                      if (!soloLectura)
                        IconButton(
                          tooltip: 'Quitar invitado',
                          onPressed: () async {
                            if (!await confirmarAccion(
                                  context,
                                  titulo: '¿Quitar a ${i.guest.name}?',
                                  mensaje:
                                      'Se quitará de tu lista y su invitación '
                                      'dejará de servir.',
                                  confirmar: 'Quitar',
                                  destructiva: true,
                                ) ||
                                !context.mounted) {
                              return;
                            }
                            await _intentar(context, () async {
                              await gestion.eliminar(token, i.guest.id!);
                              return null;
                            }, 'No pudimos quitar al invitado.');
                          },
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

/// Mensaje, código de vestimenta y mesa de regalos de la invitación digital.
class DatosInvitacion {
  const DatosInvitacion({
    this.mensaje,
    this.vestimenta,
    this.regalos = const [],
  });

  final String? mensaje;
  final String? vestimenta;
  final List<String> regalos;
}

/// Links válidos para la mesa de regalos: uno por línea, http o https.
({List<String> links, String? error}) leerLinksDeRegalos(String texto) {
  final links = <String>[];
  for (final l in texto.split(String.fromCharCode(10))) {
    final t = l.trim();
    if (t.isEmpty) continue;
    final uri = Uri.tryParse(t);
    if (uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty) {
      return (
        links: links,
        error: 'Los links deben empezar con http:// o https://.',
      );
    }
    links.add(t);
  }
  if (links.length > 5) return (links: links, error: 'Agrega hasta 5 links.');
  return (links: links, error: null);
}

class DialogoPersonalizarInvitacion extends StatefulWidget {
  const DialogoPersonalizarInvitacion({super.key, this.inicial});

  final DatosInvitacion? inicial;

  @override
  State<DialogoPersonalizarInvitacion> createState() =>
      _DialogoPersonalizarInvitacionState();
}

class _DialogoPersonalizarInvitacionState
    extends State<DialogoPersonalizarInvitacion> {
  late final _mensaje = TextEditingController(text: widget.inicial?.mensaje);
  late final _vestimenta = TextEditingController(
    text: widget.inicial?.vestimenta,
  );
  late final _regalos = TextEditingController(
    text: (widget.inicial?.regalos ?? const []).join(String.fromCharCode(10)),
  );

  @override
  void dispose() {
    _mensaje.dispose();
    _vestimenta.dispose();
    _regalos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final regalos = leerLinksDeRegalos(_regalos.text);
    final valido =
        regalos.error == null &&
        _mensaje.text.length <= 500 &&
        _vestimenta.text.length <= 80;
    return DialogoAether(
      titulo: const Text('Personalizar invitación'),
      contenido: [
        TextField(
          controller: _mensaje,
          minLines: 2,
          maxLines: 5,
          maxLength: 500,
          decoration: const InputDecoration(
            labelText: 'Mensaje para tus invitados',
          ),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _vestimenta,
          maxLength: 80,
          decoration: const InputDecoration(labelText: 'Código de vestimenta'),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          controller: _regalos,
          minLines: 2,
          maxLines: 4,
          decoration: InputDecoration(
            labelText: 'Mesa de regalos (un link por línea)',
            errorText: regalos.error,
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(
                  context,
                  DatosInvitacion(
                    mensaje: _mensaje.text.trim().isEmpty
                        ? null
                        : _mensaje.text.trim(),
                    vestimenta: _vestimenta.text.trim().isEmpty
                        ? null
                        : _vestimenta.text.trim(),
                    regalos: regalos.links,
                  ),
                )
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
