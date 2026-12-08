import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

/// Estado de cierre del día elegido en la agenda: cerrado (con su nota) o
/// abierto, y el botón para cambiarlo si quien mira es el admin. Los días solo
/// se cierran a mano; ningún evento los cierra solo.
class AvisoCierreDia extends StatelessWidget {
  const AvisoCierreDia({
    super.key,
    required this.cierre,
    required this.puedeCambiar,
    required this.alCerrar,
    required this.alAbrir,
  });

  final ClosedDay? cierre;
  final bool puedeCambiar;
  final VoidCallback alCerrar;
  final VoidCallback alAbrir;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final c = cierre;
    if (c == null) {
      if (!puedeCambiar) return const SizedBox.shrink();
      return Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          onPressed: alCerrar,
          icon: const Icon(Icons.lock_outline),
          label: const Text('Cerrar día'),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      decoration: BoxDecoration(
        color: colores.errorContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.lock, color: colores.onErrorContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Día cerrado',
                  style: tema.textTheme.titleSmall?.copyWith(
                    color: colores.onErrorContainer,
                  ),
                ),
                Text(
                  c.note ?? 'En tu página web sale ocupado.',
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: colores.onErrorContainer,
                  ),
                ),
              ],
            ),
          ),
          if (puedeCambiar)
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: colores.onErrorContainer,
              ),
              onPressed: alAbrir,
              icon: const Icon(Icons.lock_open),
              label: const Text('Abrir día'),
            ),
        ],
      ),
    );
  }
}

/// Pide una nota opcional para cerrar el día. Devuelve la nota (vacía si no
/// se escribió) o null si se canceló.
class DialogoCerrarDia extends StatefulWidget {
  const DialogoCerrarDia({super.key, required this.titulo});

  final String titulo;

  @override
  State<DialogoCerrarDia> createState() => _DialogoCerrarDiaState();
}

class _DialogoCerrarDiaState extends State<DialogoCerrarDia> {
  final _nota = TextEditingController();

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DialogoAether(
      icono: const Icon(Icons.lock_outline),
      titulo: Text('¿Cerrar ${widget.titulo}?'),
      contenido: [
        const Text(
          'En tu página web este día saldrá ocupado. Puedes abrirlo '
          'cuando quieras.',
        ),
        TextField(
          controller: _nota,
          maxLength: 200,
          decoration: const InputDecoration(
            labelText: 'Nota (opcional, solo la ve tu equipo)',
            hintText: 'Ej. Boda de Ana y Luis',
          ),
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _nota.text.trim()),
          child: const Text('Cerrar día'),
        ),
      ],
      ancho: 400,
    );
  }
}
