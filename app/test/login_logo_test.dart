import 'package:aether_app/features/auth/presentation/login_screen.dart';
import 'package:aether_app/features/registro/data/registro_providers.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

Widget _app(String? tenant, {RegistroInfo? marca}) => ProviderScope(
  overrides: [
    registroInfoProvider.overrideWith(
      (ref, t) async =>
          marca ??
          (throw AetherException(code: 'not_found', message: 'No existe.')),
    ),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.light, familiaFuente: null),
    home: Scaffold(
      body: Center(child: LogoLogin(tenant: tenant)),
    ),
  ),
);

void main() {
  testWidgets('el login general lleva el logo de Aether', (tester) async {
    await tester.pumpWidget(_app(null));
    await tester.pumpAndSettle();

    expect(find.byType(IsotipoAether), findsOneWidget);
  });

  testWidgets('el link del planeador lleva su logo para fondo claro', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        'aurora',
        marca: RegistroInfo(
          tenantName: 'Eventos Aurora',
          logoUrl: 'https://x.mx/oscuro.png',
          logoOnLightUrl: 'https://x.mx/claro.png',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(IsotipoAether), findsNothing);
    final imagen = tester.widget<Image>(find.byType(Image));
    expect((imagen.image as NetworkImage).url, 'https://x.mx/claro.png');
  });

  testWidgets('sin logo muestra el nombre del planeador', (tester) async {
    await tester.pumpWidget(
      _app('aurora', marca: RegistroInfo(tenantName: 'Eventos Aurora')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Eventos Aurora'), findsOneWidget);
  });

  testWidgets('un link de planeador que no existe usa el logo de Aether', (
    tester,
  ) async {
    await tester.pumpWidget(_app('no-existe'));
    await tester.pumpAndSettle();
    expect(find.byType(IsotipoAether), findsOneWidget);
  });
}
