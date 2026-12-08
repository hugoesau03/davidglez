import 'package:cotizador/cotizador.dart';
import 'package:test/test.dart';

CampoCotizacion _campoMesa() => const CampoCotizacion(
  id: 'tipo_mesa',
  etiqueta: 'Tipo de mesa',
  tipo: TipoCampo.unica,
  rol: RolCampo.mesa,
  opciones: [
    OpcionCotizacion(
      id: 'mesa_redonda_8',
      nombre: 'Mesa redonda (8 personas)',
      precio: 0,
      costo: 0,
      unidad: UnidadCobro.fijo,
      capacidad: 8,
    ),
  ],
);

CampoCotizacion _campoMenu() => const CampoCotizacion(
  id: 'menu',
  etiqueta: 'Menú',
  tipo: TipoCampo.unica,
  opciones: [
    OpcionCotizacion(
      id: 'menu_pollo',
      nombre: 'Pollo',
      precio: 35000, // $350.00 MXN por invitado
      costo: 15000,
      unidad: UnidadCobro.invitado,
    ),
    OpcionCotizacion(
      id: 'menu_infantil',
      nombre: 'Infantil (cortesía)',
      precio: 0,
      costo: 8000,
      unidad: UnidadCobro.invitado,
    ),
  ],
);

CampoCotizacion _campoDj() => const CampoCotizacion(
  id: 'horas_dj',
  etiqueta: 'Horas de DJ',
  tipo: TipoCampo.cantidad,
  opciones: [
    OpcionCotizacion(
      id: 'hora_extra_dj',
      nombre: 'Hora extra de DJ',
      precio: 120000, // $1,200.00 MXN por hora
      costo: 50000,
      unidad: UnidadCobro.hora,
      maximo: 4,
    ),
  ],
);

FormularioCotizacion _formulario() => FormularioCotizacion(
  id: 'form_boda',
  invitados: const CampoInvitados(
    etiqueta: 'Invitados',
    minimo: 10,
    maximo: 500,
    paso: 1,
  ),
  categorias: [
    CategoriaCotizacion(
      id: 'banquete',
      nombre: 'Banquete',
      campos: [_campoMenu()],
    ),
    CategoriaCotizacion(
      id: 'mobiliario',
      nombre: 'Mobiliario',
      campos: [_campoMesa()],
    ),
    CategoriaCotizacion(
      id: 'musica',
      nombre: 'Música y foto',
      campos: [_campoDj()],
    ),
  ],
);

