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

  group('puedeCambiarCotizacion', () {
    test('sigue borrador → enviada → aceptada | rechazada | vencida', () {
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.borrador,
          EstadoCotizacion.enviada,
        ),
        isTrue,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.enviada,
          EstadoCotizacion.aceptada,
        ),
        isTrue,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.enviada,
          EstadoCotizacion.rechazada,
        ),
        isTrue,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.enviada,
          EstadoCotizacion.vencida,
        ),
        isTrue,
      );
    });

    test('no permite saltarse el envío ni salir de un estado final', () {
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.borrador,
          EstadoCotizacion.aceptada,
        ),
        isFalse,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.aceptada,
          EstadoCotizacion.enviada,
        ),
        isFalse,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.rechazada,
          EstadoCotizacion.aceptada,
        ),
        isFalse,
      );
      expect(
        puedeCambiarCotizacion(
          EstadoCotizacion.vencida,
          EstadoCotizacion.enviada,
        ),
        isFalse,
      );
    });
  });

  group('formatoPesos', () {
    test('redondea a pesos y quita los centavos', () {
      expect(formatoPesos(12500000), r'$125,000');
      expect(formatoPesos(12500049), r'$125,000');
      expect(formatoPesos(12500050), r'$125,001');
      expect(formatoPesos(0), r'$0');
    });
  });

  group('formatoFechaEvento', () {
    test('usa meses en español y la fecha UTC del evento', () {
      expect(formatoFechaEvento(DateTime.utc(2026, 12, 12)), '12 dic 2026');
      expect(formatoFechaEvento(DateTime.utc(2027, 1, 1)), '1 ene 2027');
    });
  });

  group('fechas', () {
    test('soloFecha descarta la hora', () {
      final fecha = soloFecha(DateTime(2026, 11, 7, 15, 30));
      expect(fecha, DateTime(2026, 11, 7));
    });

    test('esMismaFecha ignora la hora', () {
      expect(
        esMismaFecha(DateTime(2026, 11, 7, 8), DateTime(2026, 11, 7, 20)),
        isTrue,
      );
      expect(
        esMismaFecha(DateTime(2026, 11, 7), DateTime(2026, 11, 8)),
        isFalse,
      );
    });
  });
}
