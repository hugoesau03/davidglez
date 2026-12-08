import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/etiquetas_evento.dart';
import '../../portal/presentation/portal_screen.dart' show colorDeMarca;
import '../../panel/presentation/seccion_programa.dart' show horaDeMinutos;
import '../../portal/data/portal_providers.dart' show abrirUrlProvider;
import '../data/invitados_providers.dart';

/// Invitación digital: el invitado ve el evento, confirma su asistencia y,
/// si confirmó, recibe el QR de entrada. Sin cuenta ni contraseña.
class InvitadoScreen extends ConsumerWidget {
  const InvitadoScreen({super.key, required this.token, this.hoy});

  final String token;

  /// Solo para pruebas: fecha de "hoy" para la cuenta regresiva.
  final DateTime? hoy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invitacion = ref.watch(invitacionProvider(token));
    return invitacion.when(
      skipLoadingOnReload: true,
      skipError: true,
      loading: () =>
          const Scaffold(body: ListaEsqueleto(cantidad: 4, alto: 110)),
      error: (e, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              e is AetherException
                  ? e.message
                  : 'No pudimos cargar tu invitación. Intenta de nuevo.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      data: (i) => Theme(
        data: temaAether(
          brillo: Theme.of(context).brightness,
          familiaFuente: fuenteDelTema(context),
          paleta: PaletaMarca(
            primario:
                colorDeMarca(i.primaryColor) ?? const PaletaMarca().primario,
            acento: const PaletaMarca().acento,
          ),
        ),
        child: _Invitacion(
          token: token,
          invitacion: i,
          hoy: hoy ?? DateTime.now(),
        ),
      ),
    );
  }
}

class _Invitacion extends ConsumerStatefulWidget {
  const _Invitacion({
    required this.token,
    required this.invitacion,
    required this.hoy,
  });

  final DateTime hoy;

  final String token;
  final Invitacion invitacion;

  @override
  ConsumerState<_Invitacion> createState() => _InvitacionState();
}

class _InvitacionState extends ConsumerState<_Invitacion> {
  late int _personas =
      widget.invitacion.seatsConfirmed != null &&
          widget.invitacion.seatsConfirmed! > 0
      ? widget.invitacion.seatsConfirmed!
      : widget.invitacion.seatsAssigned;

