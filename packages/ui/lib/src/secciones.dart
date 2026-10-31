import 'package:flutter/material.dart';

/// Título de una sección de pantalla con el espaciado del sistema (24 arriba,
/// 8 abajo). Se anuncia como encabezado a los lectores de pantalla.
class TituloSeccion extends StatelessWidget {
  const TituloSeccion(
    this.texto, {
    super.key,
    this.accion,
    this.primero = false,
  });

  final String texto;

  /// Acción opcional a la derecha (p. ej. "Ver todo").
  final Widget? accion;

  /// Sin espacio arriba: es lo primero de la pantalla.
  final bool primero;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: primero ? 0 : 24, bottom: 8),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(texto, style: Theme.of(context).textTheme.titleMedium),
          ),
        ),
        ?accion,
      ],
    ),
  );
}

/// Estado vacío: qué falta y, si se puede, qué hacer. Nunca una tarjeta en
/// blanco.
class EstadoVacio extends StatelessWidget {
  const EstadoVacio({
    super.key,
    required this.icono,
    required this.titulo,
    this.mensaje,
    this.accion,
  });

  final IconData icono;
  final String titulo;
  final String? mensaje;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            Icon(icono, size: 40, color: tema.colorScheme.secondary),
            const SizedBox(height: 12),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: tema.textTheme.titleMedium,
            ),
            if (mensaje != null) ...[
              const SizedBox(height: 4),
              Text(
                mensaje!,
                textAlign: TextAlign.center,
                style: tema.textTheme.bodyMedium?.copyWith(
                  color: tema.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if (accion != null) ...[const SizedBox(height: 16), accion!],
          ],
        ),
      ),
    );
  }
}

/// Pregunta antes de una acción importante o que no se puede deshacer.
/// Devuelve `true` solo si la persona confirma.
Future<bool> confirmarAccion(
  BuildContext context, {
  required String titulo,
  required String mensaje,
  required String confirmar,
  bool destructiva = false,
}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (context) {
      final cs = Theme.of(context).colorScheme;
      return AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: destructiva
                ? FilledButton.styleFrom(
                    backgroundColor: cs.error,
                    foregroundColor: cs.onError,
                    side: BorderSide.none,
                  )
                : null,
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmar),
          ),
        ],
      );
    },
  );
  return r ?? false;
}

/// Error al cargar: qué pasó, cómo resolverlo y un botón para reintentar.
class EstadoError extends StatelessWidget {
  const EstadoError({
    super.key,
    required this.mensaje,
    required this.alReintentar,
    this.ayuda = 'Revisa tu conexión e intenta de nuevo.',
  });

  final String mensaje;
  final String ayuda;
  final VoidCallback alReintentar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.cloud_off_outlined,
            size: 40,
            color: tema.colorScheme.error,
          ),
          const SizedBox(height: 12),
          Text(
            mensaje,
            textAlign: TextAlign.center,
            style: tema.textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            ayuda,
            textAlign: TextAlign.center,
            style: tema.textTheme.bodyMedium?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: alReintentar,
            icon: const Icon(Icons.refresh),
            label: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }
}

/// Encabezado de una tarjeta con acciones: el título y la acción principal
/// en una línea, y las secundarias debajo, acomodándose al ancho. Así el
/// título nunca se aplasta en celular.
class EncabezadoTarjeta extends StatelessWidget {
  const EncabezadoTarjeta(
    this.titulo, {
    super.key,
    this.accion,
    this.secundarias = const [],
  });

  final String titulo;
  final Widget? accion;
  final List<Widget> secundarias;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  titulo,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            ?accion,
          ],
        ),
        if (secundarias.isNotEmpty)
          Wrap(spacing: 4, runSpacing: 4, children: secundarias),
      ],
    ),
  );
}
