import 'package:aether_app/features/panel/presentation/filtro_eventos.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter_test/flutter_test.dart';

EventSummary _e(String cliente, EstadoEvento estado, {String? lugar}) =>
    EventSummary(
      id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
      type: 'boda',
      date: DateTime.utc(2026, 12, 12),
      place: lugar,
      status: estado,
      clientName: cliente,
    );

void main() {
  final lista = [
    _e('Ana López', EstadoEvento.confirmado, lugar: 'Jardín Las Rosas'),
    _e('Luis Pérez', EstadoEvento.prospecto),
    _e('Marta Ruiz', EstadoEvento.realizado),
    _e('Pedro Gil', EstadoEvento.perdido),
  ];

  test('por defecto muestra solo los eventos activos', () {
    final r = filtrarEventos(
      lista,
      busqueda: '',
      filtro: const FiltroEtapa.activos(),
    );
    expect(r.map((e) => e.clientName), ['Ana López', 'Luis Pérez']);
  });

  test('Todos incluye realizados y perdidos', () {
    final r = filtrarEventos(
      lista,
      busqueda: '',
      filtro: const FiltroEtapa.todos(),
    );
    expect(r, hasLength(4));
  });

  test('una etapa muestra solo esa etapa', () {
    final r = filtrarEventos(
      lista,
      busqueda: '',
      filtro: const FiltroEtapa.etapa(EstadoEvento.perdido),
    );
    expect(r.single.clientName, 'Pedro Gil');
  });

  test('busca por cliente o lugar sin importar mayúsculas', () {
    const todos = FiltroEtapa.todos();
    expect(
      filtrarEventos(lista, busqueda: 'LUIS', filtro: todos).single.clientName,
      'Luis Pérez',
    );
    expect(
      filtrarEventos(lista, busqueda: 'rosas', filtro: todos).single.clientName,
      'Ana López',
    );
  });
}
