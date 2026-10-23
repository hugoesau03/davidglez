import 'package:flutter/material.dart';

/// Secciones del menú que todavía no están construidas.
class SeccionPendienteScreen extends StatelessWidget {
  const SeccionPendienteScreen({super.key, required this.titulo});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Center(
        child: Text(
          'Esta sección todavía no está lista.',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
