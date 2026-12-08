import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/seccion_invitados.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

InvitadoInfo _info() => InvitadoInfo(
  guest: Guest(
    id: _id,
    tenantId: _id,
    eventId: _id,
    name: 'Ana López',
    seatsAssigned: 4,
    seatsConfirmed: 3,
    tableLabel: '3',
    rsvp: EstadoRsvp.confirmado,
  ),
  token: 'id.firma',
  entered: 0,
);

class _Falsa implements GestionInvitados {
  List<NuevoInvitado>? agregados;
  bool eliminado = false;
  int encoladas = 2;

  @override
  Future<void> agregar(UuidValue e, List<NuevoInvitado> n) async =>
      agregados = n;

  @override
  Future<int> enviarInvitaciones(UuidValue e) async => encoladas;

  Map<String, Object?>? editado;

  @override
  Future<void> actualizar(
    UuidValue e,
    UuidValue i,
    String n,
    String? t,
    int l,
    String? m, [
    String? texto,
  ]) async => editado = {'nombre': n, 'lugares': l, 'mesa': m};

  @override
  Future<int> recordarPendientes(UuidValue e) async => 3;

  @override
  Future<void> eliminar(UuidValue e, UuidValue i) async => eliminado = true;
}

Widget _app(List<InvitadoInfo> lista, [GestionInvitados? gestion]) =>
    ProviderScope(
      overrides: [
        invitadosProvider.overrideWith((ref, id) async => lista),
        if (gestion != null)
          gestionInvitadosProvider.overrideWithValue(gestion),
      ],
      child: MaterialApp(
        theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
        home: Scaffold(
          body: SingleChildScrollView(
            child: SeccionInvitados(eventoId: _id, base: 'https://x.mx'),
          ),
        ),
      ),
    );

void main() {
  testWidgets('sin invitados lo explica', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('Aún no hay invitados.'), findsOneWidget);
  });

  testWidgets('resume invitaciones, lugares y confirmados', (tester) async {
    await tester.pumpWidget(_app([_info()]));
    await tester.pumpAndSettle();

    // Contadores: invitados, confirmados y pendientes (en personas).
    expect(find.text('confirmados'), findsOneWidget);
    expect(find.text('pendientes'), findsOneWidget);
    expect(find.text('3'), findsWidgets);
    expect(
      find.text(
        'Confirmado · 3 de 4 lugares · Mesa 3\nNo ha abierto su invitación',
      ),
      findsOneWidget,
    );
  });

  testWidgets('pegar filas de Excel agrega los invitados', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app([], falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Pegar una lista de Excel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pegar una lista de Excel'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'Ana López, 5512345678, 4, 3\nBeto',
    );
    await tester.pump();
    await tester.tap(
      find.widgetWithText(FilledButton, 'Agregar 2 invitaciones'),
    );
    await tester.pumpAndSettle();

    expect(falsa.agregados?.map((n) => n.name), ['Ana López', 'Beto']);
    expect(falsa.agregados?.first.seats, 4);
  });

  testWidgets('una fila inválida bloquea el alta y dice por qué', (
    tester,
  ) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Pegar una lista de Excel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pegar una lista de Excel'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Ana,,99');
    await tester.pump();

    expect(find.text('Línea 1: lugares debe ser de 1 a 50.'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Agregar'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('eliminar llama al servidor', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app([_info()], falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Eliminar invitado'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();

    expect(falsa.eliminado, isTrue);
  });

  testWidgets('enviar invitaciones avisa cuántas quedaron en la cola', (
    tester,
  ) async {
    await tester.pumpWidget(_app([_info()], _Falsa()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enviar invitaciones'));
    await tester.pumpAndSettle();

    expect(find.text('2 invitaciones en la cola de WhatsApp.'), findsOneWidget);
  });
}
