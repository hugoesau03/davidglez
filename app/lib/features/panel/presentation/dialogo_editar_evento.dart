import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

/// Datos editables del expediente (P5).
class DatosEvento {
  DatosEvento({
    required this.clienteNombre,
    required this.clienteTelefono,
    required this.lugar,
    required this.invitados,
    required this.notas,
    required this.coordinadorId,
  });

  final String clienteNombre;
  final String? clienteTelefono;
  final String? lugar;
  final int? invitados;
  final String? notas;
  final UuidValue? coordinadorId;
}

/// Edita cliente, lugar, invitados, comentarios y coordinador del evento.
class DialogoEditarEvento extends StatefulWidget {
  const DialogoEditarEvento({
    super.key,
    required this.evento,
    required this.equipo,
  });

  final EventDetail evento;
  final List<AppUser> equipo;

  @override
  State<DialogoEditarEvento> createState() => _DialogoEditarEventoState();
}

class _DialogoEditarEventoState extends State<DialogoEditarEvento> {
  late final _nombre = TextEditingController(text: widget.evento.clientName);
  late final _telefono = TextEditingController(
    text: widget.evento.clientPhone ?? '',
  );
  late final _lugar = TextEditingController(text: widget.evento.place ?? '');
  late final _invitados = TextEditingController(
    text: widget.evento.guests?.toString() ?? '',
  );
  late final _notas = TextEditingController(text: widget.evento.notes ?? '');
  late UuidValue? _coordinador = widget.evento.coordinatorId;

  @override
  void dispose() {
    for (final c in [_nombre, _telefono, _lugar, _invitados, _notas]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invitados = _invitados.text.trim().isEmpty
        ? null
        : int.tryParse(_invitados.text.trim());
    final valido =
        _nombre.text.trim().isNotEmpty &&
        (_invitados.text.trim().isEmpty ||
            (invitados != null && invitados >= 1 && invitados <= 5000));
    String? texto(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    return AlertDialog(
      title: const Text('Editar evento'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nombre,
              decoration: const InputDecoration(labelText: 'Cliente'),
              onChanged: (_) => setState(() {}),
            ),
            TextField(
              controller: _telefono,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'WhatsApp'),
            ),
            TextField(
              controller: _lugar,
              decoration: const InputDecoration(labelText: 'Lugar'),
            ),
            TextField(
              controller: _invitados,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Invitados'),
              onChanged: (_) => setState(() {}),
            ),
            TextField(
              controller: _notas,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Comentarios'),
            ),
            if (widget.equipo.isNotEmpty) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<UuidValue?>(
                initialValue: _coordinador,
                decoration: const InputDecoration(labelText: 'Coordinador'),
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('Sin coordinador'),
                  ),
                  for (final u in widget.equipo)
                    DropdownMenuItem(value: u.id, child: Text(u.name)),
                ],
                onChanged: (v) => setState(() => _coordinador = v),
              ),
            ],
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
              ? () => Navigator.pop(
                  context,
                  DatosEvento(
                    clienteNombre: _nombre.text.trim(),
                    clienteTelefono: texto(_telefono),
                    lugar: texto(_lugar),
                    invitados: invitados,
                    notas: texto(_notas),
                    coordinadorId: _coordinador,
                  ),
                )
              : null,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
