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

    test('no permite saltarse el envío ni reabrir una aceptada', () {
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
    });

    test('una rechazada o vencida puede volver a enviada', () {
      for (final estado in [
        EstadoCotizacion.rechazada,
        EstadoCotizacion.vencida,
      ]) {
        expect(
          puedeCambiarCotizacion(estado, EstadoCotizacion.enviada),
          isTrue,
        );
      }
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

  group('diasParaEvento', () {
    test('cuenta días de calendario sin importar la hora', () {
      final hoy = DateTime(2026, 10, 26, 23, 30);
      expect(diasParaEvento(DateTime.utc(2026, 10, 26), hoy), 0);
      expect(diasParaEvento(DateTime.utc(2026, 12, 12), hoy), 47);
      expect(diasParaEvento(DateTime.utc(2026, 10, 20), hoy), -6);
    });

    test('lo describe en palabras', () {
      expect(textoDiasParaEvento(0), 'Hoy');
      expect(textoDiasParaEvento(1), 'Mañana');
      expect(textoDiasParaEvento(12), 'En 12 días');
      expect(textoDiasParaEvento(-1), 'Ayer');
      expect(textoDiasParaEvento(-3), 'Hace 3 días');
    });

    test('la hora va en formato de 12 horas', () {
      expect(formatoHora(17, 0), '5:00 pm');
      expect(formatoHora(9, 5), '9:05 am');
      expect(formatoHora(12, 30), '12:30 pm');
      expect(formatoHora(0, 15), '12:15 am');
    });

    test('la duración en horas y minutos', () {
      expect(formatoDuracion(30), '30 min');
      expect(formatoDuracion(60), '1 h');
      expect(formatoDuracion(90), '1 h 30 min');
      expect(formatoDuracion(180), '3 h');
    });
  });

  group('etapas del evento', () {
    test('permite avanzar, perder antes de confirmar y reabrir', () {
      expect(
        puedeCambiarEvento(EstadoEvento.prospecto, EstadoEvento.cotizado),
        isTrue,
      );
      expect(
        puedeCambiarEvento(EstadoEvento.cotizado, EstadoEvento.perdido),
        isTrue,
      );
      expect(
        puedeCambiarEvento(EstadoEvento.perdido, EstadoEvento.cotizado),
        isTrue,
      );
    });

    test('no permite saltos hacia atrás ni perder un evento confirmado', () {
      expect(
        puedeCambiarEvento(EstadoEvento.confirmado, EstadoEvento.perdido),
        isFalse,
      );
      expect(
        puedeCambiarEvento(EstadoEvento.realizado, EstadoEvento.prospecto),
        isFalse,
      );
      expect(
        puedeCambiarEvento(EstadoEvento.cotizado, EstadoEvento.cotizado),
        isFalse,
      );
    });

    test('siguienteEtapa sigue el flujo normal', () {
      expect(siguienteEtapa(EstadoEvento.prospecto), EstadoEvento.cotizado);
      expect(siguienteEtapa(EstadoEvento.enPlaneacion), EstadoEvento.realizado);
      expect(siguienteEtapa(EstadoEvento.realizado), isNull);
      expect(siguienteEtapa(EstadoEvento.perdido), isNull);
    });
  });

  group('teléfonos', () {
    test('normaliza a E.164', () {
      expect(normalizarTelefono('55 1234 5678'), '+525512345678');
      expect(normalizarTelefono('(55) 1234-5678'), '+525512345678');
      expect(normalizarTelefono('525512345678'), '+525512345678');
      expect(normalizarTelefono('5215512345678'), '+525512345678');
      expect(normalizarTelefono('+1 415 555 2671'), '+14155552671');
    });

    test('rechaza lo que no parece un teléfono', () {
      expect(normalizarTelefono(null), isNull);
      expect(normalizarTelefono('12345'), isNull);
      expect(normalizarTelefono('hola'), isNull);
    });

    test('arma el link de WhatsApp con el mensaje', () {
      final link = enlaceWhatsapp(telefono: '5512345678', mensaje: 'Hola Ana');
      expect(link.toString(), 'https://wa.me/525512345678?text=Hola+Ana');
      expect(
        enlaceWhatsapp(mensaje: 'Hola').toString(),
        'https://wa.me?text=Hola',
      );
    });
  });

  test('fechaParaServidor conserva el día elegido sin importar la hora', () {
    expect(
      fechaParaServidor(DateTime(2026, 11, 5, 23, 59)),
      DateTime.utc(2026, 11, 5),
    );
  });

  group('contraste de la marca', () {
    test('lee colores #RRGGBB y descarta lo inválido', () {
      expect(colorHexAEntero('#C2185B'), 0xC2185B);
      expect(colorHexAEntero('C2185B'), isNull);
      expect(colorHexAEntero(null), isNull);
    });

    test('blanco contra negro es 21 y contra sí mismo es 1', () {
      expect(razonDeContraste(0xFFFFFF, 0x000000), closeTo(21, 0.01));
      expect(razonDeContraste(0x336699, 0x336699), closeTo(1, 0.001));
    });

    test('avisa de colores claros donde el texto blanco no se lee', () {
      expect(legibleConTextoBlanco('#5F4EF4'), isTrue);
      expect(legibleConTextoBlanco('#FFF59D'), isFalse);
      expect(legibleConTextoBlanco(null), isTrue);
      expect(legibleConTextoBlanco('rojo'), isTrue);
    });
  });

  group('montos escritos', () {
    test('convierte pesos a centavos', () {
      expect(centavosDeTexto('350'), 35000);
      expect(centavosDeTexto(r'$1,500.50'), 150050);
      expect(centavosDeTexto('12.5'), 1250);
      expect(centavosDeTexto(' 0 '), 0);
    });

    test('rechaza lo que no es un monto', () {
      expect(centavosDeTexto(null), isNull);
      expect(centavosDeTexto(''), isNull);
      expect(centavosDeTexto('-5'), isNull);
      expect(centavosDeTexto('abc'), isNull);
      expect(centavosDeTexto('1.234'), isNull);
    });

    test('muestra centavos como pesos editables', () {
      expect(pesosEditables(35000), '350');
      expect(pesosEditables(150050), '1500.50');
      expect(pesosEditables(1205), '12.05');
      expect(centavosDeTexto(pesosEditables(1205)), 1205);
    });
  });

  group('subdominio del planeador', () {
    test('sale del host con el dominio base', () {
      expect(
        subdominioDelHost('davidgonzalez.aetherev.com', 'aetherev.com'),
        'davidgonzalez',
      );
      expect(
        subdominioDelHost('DavidGonzalez.AetherEv.com:443', 'aetherev.com'),
        'davidgonzalez',
      );
      expect(subdominioDelHost('demo.localhost:5000', 'localhost'), 'demo');
    });

    test('no hay planeador en otros hosts', () {
      expect(subdominioDelHost('aetherev.com', 'aetherev.com'), isNull);
      expect(subdominioDelHost('localhost:5000', 'aetherev.com'), isNull);
      expect(subdominioDelHost('suempresa.com', 'aetherev.com'), isNull);
      expect(subdominioDelHost('www.aetherev.com', 'aetherev.com'), isNull);
      expect(subdominioDelHost('a.b.aetherev.com', 'aetherev.com'), isNull);
      expect(subdominioDelHost('xaetherev.com', 'aetherev.com'), isNull);
    });
  });

  test('sugiere el subdominio con el nombre del planeador', () {
    expect(sugerirSubdominio('David González'), 'davidgonzalez');
    expect(sugerirSubdominio('Eventos Ñandú & Co.'), 'eventosnanduco');
    expect(sugerirSubdominio('XV'), isNull);
    expect(sugerirSubdominio('a' * 50)!.length, 40);
  });
}
