import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../shared/servidor.dart';
import 'dialogo_soy_cliente.dart';
import 'textos_login.dart';

/// Inicio de sesión del equipo del planeador. Solo entra quien fue invitado:
/// después de autenticarse, el servidor confirma la invitación (`equipo.yo`).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? _error;

  Future<void> _confirmarInvitacion() async {
    try {
      await client.equipo.yo();
      if (mounted) context.go('/panel');
    } on AetherException catch (e) {
      await client.auth.signOutDevice();
      setState(() => _error = e.message);
    } catch (_) {
      await client.auth.signOutDevice();
      setState(
        () => _error = 'No pudimos conectar con el servidor. Intenta de nuevo.',
      );
    }
  }

  /// Atajo de desarrollo: entra como el admin del planeador demo.
  Future<void> _entrarComoDemo() async {
    try {
      await client.auth.updateSignedInUser(await client.dev.entrarComoDemo());
      await _confirmarInvitacion();
    } on AetherException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(
        () => _error = 'No pudimos conectar con el servidor. Intenta de nuevo.',
      );
    }
  }

  /// "Soy cliente": entra con el link de su planeador.
  Future<void> _soyCliente() async {
    final token = await showDialog<String>(
      context: context,
      builder: (_) => const DialogoSoyCliente(),
    );
    if (token != null && mounted) context.go('/mi-evento/$token');
  }

  /// Atajo de desarrollo: abre el portal del primer evento del planeador demo.
  Future<void> _entrarComoClienteDemo() async {
    try {
      final link = await client.dev.entrarComoClienteDemo();
      if (mounted) context.go('/mi-evento/${link.token}');
    } on AetherException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(
        () => _error = 'No pudimos conectar con el servidor. Intenta de nuevo.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Text(
                    'Panel del planeador',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 24),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        _error!,
                        style: TextStyle(color: colores.error),
                      ),
                    ),
                  SignInLocalizationProvider(
                    basic: textosBasicos,
                    email: textosCorreo,
                    passwordRequirementTexts: textosContrasena,
                    child: SignInWidget(
                      client: client,
                      disableAnonymousSignInWidget: true,
                      disableGoogleSignInWidget: !googleConfigurado,
                      disableAppleSignInWidget: true,
                      disableGitHubSignInWidget: true,
                      disableMicrosoftSignInWidget: true,
                      disableFacebookSignInWidget: true,
                      onAuthenticated: _confirmarInvitacion,
                      onError: (_) => setState(
                        () => _error =
                            'No pudimos iniciar sesión. Revisa tu correo y contraseña.',
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _soyCliente,
                      icon: const Icon(Icons.person_outline),
                      label: const Text('Soy cliente'),
                    ),
                  ),
                  if (entradaDemo) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _entrarComoDemo,
                        child: const Text('Entrar como demo (solo desarrollo)'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _entrarComoClienteDemo,
                        child: const Text(
                          'Entrar como cliente demo (solo desarrollo)',
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
