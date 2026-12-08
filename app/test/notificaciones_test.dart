import 'package:aether_app/features/panel/data/notificaciones_providers.dart';
import 'package:aether_app/features/panel/presentation/notificaciones_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

UuidValue _id(int n) => UuidValue.fromString(
  '01a1662e-18a6-7d46-ab6f-34358e4a00${n.toString().padLeft(2, '0')}',
);

final _ahora = DateTime(2026, 11, 12, 12);

Notificacion _aviso(
  int n,
  String titulo, {
  bool leida = false,
  int horas = 2,
}) => Notificacion(
  id: _id(n),
  tenantId: _id(90),
  userId: _id(91),
  eventId: _id(50),
  kind: 'nuevo_prospecto',
  title: titulo,
  body: 'Boda · 10 jun 2027',
  readAt: leida ? _ahora : null,
  createdAt: _ahora.subtract(Duration(hours: horas)).toUtc(),
);

class _Falsa implements GestionNotificaciones {
  final leidas = <UuidValue>[];
  bool todas = false;

  @override
  Future<void> marcarLeida(UuidValue id) async => leidas.add(id);

  @override
  Future<void> marcarTodas() async => todas = true;
}

Future<void> _abrir(
  WidgetTester tester,
  List<Notificacion> avisos,
  _Falsa g,
) async {
  final router = GoRouter(
    initialLocation: '/panel/notificaciones',
    routes: [
      GoRoute(
        path: '/panel/notificaciones',
        builder: (_, _) => NotificacionesScreen(ahora: _ahora),
      ),
      GoRoute(
        path: '/panel/eventos/:id',
        builder: (_, s) => Text('evento ${s.pathParameters['id']}'),
      ),
      GoRoute(path: '/panel', builder: (_, _) => const Text('inicio')),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...sinRedPanel,
        notificacionesProvider.overrideWith((ref) async => avisos),
        gestionNotificacionesProvider.overrideWithValue(g),
      ],
      child: MaterialApp.router(
        theme: temaAether(brillo: Brightness.light, familiaFuente: null),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('dice hace cuánto llegó', () {
    expect(haceCuanto(_ahora.toUtc(), _ahora), 'ahora');
    expect(
      haceCuanto(_ahora.subtract(const Duration(minutes: 5)), _ahora),
      'hace 5 min',
    );
    expect(
      haceCuanto(_ahora.subtract(const Duration(hours: 3)), _ahora),
      'hace 3 h',
    );
    expect(
      haceCuanto(_ahora.subtract(const Duration(days: 1)), _ahora),
      'ayer',
    );
  });

  testWidgets('tocar un aviso lo marca leído y abre su evento', (tester) async {
    final g = _Falsa();
    await _abrir(tester, [
      _aviso(1, 'Nuevo prospecto: Hugo Romo'),
      _aviso(2, 'Ana aceptó la cotización', leida: true, horas: 30),
    ], g);

    expect(find.text('Marcar todo leído'), findsOneWidget);
    // Solo la nueva lleva el punto de "sin leer".
    expect(find.byIcon(Icons.circle), findsOneWidget);
    expect(find.textContaining('hace 2 h'), findsOneWidget);

    await tester.tap(find.text('Nuevo prospecto: Hugo Romo'));
    await tester.pumpAndSettle();
    expect(g.leidas, [_id(1)]);
    expect(find.text('evento ${_id(50)}'), findsOneWidget);
  });

  testWidgets('marca todo leído', (tester) async {
    final g = _Falsa();
    await _abrir(tester, [_aviso(1, 'Nuevo')], g);
    await tester.tap(find.text('Marcar todo leído'));
    expect(g.todas, isTrue);
  });

  testWidgets('sin avisos lo explica', (tester) async {
    await _abrir(tester, const [], _Falsa());
    expect(find.text('Sin notificaciones'), findsOneWidget);
    expect(find.text('Marcar todo leído'), findsNothing);
  });

  testWidgets('la campana muestra cuántas hay sin leer', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...sinRedPanel,
          noLeidasProvider.overrideWith((ref) => Stream.value(4)),
        ],
        child: const MaterialApp(home: Scaffold(body: CampanaNotificaciones())),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('4'), findsOneWidget);
    expect(find.byTooltip('Notificaciones, 4 sin leer'), findsOneWidget);
  });
}
