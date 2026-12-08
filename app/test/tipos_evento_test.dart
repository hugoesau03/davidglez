import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/etiquetas_evento.dart';
import 'package:aether_app/features/panel/presentation/tipos_evento_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _tenant = UuidValue.fromString('00000000-0000-4000-8000-000000000001');

EventType _tipo(String clave, String nombre, {bool activo = true, int o = 0}) =>
    EventType(
      id: UuidValue.fromString('00000000-0000-4000-8000-00000000001$o'),
      tenantId: _tenant,
      key: clave,
      name: nombre,
      active: activo,
      sortOrder: o,
    );

void main() {
  tearDown(() => recordarTiposEvento(const []));

  test(
    'los colores se conservan por clave y respetan el color configurado',
    () {
      final inicial = colorTipoEvento('boda');
      expect(colorTipoEvento('boda'), inicial);
      expect(colorTipoEvento('xv_anos'), isNot(inicial));
      recordarTiposEvento([_tipo('boda', 'Bodas').copyWith(color: '#123ABC')]);
      expect(colorTipoEvento('boda'), const Color(0xFF123ABC));
      expect(colorTipoEvento('tipo_antiguo'), colorTipoEvento('tipo_antiguo'));
    },
  );

  test('los nombres salen de los tipos del planeador', () {
    expect(etiquetaTipoEvento('boda'), 'Boda');
    expect(etiquetaTipoEvento('baby_shower'), 'Baby shower');
    expect(etiquetaTipoEvento('Bodas y civiles'), 'Bodas y civiles');

    recordarTiposEvento([
      _tipo('boda', 'Bodas', o: 0),
      _tipo('renta', 'Renta', activo: false, o: 1),
      _tipo('graduacion', 'Graduación', o: 2),
    ]);
    expect(etiquetaTipoEvento('boda'), 'Bodas');
    expect(etiquetaTipoEvento('renta'), 'Renta');
    // Solo los activos se ofrecen para elegir.
    expect(tiposDeEvento, ['boda', 'graduacion']);
  });

  testWidgets('lista los tipos, marca los inactivos y ofrece agregar', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedPanel,
          tiposEventoProvider.overrideWith(
            (ref) async => [
              _tipo('boda', 'Boda', o: 0),
              _tipo('renta', 'Renta de mobiliario', activo: false, o: 1),
            ],
          ),
        ],
        child: const MaterialApp(home: TiposEventoScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Boda'), findsOneWidget);
    expect(find.text('Renta de mobiliario'), findsOneWidget);
    expect(find.text('Inactivo'), findsOneWidget);
    expect(tester.widgetList<Switch>(find.byType(Switch)).map((s) => s.value), [
      true,
      false,
    ]);

    await tester.tap(find.text('Nuevo tipo'));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo tipo de evento'), findsOneWidget);
    await tester.tap(find.text('Guardar'));
    await tester.pump();
    expect(find.text('Escribe el nombre'), findsOneWidget);
  });
}
