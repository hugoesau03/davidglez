import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

/// Si ya aceptaron la cotización el planeador y el cliente. El planeador la
/// acepta al enviarla o al aprobar la propuesta del cliente; el cliente, al
/// aceptarla o al mandar la propuesta que el planeador aprobó. Se ve igual en
/// el panel y en el portal.
class AceptacionCotizacion extends StatelessWidget {
  const AceptacionCotizacion({
    super.key,
    required this.estado,
    this.vistaCliente = false,
  });

  final EstadoCotizacion estado;

  /// En el portal el cliente es "Tú".
  final bool vistaCliente;

  @override
  Widget build(BuildContext context) {
    final planeador = switch (estado) {
      EstadoCotizacion.borrador => _Paso.pendiente,
      _ => _Paso.listo,
    };
    final cliente = switch (estado) {
      EstadoCotizacion.aceptada => _Paso.listo,
      EstadoCotizacion.rechazada => _Paso.rechazo,
      EstadoCotizacion.vencida => _Paso.vencio,
      _ => _Paso.pendiente,
    };
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _Indicador(
          quien: vistaCliente ? 'Tu planeador' : 'Planeador',
          paso: planeador,
        ),
        _Indicador(
          quien: vistaCliente ? 'Tú' : 'Cliente',
          paso: cliente,
          tu: vistaCliente,
        ),
      ],
    );
  }
}

enum _Paso { pendiente, listo, rechazo, vencio }

class _Indicador extends StatelessWidget {
  const _Indicador({required this.quien, required this.paso, this.tu = false});

  final String quien;
  final _Paso paso;

  /// Habla de "tú": "aceptaste", "rechazaste".
  final bool tu;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final (icono, texto, color) = switch (paso) {
      _Paso.listo => (
        Icons.check_circle,
        tu ? 'aceptaste' : 'aceptó',
        colores.primary,
      ),
      _Paso.pendiente => (
        Icons.schedule,
        'pendiente',
        colores.onSurfaceVariant,
      ),
      _Paso.rechazo => (
        Icons.cancel,
        tu ? 'rechazaste' : 'rechazó',
        colores.error,
      ),
      _Paso.vencio => (Icons.timer_off, 'venció', colores.onSurfaceVariant),
    };
    return Semantics(
      label: '$quien: $texto',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color.withValues(alpha: 0.6)),
          color: paso == _Paso.listo ? color.withValues(alpha: 0.1) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 18, color: color),
            const SizedBox(width: 6),
            Text(
              '$quien $texto',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
