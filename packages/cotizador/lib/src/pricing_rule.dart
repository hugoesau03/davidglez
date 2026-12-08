enum TipoPricingRule {
  recargoPorcentaje,
  descuentoPorcentaje,
  descuentoFijo,
  minimoCompra,
}

/// Regla de precio de un tenant (`pricing_rules`, ver CLAUDE.md sección 6).
///
/// El filtrado por zona ocurre antes de llamar a `cotizar`: quien construye
/// la lista de [PricingRule] ya descarta las reglas que no aplican a la zona
/// del evento, para que el motor siga siendo una función pura sin depender
/// de datos externos a su firma.
class PricingRule {
  const PricingRule({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.orden,
    this.valorPorcentaje,
    this.valorFijo,
    this.diasSemana,
    this.tiposEvento,
    this.vigenciaInicio,
    this.vigenciaFin,
  });

  final String id;
  final String nombre;
  final TipoPricingRule tipo;

  /// Orden de aplicación sobre el subtotal acumulado; menor primero.
  final int orden;

  /// Fracción (0.10 = 10%). Usado por `recargoPorcentaje` y `descuentoPorcentaje`.
  final double? valorPorcentaje;

  /// Centavos. Usado por `descuentoFijo` (monto a descontar) y
  /// `minimoCompra` (monto mínimo del evento).
  final int? valorFijo;

  /// `DateTime.monday`..`DateTime.sunday`. Nulo o vacío = aplica cualquier día.
  final Set<int>? diasSemana;

  /// Nulo = aplica a cualquier tipo de evento.
  final Set<String>? tiposEvento;

  final DateTime? vigenciaInicio;
  final DateTime? vigenciaFin;

  bool aplicaA({required DateTime fechaEvento, required String tipoEvento}) {
    if (tiposEvento != null && !tiposEvento!.contains(tipoEvento)) return false;
    if (diasSemana != null &&
        diasSemana!.isNotEmpty &&
        !diasSemana!.contains(fechaEvento.weekday)) {
      return false;
    }
    if (vigenciaInicio != null && fechaEvento.isBefore(vigenciaInicio!)) {
      return false;
    }
    if (vigenciaFin != null && fechaEvento.isAfter(vigenciaFin!)) return false;
    return true;
  }
}
