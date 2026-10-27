import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/panel_providers.dart';

/// Dominio donde vive la app, para armar el link del portal. En web sale de
/// la dirección actual; en nativo, de `--dart-define=PORTAL_BASE_URL=...`.
String baseDelPortal() {
  const configurada = String.fromEnvironment('PORTAL_BASE_URL');
  if (configurada.isNotEmpty) return configurada;
  return Uri.base.origin;
}

/// Genera el link del portal y deja copiarlo o mandarlo por WhatsApp. Un link
/// nuevo revoca el anterior, así que se pide confirmación antes de generarlo.
class DialogoLinkPortal extends ConsumerStatefulWidget {
  const DialogoLinkPortal({super.key, required this.evento, this.base});

  final EventDetail evento;

  /// Solo para pruebas: reemplaza [baseDelPortal].
  final String? base;

  @override
  ConsumerState<DialogoLinkPortal> createState() => _DialogoLinkPortalState();
}

class _DialogoLinkPortalState extends ConsumerState<DialogoLinkPortal> {
  String? _link;
  bool _generando = false;
  String? _error;

  Future<void> _generar() async {
    setState(() {
      _generando = true;
      _error = null;
    });
    try {
      final PortalLink resultado = await ref.read(generarLinkPortalProvider)(
        widget.evento.id,
      );
      if (!mounted) return;
      setState(() {
        _link =
            '${widget.base ?? baseDelPortal()}/mi-evento/${resultado.token}';
        _generando = false;
      });
    } on AetherException catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _generando = false;
        });
      }
    } on Object {
      if (mounted) {
        setState(() {
          _error = 'No pudimos generar el link.';
          _generando = false;
        });
      }
    }
  }

  Future<void> _copiar() async {
    final mensajes = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: _link!));
    mensajes.showSnackBar(const SnackBar(content: Text('Link copiado')));
  }

  Future<void> _whatsapp() => launchUrl(
    dom.enlaceWhatsapp(
      telefono: widget.evento.clientPhone,
      mensaje:
          'Hola ${widget.evento.clientName}, aquí está el link de tu evento: $_link',
    ),
    mode: LaunchMode.externalApplication,
  );

  @override
  Widget build(BuildContext context) {
    final link = _link;
    return AlertDialog(
      title: const Text('Link del portal'),
      content: link == null
          ? Text(
              'Se generará un link nuevo para ${widget.evento.clientName}. '
              'El link anterior, si existe, dejará de funcionar.',
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [SelectableText(link)],
            ),
      actions: [
        if (_error != null)
          Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cerrar'),
        ),
        if (link == null)
          FilledButton(
            onPressed: _generando ? null : _generar,
            child: const Text('Generar link'),
          )
        else ...[
          OutlinedButton(onPressed: _copiar, child: const Text('Copiar')),
          FilledButton(
            onPressed: _whatsapp,
            child: const Text('Enviar por WhatsApp'),
          ),
        ],
      ],
    );
  }
}