  Future<void> _responder(bool asistira) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await ref.read(responderRsvpProvider)(
        widget.token,
        asistira,
        asistira ? _personas : 0,
      );
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar tu respuesta.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final i = widget.invitacion;
    final tema = Theme.of(context);
    final confirmado = i.rsvp == EstadoRsvp.confirmado;
    final declinado = i.rsvp == EstadoRsvp.noAsistira;
    return Scaffold(
      appBar: AppBar(title: Text(i.tenantName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Hola, ${i.guestName}', style: tema.textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(
                'Te invitamos a ${(i.eventTypeName ?? etiquetaTipoEvento(i.eventType)).toLowerCase()}',
                style: tema.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                dom.textoDiasParaEvento(dom.diasParaEvento(i.date, widget.hoy)),
                style: tema.textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              // Lo que el anfitrión le escribió solo a este invitado.
              if (i.personalMessage != null) ...[
                Card(
                  color: tema.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.favorite_outline,
                          color: tema.colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            i.personalMessage!,
                            style: tema.textTheme.bodyLarge?.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.event),
                      title: Text(dom.formatoFechaEvento(i.date)),
                    ),
                    if (i.place != null)
                      ListTile(
                        leading: const Icon(Icons.place),
                        title: Text(i.place!),
                      ),
                    ListTile(
                      leading: const Icon(Icons.chair_alt),
                      title: Text(
                        i.seatsAssigned == 1
                            ? '1 lugar para ti'
                            : '${i.seatsAssigned} lugares para ti',
                      ),
                    ),
                  ],
                ),
              ),
              if (i.message != null) ...[
                const SizedBox(height: 12),
                Text(i.message!, style: tema.textTheme.bodyLarge),
              ],
              if (i.dressCode != null) ...[
                const SizedBox(height: 8),
                Text('Vestimenta: ${i.dressCode}'),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final link in i.giftLinks)
                    OutlinedButton.icon(
                      onPressed: () =>
                          ref.read(abrirUrlProvider)(Uri.parse(link)),
                      icon: const Icon(Icons.card_giftcard),
                      label: Text('Mesa de regalos (${Uri.parse(link).host})'),
                    ),
                  if (i.place != null)
                    OutlinedButton.icon(
                      onPressed: () =>
                          ref.read(abrirUrlProvider)(enlaceDeMapa(i.place!)),
                      icon: const Icon(Icons.map_outlined),
                      label: const Text('Cómo llegar'),
                    ),
                  OutlinedButton.icon(
                    onPressed: () => ref.read(abrirUrlProvider)(
                      enlaceDeCalendario(
                        titulo:
                            '${(i.eventTypeName ?? etiquetaTipoEvento(i.eventType))} · '
                            '${i.tenantName}',
                        fecha: i.date,
                        lugar: i.place,
                      ),
                    ),
                    icon: const Icon(Icons.event_available_outlined),
                    label: const Text('Agregar al calendario'),
                  ),
                ],
              ),
              if (i.program.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Programa', style: tema.textTheme.titleMedium),
                Card(
                  child: Column(
                    children: [
                      for (final p in i.program)
                        ListTile(
                          dense: true,
                          leading: Text(horaDeMinutos(p.minuteOfDay)),
                          title: Text(p.title),
                          subtitle: p.notes == null ? null : Text(p.notes!),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (confirmado) ...[
                Text(
                  '¡Gracias por confirmar! '
                  '${i.seatsConfirmed == 1 ? 'Irás tú' : 'Irán ${i.seatsConfirmed} personas'}.',
                  style: tema.textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                _PaseQr(invitacion: i),
                const SizedBox(height: 16),
              ] else if (declinado)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Avisaste que no podrás asistir. Si cambias de opinión, '
                    'confirma aquí abajo.',
                    style: tema.textTheme.bodyLarge,
                  ),
                ),
              if (i.seatsAssigned > 1)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('¿Cuántos asistirán?'),
                    IconButton(
                      tooltip: 'Menos',
                      onPressed: _personas > 1
                          ? () => setState(() => _personas--)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$_personas', style: tema.textTheme.titleMedium),
                    IconButton(
                      tooltip: 'Más',
                      onPressed: _personas < i.seatsAssigned
                          ? () => setState(() => _personas++)
                          : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              FilledButton(
                onPressed: () => _responder(true),
                child: Text(
                  confirmado ? 'Actualizar mi confirmación' : 'Sí asistiré',
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: declinado ? null : () => _responder(false),
                child: const Text('No podré asistir'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Link de Google Maps para buscar [lugar].
Uri enlaceDeMapa(String lugar) =>
    Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': lugar});

/// Link para agregar el evento al calendario de Google (día completo).
Uri enlaceDeCalendario({
  required String titulo,
  required DateTime fecha,
  String? lugar,
}) {
  String ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}'
      '${d.month.toString().padLeft(2, '0')}'
      '${d.day.toString().padLeft(2, '0')}';
  final dia = DateTime.utc(fecha.year, fecha.month, fecha.day);
  return Uri.https('calendar.google.com', '/calendar/render', {
    'action': 'TEMPLATE',
    'text': titulo,
    'dates': '${ymd(dia)}/${ymd(dia.add(const Duration(days: 1)))}',
    'location': ?lugar,
  });
}

/// I3 · Pase de entrada: QR grande con los datos de la invitación.
class _PaseQr extends StatelessWidget {
  const _PaseQr({required this.invitacion});

  final Invitacion invitacion;

  @override
  Widget build(BuildContext context) {
    final i = invitacion;
    final tema = Theme.of(context);
    final personas = i.seatsConfirmed ?? i.seatsAssigned;
    final qr = dom.datosQrInvitado(i.token, i.tableLabel);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Tu pase de entrada', style: tema.textTheme.titleMedium),
            const SizedBox(height: 12),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: QrImageView(
                key: ValueKey(qr),
                data: qr,
                size: 220,
              ),
            ),
            const SizedBox(height: 12),
            Text(i.guestName, style: tema.textTheme.titleSmall),
            Text(personas == 1 ? '1 persona' : '$personas personas'),
            if (i.tableLabel != null) Text('Mesa ${i.tableLabel}'),
            Text(
              '${(i.eventTypeName ?? etiquetaTipoEvento(i.eventType))} · '
              '${dom.formatoFechaEvento(i.date)}'
              '${i.place == null ? '' : ' · ${i.place}'}',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Muestra este código en la entrada.',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
