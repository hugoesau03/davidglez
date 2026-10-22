import 'package:dominio/dominio.dart';
import 'package:test/test.dart';

void main() {
  group('formatoMxn', () {
    test('formatea miles y centavos', () {
      expect(formatoMxn(350000), r'$3,500.00');
      expect(formatoMxn(100), r'$1.00');
      expect(formatoMxn(123456789), r'$1,234,567.89');
    });

    test('formatea cero y negativos', () {
      expect(formatoMxn(0), r'$0.00');
      expect(formatoMxn(-5000), r'-$50.00');
    });
  });

  group('estadosQueBloqueanFecha', () {
    test('solo confirmado, en planeación y realizado bloquean la fecha', () {
      expect(estadosQueBloqueanFecha, {
        EstadoEvento.confirmado,
        EstadoEvento.enPlaneacion,
        EstadoEvento.realizado,
      });
      expect(estadosQueBloqueanFecha.contains(EstadoEvento.prospecto), isFalse);
      expect(estadosQueBloqueanFecha.contains(EstadoEvento.perdido), isFalse);
    });
  });

  group('fechas', () {
    test('soloFecha descarta la hora', () {
      final fecha = soloFecha(DateTime(2026, 11, 7, 15, 30));
      expect(fecha, DateTime(2026, 11, 7));
    });

    test('esMismaFecha ignora la hora', () {
      expect(esMismaFecha(DateTime(2026, 11, 7, 8), DateTime(2026, 11, 7, 20)), isTrue);
      expect(esMismaFecha(DateTime(2026, 11, 7), DateTime(2026, 11, 8)), isFalse);
    });
  });
}
