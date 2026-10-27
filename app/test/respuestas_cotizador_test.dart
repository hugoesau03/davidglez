import 'package:aether_app/features/portal/domain/respuestas_cotizador.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter_test/flutter_test.dart';

UuidValue _id(int n) => UuidValue.fromString(
  '01a1662e-18a6-7d46-ab6f-34358e4a00${n.toString().padLeft(2, '0')}',
);

void main() {
  const base = RespuestasCotizador(invitados: 100);

  test('alternar una categoría la agrega y la quita', () {
    final con = base.alternarCategoria(_id(1));
    expect(con.categorias, {_id(1)});
    expect(con.alternarCategoria(_id(1)).categorias, isEmpty);
    expect(base.categorias, isEmpty, reason: 'el original no cambia');
  });

  test('elegir única reemplaza la opción anterior del mismo campo', () {
    final r = base.elegirUnica(_id(2), _id(3)).elegirUnica(_id(2), _id(4));
    expect(r.unica, {_id(2): _id(4)});
  });

  test('alternar múltiple suma y resta opciones', () {
    final r = base
        .alternarMultiple(_id(2), _id(3))
        .alternarMultiple(_id(2), _id(4));
    expect(r.multiple[_id(2)], {_id(3), _id(4)});
    expect(r.alternarMultiple(_id(2), _id(3)).multiple[_id(2)], {_id(4)});
  });

  test('fijar cantidad en 0 quita la opción', () {
    final r = base.fijarCantidad(_id(2), _id(3), 2);
    expect(r.cantidadDe(_id(2), _id(3)), 2);
    expect(r.fijarCantidad(_id(2), _id(3), 0).cantidadDe(_id(2), _id(3)), 0);
  });

  test('aSolicitud usa ids como texto y omite respuestas vacías', () {
    final r = base
        .conInvitados(120)
        .alternarCategoria(_id(1))
        .elegirUnica(_id(2), _id(3))
        .alternarMultiple(_id(5), _id(6))
        .alternarMultiple(_id(5), _id(6))
        .fijarCantidad(_id(7), _id(8), 3);

    final s = r.aSolicitud(
      formId: _id(9),
      fechaEvento: DateTime.utc(2027, 5, 8),
      tipoEvento: 'boda',
    );

    expect(s.guests, 120);
    expect(s.selectedCategoryIds, [_id(1)]);
    expect(s.singleAnswers, {'${_id(2)}': _id(3)});
    expect(s.multipleAnswers, isEmpty);
    expect(s.quantityAnswers, {
      '${_id(7)}': {'${_id(8)}': 3},
    });
    expect(s.eventType, 'boda');
  });
}
