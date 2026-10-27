import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/etiquetas_evento.dart';
import '../../portal/presentation/portal_screen.dart' show colorDeMarca;
import '../data/invitados_providers.dart';

/// Invitación digital: el invitado ve el evento, confirma su asistencia y,
/// si confirmó, recibe el QR de entrada. Sin cuenta ni contraseña.
class InvitadoScreen extends ConsumerWidget {
  const InvitadoScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invitacion = ref.watch(invitacionProvider(token));
    return invitacion.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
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
          familiaFuente: null,
          paleta: PaletaMarca(
            primario:
                colorDeMarca(i.primaryColor) ?? const PaletaMarca().primario,
            acento: const PaletaMarca().acento,
          ),
        ),
        child: _Invitacion(token: token, invitacion: i),
      ),
    );
  }
}

class _Invitacion extends ConsumerStatefulWidget {
  const _Invitacion({required this.token, required this.invitacion});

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
                'Te invitamos a ${etiquetaTipoEvento(i.eventType).toLowerCase()}',
                style: tema.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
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
              const SizedBox(height: 16),
              if (confirmado) ...[
                Text(
                  '¡Gracias por confirmar! '
                  '${i.seatsConfirmed == 1 ? 'Irás tú' : 'Irán ${i.seatsConfirmed} personas'}.',
                  style: tema.textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Center(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(12),
                    child: QrImageView(data: i.token, size: 220),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Muestra este código en la entrada.',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodyMedium,
                ),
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
