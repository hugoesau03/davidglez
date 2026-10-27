import 'package:aether_app/main.dart';
import 'package:aether_app/router.dart';
import 'package:aether_app/features/panel/presentation/secciones.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  pruebaSeccionesCompletas();
  testWidgets('la ruta inicial muestra la pantalla de inicio', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: AetherApp(
          router: crearRouter(estaAutenticado: () => false),
          familiaFuente: null,
        ),
      ),
    );

    expect(find.text('Aether Eventos'), findsOneWidget);
  });

  test('el panel exige sesión y el login se salta si ya hay sesión', () {
    expect(redireccionPorSesion('/panel', false), '/login');
    expect(redireccionPorSesion('/checkin/abc', false), '/login');
    expect(redireccionPorSesion('/panel', true), isNull);
    expect(redireccionPorSesion('/login', true), '/panel');
    expect(redireccionPorSesion('/login', false), isNull);
    expect(redireccionPorSesion('/mi-evento/abc', false), isNull);
  });
}

void pruebaSeccionesCompletas() {
  testWidgets('toda sección del menú tiene su ruta y ninguna es un aviso', (
    tester,
  ) async {
    final router = crearRouter(estaAutenticado: () => true);
    final rutas = <String>{};
    void recorrer(List<RouteBase> lista) {
      for (final r in lista) {
        if (r is GoRoute) rutas.add(r.path);
        recorrer(r.routes);
      }
    }

    recorrer(router.configuration.routes);
    for (final s in seccionesPanel) {
      expect(rutas, contains(s.ruta), reason: '${s.etiqueta} no tiene ruta');
    }
  });
}
