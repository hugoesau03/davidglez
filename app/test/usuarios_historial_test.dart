import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_historial.dart';
import 'package:aether_app/features/panel/presentation/usuarios_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';

final _yo = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _otro = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

class _Falso implements GestionEquipo {
  Role? rol;
  bool? activo;
  String? invitado;
  PermisosUsuario? permisos;

  @override
  Future<void> invitar(String c, String n, Role r) async => invitado = c;

  @override
  Future<void> cambiarRol(UuidValue id, Role r) async => rol = r;

  @override
  Future<void> activar(UuidValue id, bool a) async => activo = a;

  @override
  Future<void> cambiarPermisos(UuidValue id, PermisosUsuario p) async =>
      permisos = p;
}

Widget _usuarios(_Falso falso) => ProviderScope(
  overrides: [
    ...sinRedCampana,
    yoProvider.overrideWith(
      (ref) async => AppUser(
        id: _yo,
        email: 'a@x.mx',
        name: 'Alex',
        role: Role.adminPlaneador,
      ),
    ),
    equipoProvider.overrideWith(
      (ref) async => [
        AppUser(
          id: _yo,
          email: 'a@x.mx',
          name: 'Alex',
          role: Role.adminPlaneador,
        ),
        AppUser(
          id: _otro,
          email: 'c@x.mx',
          name: 'Carla',
          role: Role.coordinador,
        ),
      ],
    ),
    gestionEquipoProvider.overrideWithValue(falso),
  ],
  child: const MaterialApp(home: UsuariosScreen()),
);

void main() {
  testWidgets('lista al equipo, marca la invitación pendiente y a uno mismo', (
    tester,
  ) async {
    await tester.pumpWidget(_usuarios(_Falso()));
    await tester.pumpAndSettle();

    expect(find.text('Tú'), findsOneWidget);
    expect(
      find.text(
        'c@x.mx · Usuario · Invitación pendiente\n'
        '4 secciones · solo sus eventos',
      ),
      findsOneWidget,
    );
  });

  testWidgets('el admin ajusta los permisos de un usuario', (tester) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final falso = _Falso();
    await tester.pumpWidget(_usuarios(falso));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Acciones de Carla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Permisos'));
    await tester.pumpAndSettle();
    expect(find.text('Permisos de Carla'), findsOneWidget);

    await tester.tap(find.widgetWithText(CheckboxListTile, 'Inventario'));
    await tester.tap(find.widgetWithText(CheckboxListTile, 'Clientes'));
    await tester.tap(find.text('Todos los tipos'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, 'Bautizo'));
    await tester.tap(find.text('Todos'));
    await tester.pumpAndSettle();
    // Registrar pagos se habilita al poder ver dinero.
    expect(
      tester
          .widget<CheckboxListTile>(
            find.widgetWithText(CheckboxListTile, 'Registrar pagos'),
          )
          .onChanged,
      isNull,
    );
    await tester.tap(
      find.widgetWithText(CheckboxListTile, 'Ver precios, pagos y costos'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(CheckboxListTile, 'Registrar pagos'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    final p = falso.permisos!;
    expect(p.secciones, ['eventos', 'agenda', 'checkin', 'inventario']);
    expect(p.tiposEvento, isNot(contains('bautizo')));
    expect(p.tiposEvento, contains('boda'));
    expect(p.todosLosEventos, isTrue);
    expect(p.verDinero, isTrue);
    expect(p.registrarPagos, isTrue);
  });

  testWidgets('cambiar rol y quitar acceso llaman al servidor', (tester) async {
    final falso = _Falso();
    await tester.pumpWidget(_usuarios(falso));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Acciones de Carla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hacer administrador'));
    await tester.pumpAndSettle();
    expect(falso.rol, Role.adminPlaneador);

    await tester.tap(find.byTooltip('Acciones de Carla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quitar acceso'));
    await tester.pumpAndSettle();
    expect(find.text('¿Quitar el acceso a Carla?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Quitar acceso'));
    await tester.pumpAndSettle();
    expect(falso.activo, isFalse);
  });

  testWidgets('invitar valida correo y nombre', (tester) async {
    final falso = _Falso();
    await tester.pumpWidget(_usuarios(falso));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Invitar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Nombre'), 'Dani');
    await tester.enterText(find.widgetWithText(TextField, 'Correo'), 'mal');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Invitar'))
          .onPressed,
      isNull,
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Correo'),
      'dani@x.mx',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Invitar'));
    await tester.pumpAndSettle();

    expect(falso.invitado, 'dani@x.mx');
  });

  test('describirMovimiento y quienHizo hablan en español', () {
    final m = MovimientoHistorial(
      entity: 'quote',
      action: 'send_and_freeze',
      actor: 'team',
      actorName: 'Alex',
      createdAt: DateTime.utc(2027),
    );
    expect(describirMovimiento(m), 'Cotización enviada y congelada');
    expect(quienHizo(m), 'Alex');
    expect(
      describirMovimiento(
        m.copyWith(
          entity: 'guest',
          action: 'rsvp',
          after: '{"rsvp":"confirmado"}',
        ),
      ),
      'Invitado respondió: asistirá',
    );
    // Todo en español, también lo que antes salía en inglés.
    expect(
      describirMovimiento(m.copyWith(entity: 'event', action: 'module_change')),
      'Módulos del portal actualizados',
    );
    expect(
      describirMovimiento(
        m.copyWith(
          entity: 'event',
          action: 'status_change',
          after: '{"status":"enPlaneacion"}',
        ),
      ),
      'Etapa: En planeación',
    );
    expect(
      describirMovimiento(
        m.copyWith(entity: 'inventory_item', action: 'deactivate'),
      ),
      'Artículo de inventario: desactivado',
    );
    expect(quienHizo(m.copyWith(actor: 'client')), 'Cliente');
  });

  testWidgets('el historial muestra quién y cuándo', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedCampana,
          historialProvider.overrideWith(
            (ref, id) async => [
              MovimientoHistorial(
                entity: 'event_payment',
                action: 'paid',
                actor: 'team',
                actorName: 'Alex',
                createdAt: DateTime.utc(2027, 1, 5, 12),
              ),
            ],
          ),
        ],
        child: MaterialApp(
          home: Scaffold(body: SeccionHistorial(eventoId: _yo)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pago registrado'), findsOneWidget);
    expect(find.textContaining('Alex ·'), findsOneWidget);
  });
}
