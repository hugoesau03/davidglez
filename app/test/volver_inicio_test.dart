import 'package:aether_app/features/panel/presentation/volver_inicio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

Future<void> _abrir(WidgetTester tester, double ancho) async {
  tester.view.physicalSize = Size(ancho, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/panel/agenda',
    routes: [
      GoRoute(
        path: '/panel',
        builder: (_, _) => const Scaffold(body: Text('Inicio')),
      ),
      GoRoute(
        path: '/panel/agenda',
        builder: (context, _) => Scaffold(
          appBar: AppBar(
            leading: VolverAInicio.siHaceFalta(context),
            title: const Text('Agenda'),
          ),
        ),
      ),
    ],
  );
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('en celular la flecha regresa a Inicio', (tester) async {
    await _abrir(tester, 390);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Inicio'), findsOneWidget);
  });

  testWidgets('con menú lateral no aparece', (tester) async {
    await _abrir(tester, 1200);

    expect(find.byType(BackButton), findsNothing);
  });
}
