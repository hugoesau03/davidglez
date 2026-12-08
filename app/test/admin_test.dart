import 'package:aether_app/features/admin/data/admin_providers.dart';
import 'package:aether_app/features/admin/presentation/admin_screen.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/router.dart';
import 'package:aether_app/shared/sitio.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

UuidValue _id(int n) => UuidValue.fromString(
  '01a1662e-18a6-7d46-ab6f-34358e4a00${n.toString().padLeft(2, '0')}',
);

PlaneadorResumen _planeador(int n, String nombre, String sub) =>
    PlaneadorResumen(
      tenant: Tenant(
        id: _id(n),
        name: nombre,
        subdomain: sub,
        createdAt: DateTime.utc(2026, 11, 1),
      ),
      usuarios: 2,
      usuariosActivos: 1,
      eventos: 5,
      correoAdmin: 'admin@$sub.mx',
    );

class _Falsa implements GestionAether {
  final creados = <String>[];
  final invitados = <(String, Role)>[];
  final accesos = <(UuidValue, bool)>[];

  @override
  Future<void> crearPlaneador(
    String nombre,
    String subdominio,
    String correoAdmin,
    String nombreAdmin,
  ) async => creados.add('$nombre|$subdominio|$correoAdmin|$nombreAdmin');

  @override
  Future<void> invitar(
    UuidValue tenantId,
    String correo,
    String nombre,
    Role rol,
  ) async => invitados.add((correo, rol));

  @override
  Future<void> cambiarAcceso(
    UuidValue tenantId,
    UuidValue usuarioId,
    bool activo,
  ) async => accesos.add((usuarioId, activo));
}

Widget _app({Role rol = Role.superAdmin, _Falsa? gestion}) => ProviderScope(
  overrides: [
    yoProvider.overrideWith(
      (ref) async =>
          AppUser(id: _id(99), email: 'a@aether.mx', name: 'Aether', role: rol),
    ),
    planeadoresProvider.overrideWith(
      (ref) async => [
        _planeador(1, 'David González', 'davidgonzalez'),
        _planeador(2, 'Eventos Aurora', 'aurora'),
      ],
    ),
    usuariosDePlaneadorProvider.overrideWith(
      (ref, id) async => [
        AppUser(
          id: _id(10),
          tenantId: id,
          authUserId: _id(20),
          email: 'david@dg.mx',
          name: 'David',
          role: Role.adminPlaneador,
        ),
        AppUser(
          id: _id(11),
          tenantId: id,
          email: 'ana@dg.mx',
          name: 'Ana',
          role: Role.coordinador,
        ),
      ],
    ),
    if (gestion != null) gestionAetherProvider.overrideWithValue(gestion),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.light, familiaFuente: null),
    home: AdminScreen(estaAutenticado: () => true),
  ),
);

void _pantalla(WidgetTester tester, double ancho) {
  tester.view.physicalSize = Size(ancho, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  test('solo /admin y sus subrutas quedan fuera de /app', () {
    expect(esRutaDeAdministracion('/admin'), isTrue);
    expect(esRutaDeAdministracion('/admin/x'), isTrue);
    expect(esRutaDeAdministracion('/admin?a=1'), isTrue);
    expect(esRutaDeAdministracion('/administrar'), isFalse);
    expect(esRutaDeAdministracion('/panel'), isFalse);
  });

  test('/admin pide entrar con la cuenta de Aether', () {
    // Sin redirección: /admin muestra su login en la misma dirección.
    expect(redireccionPorSesion('/admin', false), isNull);
    expect(redireccionPorSesion('/admin', true), isNull);
  });

  testWidgets('lista los planeadores con sus cifras y busca', (tester) async {
    _pantalla(tester, 1400);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('David González'), findsOneWidget);
    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(find.text('Planeadores'), findsOneWidget);
    expect(find.text('10'), findsOneWidget); // eventos en total

    await tester.enterText(find.byType(TextField), 'aurora');
    await tester.pumpAndSettle();
    expect(find.text('David González'), findsNothing);
    expect(find.text('Eventos Aurora'), findsOneWidget);
  });

  testWidgets('el detalle muestra el equipo y quita el acceso', (tester) async {
    _pantalla(tester, 1400);
    final gestion = _Falsa();
    await tester.pumpWidget(_app(gestion: gestion));
    await tester.pumpAndSettle();

    await tester.tap(find.text('David González'));
    await tester.pumpAndSettle();
    expect(find.text('Activo'), findsOneWidget);
    expect(find.text('Invitación pendiente'), findsOneWidget);

    // El primer usuario (David) está activo: su interruptor le quita el acceso.
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(gestion.accesos, [(_id(10), false)]);

    await tester.tap(find.text('Invitar usuario'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre'),
      'Luis',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Correo'),
      'luis@dg.mx',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Invitar'));
    await tester.pumpAndSettle();
    expect(gestion.invitados, [('luis@dg.mx', Role.adminPlaneador)]);
  });

  testWidgets('el alta sugiere el subdominio con el nombre', (tester) async {
    _pantalla(tester, 1400);
    final gestion = _Falsa();
    await tester.pumpWidget(_app(gestion: gestion));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nuevo planeador'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre comercial'),
      'Bodas Sofía',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre de quien administra'),
      'Sofía',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Su correo'),
      'sofia@bodas.mx',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Crear'));
    await tester.pumpAndSettle();

    expect(gestion.creados, ['Bodas Sofía|bodassofia|sofia@bodas.mx|Sofía']);
  });

  testWidgets('en celular el detalle reemplaza a la lista y se regresa', (
    tester,
  ) async {
    _pantalla(tester, 390);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Eventos Aurora'));
    await tester.pumpAndSettle();
    expect(find.text('Usuarios'), findsWidgets);
    expect(find.text('David González'), findsNothing);

    await tester.tap(find.text('Planeadores'));
    await tester.pumpAndSettle();
    expect(find.text('David González'), findsOneWidget);
  });

  testWidgets('un usuario de planeador no ve la administración', (
    tester,
  ) async {
    _pantalla(tester, 1400);
    await tester.pumpWidget(_app(rol: Role.adminPlaneador));
    await tester.pumpAndSettle();

    expect(find.text('Solo para el equipo de Aether'), findsOneWidget);
    expect(find.text('Nuevo planeador'), findsNothing);
  });
}
