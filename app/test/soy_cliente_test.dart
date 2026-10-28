import 'package:aether_app/features/auth/presentation/dialogo_soy_cliente.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _token = 'abcdefghijklmnopqrstuvwxyz0123456789_-ABCDE';

void main() {
  test('tokenDeLinkDePortal entiende el link completo o el token solo', () {
    expect(
      tokenDeLinkDePortal('https://aurora.aethereventos.mx/mi-evento/$_token'),
      _token,
    );
    expect(
      tokenDeLinkDePortal('  http://localhost:5000/mi-evento/$_token/cotizar '),
      _token,
    );
    expect(tokenDeLinkDePortal(_token), _token);
    expect(tokenDeLinkDePortal(''), isNull);
    expect(tokenDeLinkDePortal('hola'), isNull);
    expect(tokenDeLinkDePortal('https://x.mx/registro/demo'), isNull);
  });

  testWidgets('el diálogo rechaza lo inválido y entrega el token', (
    tester,
  ) async {
    String? token;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => token = await showDialog(
              context: context,
              builder: (_) => const DialogoSoyCliente(),
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'hola');
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('no parece correcto'), findsOneWidget);
    expect(token, isNull);

    await tester.enterText(
      find.byType(TextField),
      'https://x.mx/mi-evento/$_token',
    );
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();
    expect(token, _token);
  });
}