void main() {
  group('productos fijos del planeador', _pruebasFijos);
  final formulario = _formulario();
  final sabado = DateTime(2026, 11, 7); // sábado
  final domingo = DateTime(2026, 11, 8);

  Cotizacion cotizarBoda({
    required int invitados,
    required Set<String> categorias,
    required Map<String, Object> porCampo,
    DateTime? fecha,
    List<PricingRule> reglas = const [],
    bool ivaIncluido = false,
    List<Ajuste> ajustesManuales = const [],
  }) {
    return cotizar(
      formulario: formulario,
      respuestas: RespuestasCotizacion(
        invitados: invitados,
        categoriasSeleccionadas: categorias,
        porCampo: porCampo,
      ),
      fechaEvento: fecha ?? domingo,
      tipoEvento: 'boda',
      reglas: reglas,
      ivaIncluido: ivaIncluido,
      ajustesManuales: ajustesManuales,
    );
  }

  test('solo cotiza las categorías seleccionadas', () {
    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {
        'menu': 'menu_pollo',
        'horas_dj': {'hora_extra_dj': 2},
      },
    );

    expect(resultado.lineas, hasLength(1));
    expect(resultado.lineas.single.categoriaId, 'banquete');
    expect(resultado.subtotal, 35000 * 100);
  });

  test('opciones con precio 0 no generan línea', () {
    final resultado = cotizarBoda(
      invitados: 50,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_infantil'},
    );

    expect(resultado.lineas, isEmpty);
    expect(resultado.subtotal, 0);
    expect(resultado.costoEstimado, 0);
  });

  test('unidad invitado multiplica por el número de invitados', () {
    final resultado = cotizarBoda(
      invitados: 120,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
    );

    final linea = resultado.lineas.single;
    expect(linea.cantidad, 120);
    expect(linea.importe, 35000 * 120);
    expect(linea.costoTotal, 15000 * 120);
  });

  test('unidad hora usa la cantidad elegida por el cliente', () {
    final resultado = cotizarBoda(
      invitados: 80,
      categorias: {'musica'},
      porCampo: {
        'horas_dj': {'hora_extra_dj': 3},
      },
    );

    final linea = resultado.lineas.single;
    expect(linea.cantidad, 3);
    expect(linea.importe, 120000 * 3);
  });

  test('mesas se calcula con la capacidad de la mesa elegida', () {
    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'mobiliario'},
      porCampo: {'tipo_mesa': 'mesa_redonda_8'},
    );

    expect(resultado.capacidadMesa, 8);
    expect(resultado.mesas, 13); // ceil(100 / 8)
  });

  test('sin mesa elegida usa capacidad por defecto de 10', () {
    final resultado = cotizarBoda(
      invitados: 95,
      categorias: {'banquete'},
      porCampo: {},
    );

    expect(resultado.capacidadMesa, 10);
    expect(resultado.mesas, 10); // ceil(95 / 10)
  });

  test('recargo por día se aplica solo si coincide el día de la semana', () {
    const recargoSabado = PricingRule(
      id: 'recargo_sabado',
      nombre: 'Recargo sábado',
      tipo: TipoPricingRule.recargoPorcentaje,
      valorPorcentaje: 0.10,
      diasSemana: {DateTime.saturday},
      orden: 1,
    );

    final enSabado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      fecha: sabado,
      reglas: const [recargoSabado],
    );
    final enDomingo = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      fecha: domingo,
      reglas: const [recargoSabado],
    );

    expect(enSabado.ajustes, hasLength(1));
    expect(enSabado.ajustes.single.importe, (35000 * 100 * 0.10).round());
    expect(enSabado.base, (35000 * 100 * 1.10).round());
    expect(enDomingo.ajustes, isEmpty);
    expect(enDomingo.base, 35000 * 100);
  });

  test('descuento porcentual reduce la base', () {
    const descuento = PricingRule(
      id: 'promo',
      nombre: 'Promoción apertura',
      tipo: TipoPricingRule.descuentoPorcentaje,
      valorPorcentaje: 0.05,
      orden: 1,
    );

    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      reglas: const [descuento],
    );

    expect(resultado.ajustes.single.importe, -(35000 * 100 * 0.05).round());
    expect(resultado.base, (35000 * 100 * 0.95).round());
  });

  test('mínimo de compra sube la base cuando el evento es muy pequeño', () {
    const minimo = PricingRule(
      id: 'minimo',
      nombre: 'Mínimo de compra',
      tipo: TipoPricingRule.minimoCompra,
      valorFijo: 10000000, // $100,000.00 MXN
      orden: 1,
    );

    final resultado = cotizarBoda(
      invitados: 10,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      reglas: const [minimo],
    );

    expect(resultado.subtotal, 35000 * 10);
    expect(resultado.base, 10000000);
    expect(resultado.ajustes.single.importe, 10000000 - 35000 * 10);
  });

  test('las reglas se aplican en el orden indicado, sobre el acumulado', () {
    const recargo = PricingRule(
      id: 'recargo',
      nombre: 'Recargo temporada alta',
      tipo: TipoPricingRule.recargoPorcentaje,
      valorPorcentaje: 0.10,
      orden: 1,
    );
    const descuento = PricingRule(
      id: 'descuento',
      nombre: 'Descuento cliente frecuente',
      tipo: TipoPricingRule.descuentoPorcentaje,
      valorPorcentaje: 0.05,
      orden: 2,
    );

    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      reglas: const [descuento, recargo], // desordenadas a propósito
    );

    final subtotal = 35000 * 100;
    final trasRecargo = subtotal + (subtotal * 0.10).round();
    final trasDescuento = trasRecargo - (trasRecargo * 0.05).round();

    expect(resultado.ajustes, hasLength(2));
    expect(resultado.ajustes.first.nombre, 'Recargo temporada alta');
    expect(resultado.base, trasDescuento);
  });

  test('IVA desglosado se suma sobre la base', () {
    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      ivaIncluido: false,
    );

    expect(resultado.base, 35000 * 100);
    expect(resultado.iva, (35000 * 100 * 0.16).round());
    expect(resultado.total, resultado.base + resultado.iva);
  });

  test('IVA incluido se extrae del total sin alterar el total', () {
    final resultado = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
      ivaIncluido: true,
    );

    expect(resultado.total, 35000 * 100);
    expect(resultado.base + resultado.iva, resultado.total);
  });

  test('cada categoría seleccionada tiene su propio subtotal', () {
    final resultado = cotizarBoda(
      invitados: 60,
      categorias: {'banquete', 'musica'},
      porCampo: {
        'menu': 'menu_pollo',
        'horas_dj': {'hora_extra_dj': 2},
      },
    );

    final grupoBanquete = resultado.grupos.firstWhere(
      (g) => g.categoriaId == 'banquete',
    );
    final grupoMusica = resultado.grupos.firstWhere(
      (g) => g.categoriaId == 'musica',
    );

    expect(grupoBanquete.subtotal, 35000 * 60);
    expect(grupoMusica.subtotal, 120000 * 2);
    expect(resultado.subtotal, grupoBanquete.subtotal + grupoMusica.subtotal);
  });

  test('es una función pura: mismo input, mismo output', () {
    final a = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
    );
    final b = cotizarBoda(
      invitados: 100,
      categorias: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
    );

    expect(a.total, b.total);
    expect(a.subtotal, b.subtotal);
  });

  group('ajustes manuales', () {
    final base = {'menu': 'menu_pollo'};

    test('una línea libre suma antes del IVA y aparece como ajuste', () {
      final r = cotizarBoda(
        invitados: 100,
        categorias: {'banquete'},
        porCampo: base,
        ajustesManuales: const [Ajuste(nombre: 'Transporte', importe: 200000)],
      );

      expect(r.subtotal, 3500000);
      expect(r.ajustes.single.nombre, 'Transporte');
      expect(r.base, 3700000);
      expect(r.iva, (3700000 * 0.16).round());
      expect(r.total, r.base + r.iva);
    });

    test('un descuento resta y nunca deja el total debajo de cero', () {
      final r = cotizarBoda(
        invitados: 100,
        categorias: {'banquete'},
        porCampo: base,
        ajustesManuales: const [
          Ajuste(nombre: 'Cortesía', importe: -500000),
          Ajuste(nombre: 'Descuento enorme', importe: -999999999),
        ],
      );

      expect(r.ajustes.first.importe, -500000);
      expect(r.ajustes.last.importe, -3000000);
      expect(r.base, 0);
      expect(r.total, 0);
    });

    test('van después de las reglas de precio y con IVA incluido', () {
      final r = cotizarBoda(
        invitados: 100,
        categorias: {'banquete'},
        porCampo: base,
        fecha: sabado,
        ivaIncluido: true,
        reglas: const [
          PricingRule(
            id: 'sabado',
            nombre: 'Recargo sábado',
            tipo: TipoPricingRule.recargoPorcentaje,
            orden: 1,
            valorPorcentaje: 0.10,
            diasSemana: {DateTime.saturday},
          ),
        ],
        ajustesManuales: const [Ajuste(nombre: 'Extra', importe: 100000)],
      );

      expect(r.ajustes.map((a) => a.nombre), ['Recargo sábado', 'Extra']);
      expect(r.total, 3500000 + 350000 + 100000);
      expect(r.base + r.iva, r.total);
    });

    test('sin ajustes todo queda igual', () {
      final a = cotizarBoda(
        invitados: 100,
        categorias: {'banquete'},
        porCampo: base,
      );
      final b = cotizarBoda(
        invitados: 100,
        categorias: {'banquete'},
        porCampo: base,
        ajustesManuales: const [],
      );
      expect(b.total, a.total);
      expect(b.ajustes, isEmpty);
    });
  });
}

