/// Reparte [total] (centavos) según [porcentajes] y fechas límite entre
/// [hoy] y 15 días antes del evento. El último pago absorbe el redondeo, así
/// la suma siempre es exactamente [total]. Función pura.
List<({int monto, DateTime vence})> repartirPlanDePagos({
  required int total,
  required List<int> porcentajes,
  required DateTime hoy,
  required DateTime fechaEvento,
}) {
  final inicio = DateTime.utc(hoy.year, hoy.month, hoy.day);
  var fin = DateTime.utc(
    fechaEvento.year,
    fechaEvento.month,
    fechaEvento.day,
  ).subtract(const Duration(days: 15));
  if (fin.isBefore(inicio)) fin = inicio;
  final n = porcentajes.length;
  final dias = fin.difference(inicio).inDays;
  var acumulado = 0;
  final partes = <({int monto, DateTime vence})>[];
  for (var i = 0; i < n; i++) {
    final monto = i == n - 1
        ? total - acumulado
        : (total * porcentajes[i] / 100).round();
    acumulado += monto;
    final desplazamiento = n == 1 ? 0 : (dias * i / (n - 1)).round();
    partes.add((
      monto: monto,
      vence: inicio.add(Duration(days: desplazamiento)),
    ));
  }
  return partes;
}
