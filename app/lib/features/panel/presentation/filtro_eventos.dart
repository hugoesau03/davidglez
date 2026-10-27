import 'package:aether_client/aether_client.dart';

/// Filtro por etapa de la lista de eventos: "Activos" (por defecto), "Todos"
/// o una sola etapa.
class FiltroEtapa {
  const FiltroEtapa.activos() : etapa = null, todos = false;
  const FiltroEtapa.todos() : etapa = null, todos = true;
  const FiltroEtapa.etapa(EstadoEvento this.etapa) : todos = false;

  final EstadoEvento? etapa;
  final bool todos;

  bool admite(EstadoEvento estado) {
    if (todos) return true;
    if (etapa != null) return estado == etapa;
    return estado != EstadoEvento.realizado && estado != EstadoEvento.perdido;
  }

  @override
  bool operator ==(Object other) =>
      other is FiltroEtapa && other.etapa == etapa && other.todos == todos;

  @override
  int get hashCode => Object.hash(etapa, todos);
}

/// Eventos que cumplen el filtro y contienen [busqueda] (sin importar
/// mayúsculas) en el nombre del cliente o en el lugar.
List<EventSummary> filtrarEventos(
  List<EventSummary> eventos, {
  required String busqueda,
  required FiltroEtapa filtro,
  String? tipo,
  UuidValue? coordinadorId,
}) {
  final texto = busqueda.trim().toLowerCase();
  final digitos = texto.replaceAll(RegExp(r'\D'), '');
  return [
    for (final e in eventos)
      if (filtro.admite(e.status) &&
          (tipo == null || e.type == tipo) &&
          (coordinadorId == null || e.coordinatorId == coordinadorId) &&
          (texto.isEmpty ||
              e.clientName.toLowerCase().contains(texto) ||
              (e.place?.toLowerCase().contains(texto) ?? false) ||
              (digitos.length >= 3 &&
                  (e.clientPhone?.contains(digitos) ?? false))))
        e,
  ];
}

/// Suma de lo cotizado en [eventos] (centavos); ignora los que no tienen.
int totalCotizado(List<EventSummary> eventos) =>
    eventos.fold<int>(0, (s, e) => s + (e.quotedTotal ?? 0));

/// Fracción pagada del evento (0 a 1); nula si no hay total o no se ve.
double? fraccionPagada(EventSummary e) {
  final total = e.quotedTotal;
  final pagado = e.paidAmount;
  if (total == null || total <= 0 || pagado == null) return null;
  return (pagado / total).clamp(0.0, 1.0);
}

String _celda(String? v) {
  final t = v ?? '';
  return t.contains(RegExp(r'[",\n]')) ? '"${t.replaceAll('"', '""')}"' : t;
}

/// Lista de eventos como CSV (se pega directo en Excel). Los montos van en
/// pesos y solo si quien exporta puede verlos.
String csvDeEventos(List<EventSummary> eventos, {required bool conMontos}) {
  final filas = <String>[
    [
      'Cliente',
      'Teléfono',
      'Tipo',
      'Fecha',
      'Lugar',
      'Invitados',
      'Etapa',
      'Coordinador',
      if (conMontos) ...['Cotizado', 'Pagado'],
    ].join(','),
    for (final e in eventos)
      [
        _celda(e.clientName),
        _celda(e.clientPhone),
        _celda(e.type),
        e.date.toIso8601String().substring(0, 10),
        _celda(e.place),
        '${e.guests ?? ''}',
        e.status.name,
        _celda(e.coordinatorName),
        if (conMontos) ...[
          ((e.quotedTotal ?? 0) / 100).toStringAsFixed(2),
          ((e.paidAmount ?? 0) / 100).toStringAsFixed(2),
        ],
      ].join(','),
  ];
  return filas.join('\n');
}
