import 'package:dominio/dominio.dart';
import 'package:test/test.dart';

void main() {
  test('lee comas, punto y coma y tabuladores, con campos opcionales', () {
    final r = leerInvitadosCsv(
      'Nombre,Teléfono,Lugares,Mesa\n'
      'Ana López, 55 1234 5678, 4, 3\n'
      'Beto;;2\n'
      'Carla\t5511112222\n'
      '\n',
    );

    expect(r.errores, isEmpty);
    expect(r.invitados, hasLength(3));
    expect(r.invitados[0].nombre, 'Ana López');
    expect(r.invitados[0].lugares, 4);
    expect(r.invitados[0].mesa, '3');
    expect(r.invitados[1].telefono, isNull);
    expect(r.invitados[1].lugares, 2);
    expect(r.invitados[2].telefono, '5511112222');
    expect(r.invitados[2].lugares, 1);
  });

  test('reporta las líneas inválidas sin perder las buenas', () {
    final r = leerInvitadosCsv('Ana,,2\n,5512345678\nBeto,,99');

    expect(r.invitados.map((i) => i.nombre), ['Ana']);
    expect(r.errores, [
      'Línea 2: falta el nombre.',
      'Línea 3: lugares debe ser de 1 a 50.',
    ]);
  });
}
