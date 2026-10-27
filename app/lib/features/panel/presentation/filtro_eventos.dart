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
}) {
  final texto = busqueda.trim().toLowerCase();
  return [
    for (final e in eventos)
      if (filtro.admite(e.status) &&
          (texto.isEmpty ||
              e.clientName.toLowerCase().contains(texto) ||
              (e.place?.toLowerCase().contains(texto) ?? false)))
        e,
  ];
}