void _pruebasFijos() {
  const silla = OpcionCotizacion(
    id: 'silla',
    nombre: 'Silla Tiffany',
    precio: 5000,
    costo: 2000,
    unidad: UnidadCobro.invitado,
  );
  const otraSilla = OpcionCotizacion(
    id: 'silla_otra',
    nombre: 'Silla plegable',
    precio: 1000,
    costo: 500,
    unidad: UnidadCobro.invitado,
  );
  const lounge = OpcionCotizacion(
    id: 'lounge',
    nombre: 'Sala lounge',
    precio: 300000,
    costo: 100000,
    unidad: UnidadCobro.pieza,
  );
  FormularioCotizacion formulario({
    Object? fijoSilla,
    Object? fijoLounge,
    bool loungeObligatorio = false,
    TipoCampo tipoLounge = TipoCampo.cantidad,
  }) => FormularioCotizacion(
    id: 'f',
    invitados: const CampoInvitados(
      etiqueta: 'Invitados',
      minimo: 1,
      maximo: 500,
      paso: 1,
    ),
    categorias: [
      CategoriaCotizacion(
        id: 'mobiliario',
        nombre: 'Mobiliario',
        campos: [
          CampoCotizacion(
            id: 'sillas',
            etiqueta: 'Sillas',
            tipo: TipoCampo.unica,
            opciones: const [silla, otraSilla],
            fijo: fijoSilla,
          ),
          CampoCotizacion(
            id: 'salas',
            etiqueta: 'Salas',
            tipo: tipoLounge,
            opciones: [
              OpcionCotizacion(
                id: lounge.id,
                nombre: lounge.nombre,
                precio: lounge.precio,
                costo: lounge.costo,
                unidad: lounge.unidad,
                obligatoria: loungeObligatorio,
              ),
            ],
            fijo: fijoLounge,
          ),
        ],
      ),
    ],
  );
  Cotizacion calcular(
    FormularioCotizacion f, {
    Set<String> categorias = const {},
    Map<String, Object> porCampo = const {},
  }) => cotizar(
    formulario: f,
    respuestas: RespuestasCotizacion(
      invitados: 100,
      categoriasSeleccionadas: categorias,
      porCampo: porCampo,
    ),
    fechaEvento: DateTime.utc(2027, 3, 3),
    tipoEvento: 'boda',
    reglas: const [],
    ivaIncluido: false,
  );

  test('lo fijo se cotiza aunque el cliente no elija la categoría', () {
    final c = calcular(formulario(fijoSilla: 'silla'));
    expect(c.lineas.single.opcionId, 'silla');
    expect(c.subtotal, 5000 * 100);
  });

  test('el cliente no puede cambiar lo fijo', () {
    final c = calcular(
      formulario(fijoSilla: 'silla'),
      categorias: {'mobiliario'},
      porCampo: {'sillas': 'silla_otra'},
    );
    expect(c.lineas.map((l) => l.opcionId), ['silla']);
  });

  test('con la categoría sin elegir solo cuenta lo fijo', () {
    final c = calcular(
      formulario(fijoSilla: 'silla'),
      porCampo: {
        'salas': {'lounge': 2},
      },
    );
    expect(c.lineas.map((l) => l.opcionId), ['silla']);
  });

  test('si elige la categoría suma lo fijo y lo que eligió', () {
    final c = calcular(
      formulario(fijoSilla: 'silla'),
      categorias: {'mobiliario'},
      porCampo: {
        'salas': {'lounge': 2},
      },
    );
    expect(c.lineas.map((l) => l.opcionId), ['silla', 'lounge']);
    expect(c.subtotal, 5000 * 100 + 300000 * 2);
  });

  test('una cantidad fija usa la que puso el planeador', () {
    final c = calcular(
      formulario(fijoLounge: {'lounge': 3}),
      categorias: {'mobiliario'},
      porCampo: {
        'salas': {'lounge': 1},
      },
    );
    expect(c.lineas.single.cantidad, 3);
  });

  test('una cantidad obligatoria incluye al menos una unidad', () {
    final f = formulario(loungeObligatorio: true);
    expect(calcular(f).lineas.single.cantidad, 1);
    for (final (elegida, esperada) in [(0, 1), (3, 3)]) {
      final c = calcular(
        f,
        categorias: {'mobiliario'},
        porCampo: {
          'salas': {'lounge': elegida},
        },
      );
      expect(c.lineas.single.cantidad, esperada);
    }
  });

  test('un producto obligatorio de selección múltiple no se puede omitir', () {
    final c = calcular(
      formulario(loungeObligatorio: true, tipoLounge: TipoCampo.multiple),
      categorias: {'mobiliario'},
      porCampo: {'salas': <String>[]},
    );
    expect(c.lineas.single.opcionId, 'lounge');
  });
}
