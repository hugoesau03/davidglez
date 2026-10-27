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
  pruebasNuevas();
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

void pruebasNuevas() {
  EventSummary e(
    String cliente, {
    String tipo = 'boda',
    String? tel,
    UuidValue? coord,
    int? total,
    int? pagado,
  }) => EventSummary(
    id: UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337'),
    type: tipo,
    date: DateTime.utc(2027, 5, 10),
    status: EstadoEvento.confirmado,
    clientName: cliente,
    clientPhone: tel,
    coordinatorId: coord,
    quotedTotal: total,
    paidAmount: pagado,
  );
  final c1 = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

  test('filtra por teléfono, tipo y coordinador', () {
    final lista = [
      e('Ana', tel: '+525512345678', coord: c1),
      e('Beto', tipo: 'bautizo', tel: '+525599998888'),
    ];
    const f = FiltroEtapa.todos();
    expect(
      filtrarEventos(
        lista,
        busqueda: '1234',
        filtro: f,
      ).map((x) => x.clientName),
      ['Ana'],
    );
    expect(
      filtrarEventos(
        lista,
        busqueda: '',
        filtro: f,
        tipo: 'bautizo',
      ).map((x) => x.clientName),
      ['Beto'],
    );
    expect(
      filtrarEventos(
        lista,
        busqueda: '',
        filtro: f,
        coordinadorId: c1,
      ).map((x) => x.clientName),
      ['Ana'],
    );
  });

  test('totales y fracción pagada', () {
    final lista = [
      e('A', total: 1000, pagado: 250),
      e('B'),
      e('C', total: 500, pagado: 900),
    ];
    expect(totalCotizado(lista), 1500);
    expect(fraccionPagada(lista[0]), 0.25);
    expect(fraccionPagada(lista[1]), isNull);
    expect(fraccionPagada(lista[2]), 1.0);
  });

  test('csvDeEventos escapa comas y oculta montos si no se ven', () {
    final lista = [e('Ana, "la" mejor', total: 123456, pagado: 1000)];
    final conMontos = csvDeEventos(lista, conMontos: true).split('\n');
    expect(conMontos.first, endsWith('Cotizado,Pagado'));
    expect(conMontos.last, contains('"Ana, ""la"" mejor"'));
    expect(conMontos.last, endsWith('1234.56,10.00'));
    expect(
      csvDeEventos(lista, conMontos: false).split('\n').first,
      isNot(contains('Cotizado')),
    );
  });
}
