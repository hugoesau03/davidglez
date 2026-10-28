import 'package:flutter/material.dart';

/// El token del portal a partir de lo que pegó el cliente: el link completo
/// (`.../mi-evento/<token>`, con o sin más ruta) o el token solo. Nulo si no
/// parece ninguno.
String? tokenDeLinkDePortal(String entrada) {
  final texto = entrada.trim();
  if (texto.isEmpty) return null;
  final uri = Uri.tryParse(texto);
  final segmentos = uri?.pathSegments ?? const <String>[];
  final i = segmentos.indexOf('mi-evento');
  final candidato = i >= 0 && i + 1 < segmentos.length
      ? segmentos[i + 1]
      : (texto.contains('/') ? '' : texto);
  return RegExp(r'^[A-Za-z0-9_-]{20,}$').hasMatch(candidato) ? candidato : null;
}

/// "Soy cliente": el cliente entra con el link que le mandó su planeador; no
/// hay contraseña. Devuelve el token para abrir su portal.
class DialogoSoyCliente extends StatefulWidget {
  const DialogoSoyCliente({super.key});

  @override
  State<DialogoSoyCliente> createState() => _DialogoSoyClienteState();
}

class _DialogoSoyClienteState extends State<DialogoSoyCliente> {
  final _link = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _link.dispose();
    super.dispose();
  }

  void _entrar() {
    final token = tokenDeLinkDePortal(_link.text);
    if (token == null) {
      setState(
        () => _error =
            'Ese link no parece correcto. Cópialo completo del '
            'mensaje de tu planeador.',
      );
      return;
    }
    Navigator.pop(context, token);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Entrar como cliente'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pega el link que tu planeador te mandó por WhatsApp. No necesitas '
            'contraseña. Si no lo encuentras, pídele uno nuevo.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _link,
            autofocus: true,
            decoration: InputDecoration(
              labelText: 'Tu link',
              errorText: _error,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            onSubmitted: (_) => _entrar(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _entrar, child: const Text('Entrar')),
      ],
    );
  }
}
