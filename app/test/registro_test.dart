import 'package:aether_app/features/registro/data/registro_providers.dart';
import 'package:aether_app/features/registro/presentation/registro_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

Widget _app({
  Future<PortalLink> Function(String, RegistroProspecto)? registrar,
  bool ocupada = false,
}) => ProviderScope(
  overrides: [
    registroInfoProvider.overrideWith(
      (ref, tenant) async =>
          RegistroInfo(tenantName: 'Eventos Aurora', primaryColor: '#C2185B'),
    ),
    fechaOcupadaProvider.overrideWithValue((_, _) async => ocupada),
    if (registrar != null)
      registrarProspectoProvider.overrideWithValue(registrar),
  ],
  child: MaterialApp.router(
    routerConfig: GoRouter(
      initialLocation: '/registro/aurora',
      routes: [
        GoRoute(
          path: '/registro/:tenant',
          builder: (_, s) =>
              RegistroScreen(tenant: s.pathParameters['tenant']!),
        ),
        GoRoute(
          path: '/mi-evento/:token',
          builder: (_, s) =>
              Scaffold(body: Text('Portal ${s.pathParameters['token']}')),
        ),
      ],
    ),
  ),
);

Future<void> _llenar(WidgetTester tester) async {
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Tu nombre'),
    'Ana López',
  );
  await tester.enterText(
    find.widgetWithText(TextFormField, 'WhatsApp'),
    '55 1234 5678',
  );
  await tester.tap(find.text('Tipo de evento'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Boda').last);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Fecha tentativa'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
}

void _pantallaAlta(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('muestra la marca del planeador y el formulario', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(find.text('Cotiza tu evento'), findsOneWidget);
    expect(find.text('Enviar y cotizar mi evento'), findsOneWidget);
  });

  testWidgets('sin llenar marca los campos obligatorios', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(
      _app(registrar: (_, _) async => throw StateError('no debe llamarse')),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Enviar y cotizar mi evento'));
    await tester.tap(find.text('Enviar y cotizar mi evento'));
    await tester.pumpAndSettle();

    expect(find.text('Campo obligatorio'), findsOneWidget);
    expect(find.text('Escribe tu WhatsApp con 10 dígitos'), findsOneWidget);
    expect(find.text('Elige un tipo'), findsOneWidget);
    expect(find.text('Elige la fecha'), findsOneWidget);
  });

  testWidgets('al enviar manda los datos y abre el portal con el link', (
    tester,
  ) async {
    _pantallaAlta(tester);
    String? tenantEnviado;
    RegistroProspecto? enviado;
    await tester.pumpWidget(
      _app(
        registrar: (tenant, datos) async {
          tenantEnviado = tenant;
          enviado = datos;
          return PortalLink(
            eventId: _id,
            token: 'tok123',
            expiresAt: DateTime.utc(2027),
          );
        },
      ),
    );
    await tester.pumpAndSettle();
    await _llenar(tester);

    await tester.ensureVisible(find.text('Enviar y cotizar mi evento'));
    await tester.tap(find.text('Enviar y cotizar mi evento'));
    await tester.pumpAndSettle();

    expect(tenantEnviado, 'aurora');
    expect(enviado?.name, 'Ana López');
    expect(enviado?.type, 'boda');
    expect(enviado?.date.isUtc, isTrue);
    expect(find.text('Portal tok123'), findsOneWidget);
  });

  testWidgets('avisa cuando la fecha ya está ocupada sin bloquear', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app(ocupada: true));
    await tester.pumpAndSettle();
    await _llenar(tester);

    expect(find.textContaining('Esa fecha ya tiene un evento'), findsOneWidget);
  });

  testWidgets('lo opcional va plegado e invitados solo acepta números', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Invitados aproximados (opcional)'), findsNothing);
    await tester.tap(find.text('Agregar invitados, lugar o comentarios'));
    await tester.pumpAndSettle();

    final campo = find.widgetWithText(
      TextFormField,
      'Invitados aproximados (opcional)',
    );
    await tester.enterText(campo, '12a0');
    expect(find.text('120'), findsOneWidget);
  });
}
