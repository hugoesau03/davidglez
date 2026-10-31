import 'package:aether_app/features/auth/presentation/login_diseno.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  test('los errores del login se muestran en español', () {
    expect(
      mensajeDeErrorLogin(Exception('Invalid email address')),
      'Escribe un correo válido.',
    );
    expect(
      mensajeDeErrorLogin(
        Exception('Invalid email or password. Please check your credentials'),
      ),
      'Correo o contraseña incorrectos.',
    );
    expect(
      mensajeDeErrorLogin(Exception('Too many failed login attempts.')),
      contains('Demasiados intentos'),
    );
    expect(
      mensajeDeErrorLogin(Exception('The verification code has expired.')),
      'El código venció. Pide uno nuevo.',
    );
    expect(
      mensajeDeErrorLogin(Exception('algo raro')),
      'No pudimos continuar. Intenta de nuevo.',
    );
  });

  testWidgets('la tarjeta del login cabe a 390 px sin desbordarse', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final correo = TextEditingController();
    addTearDown(correo.dispose);
    var continuar = 0;
    var iniciar = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FondoAether(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: TarjetaLogin(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(child: IsotipoAether()),
                      const Text('Panel del planeador'),
                      CampoLogin(
                        controller: correo,
                        hint: 'Correo',
                        icono: Icons.mail_outline,
                      ),
                      BotonPrincipalLogin(
                        texto: 'Continuar',
                        alPresionar: () => continuar++,
                      ),
                      const SeparadorLogin(),
                      BotonSecundarioLogin(
                        texto: 'Continuar con Google',
                        icono: const LogoGoogle(),
                        alPresionar: () {},
                      ),
                      BotonSecundarioLogin(
                        texto: 'Entrar como demo (solo desarrollo)',
                        icono: const Icon(Icons.mail_outline),
                        alPresionar: () {},
                      ),
                      PieLogin(
                        pregunta: '¿Ya tienes cuenta? ',
                        accion: 'Inicia sesión',
                        alPresionar: () => iniciar++,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Correo'), findsOneWidget);
    expect(find.text('o'), findsOneWidget);
    await tester.tap(find.text('Continuar'));
    await tester.tap(find.text('Inicia sesión'));
    expect(continuar, 1);
    expect(iniciar, 1);
  });

  testWidgets('el botón principal muestra carga y no responde', (tester) async {
    var veces = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BotonPrincipalLogin(
            texto: 'Continuar',
            cargando: true,
            alPresionar: () => veces++,
          ),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Continuar'), findsNothing);
    await tester.tap(find.byType(BotonPrincipalLogin));
    expect(veces, 0);
  });
}
