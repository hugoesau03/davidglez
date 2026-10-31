import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';

import '../../../shared/servidor.dart';
import 'dialogo_soy_cliente.dart';
import 'login_diseno.dart';

/// Inicio de sesión del equipo del planeador. Solo entra quien fue invitado:
/// después de autenticarse, el servidor confirma la invitación (`equipo.yo`).
/// El flujo de correo (crear cuenta, código, contraseña) lo maneja el
/// [EmailAuthController] de Serverpod; aquí solo va el diseño.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.familiaFuente = 'Plus Jakarta Sans'});

  /// Fuente de Google Fonts; nulo usa la del sistema (pruebas sin red).
  final String? familiaFuente;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final EmailAuthController _correo;
  GoogleAuthController? _google;
  String? _error;
  bool _verContrasena = false;
  EmailFlowScreen? _pantallaAnterior;

  @override
  void initState() {
    super.initState();
    _correo = EmailAuthController(
      client: client,
      startScreen: EmailFlowScreen.startRegistration,
      onAuthenticated: _confirmarInvitacion,
      onError: (e) => setState(() => _error = mensajeDeErrorLogin(e)),
    )..addListener(_alCambiar);
    if (googleConfigurado) {
      _google = GoogleAuthController(
        client: client,
        onAuthenticated: _confirmarInvitacion,
        onError: (_) => setState(
          () => _error = 'No pudimos entrar con Google. Intenta de nuevo.',
        ),
      )..addListener(_alCambiar);
    }
  }

  void _alCambiar() {
    if (!mounted) return;
    setState(() {
      // Al cambiar de paso, el error del paso anterior ya no aplica.
      if (_correo.currentScreen != _pantallaAnterior) _error = null;
      _pantallaAnterior = _correo.currentScreen;
    });
  }

  @override
  void dispose() {
    _correo
      ..removeListener(_alCambiar)
      ..dispose();
    _google
      ?..removeListener(_alCambiar)
      ..dispose();
    super.dispose();
  }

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

  void _noDisponible(String proveedor) => setState(
    () => _error = 'Entrar con $proveedor todavía no está disponible.',
  );

  @override
  Widget build(BuildContext context) {
    return Theme(
      // El login siempre se ve claro, como en el diseño.
      data: temaAether(
        brillo: Brightness.light,
        familiaFuente: widget.familiaFuente,
        paleta: const PaletaMarca(
          primario: ColoresLogin.negro,
          acento: ColoresLogin.oro,
        ),
      ),
      child: Scaffold(
        backgroundColor: ColoresLogin.fondo,
        body: FondoAether(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 32,
                ),
                child: TarjetaLogin(child: _contenido()),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _contenido() {
    final pantalla = _correo.currentScreen;
    final cargando = _correo.isLoading || (_google?.isLoading ?? false);
    final conAtajos =
        pantalla == EmailFlowScreen.startRegistration ||
        pantalla == EmailFlowScreen.login;
    return AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: IsotipoAether(tamano: 52)),
          const SizedBox(height: 22),
          const Text(
            'Panel del planeador',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              height: 1.1,
              color: ColoresLogin.texto,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _subtitulo(pantalla),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              height: 1.3,
              color: ColoresLogin.textoSuave,
            ),
          ),
          const SizedBox(height: 28),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: ColoresLogin.error),
              ),
            ),
          ..._campos(pantalla),
          const SizedBox(height: 20),
          BotonPrincipalLogin(
            texto: _textoBoton(pantalla),
            cargando: cargando,
            alPresionar: () => _accionPrincipal(pantalla),
          ),
          if (pantalla == EmailFlowScreen.login)
            Align(
              child: TextButton(
                onPressed: () =>
                    _correo.navigateTo(EmailFlowScreen.requestPasswordReset),
                style: TextButton.styleFrom(
                  foregroundColor: ColoresLogin.textoSuave,
                ),
                child: const Text('¿Olvidaste tu contraseña?'),
              ),
            ),
          if (pantalla == EmailFlowScreen.verifyRegistration ||
              pantalla == EmailFlowScreen.verifyPasswordReset)
            Align(
              child: TextButton(
                onPressed: cargando ? null : _correo.resendVerificationCode,
                style: TextButton.styleFrom(
                  foregroundColor: ColoresLogin.textoSuave,
                ),
                child: const Text('Reenviar código'),
              ),
            ),
          if (conAtajos) ...[
            const SeparadorLogin(),
            BotonSecundarioLogin(
              texto: 'Continuar con Google',
              icono: const LogoGoogle(),
              alPresionar: cargando
                  ? null
                  : _google == null
                  ? () => _noDisponible('Google')
                  : _google!.signIn,
            ),
            const SizedBox(height: 12),
            BotonSecundarioLogin(
              texto: 'Continuar con Apple',
              icono: const Icon(Icons.apple, size: 26, color: Colors.black),
              alPresionar: cargando ? null : () => _noDisponible('Apple'),
            ),
            if (entradaDemo) ...[
              const SizedBox(height: 12),
              BotonSecundarioLogin(
                texto: 'Entrar como demo (solo desarrollo)',
                icono: const Icon(Icons.mail_outline, size: 24),
                alPresionar: cargando ? null : _entrarComoDemo,
              ),
              const SizedBox(height: 12),
              BotonSecundarioLogin(
                texto: 'Cliente demo (solo desarrollo)',
                icono: const Icon(Icons.person_outline, size: 24),
                alPresionar: cargando ? null : _entrarComoClienteDemo,
              ),
            ],
          ],
          const SizedBox(height: 24),
          _pie(pantalla),
          if (conAtajos) ...[
            const SizedBox(height: 4),
            PieLogin(
              pregunta: '¿Eres cliente? ',
              accion: 'Entra a tu evento',
              alPresionar: _soyCliente,
            ),
          ],
        ],
      ),
    );
  }

  String _subtitulo(EmailFlowScreen p) => switch (p) {
    EmailFlowScreen.startRegistration =>
      'Crea tu cuenta con el\ncorreo de tu invitación',
    EmailFlowScreen.login => 'Inicia sesión con tu correo',
    EmailFlowScreen.verifyRegistration || EmailFlowScreen.verifyPasswordReset =>
      'Te enviamos un código a ${_correo.emailController.text.trim()}. '
          'Escríbelo aquí.',
    EmailFlowScreen.completeRegistration => 'Elige tu contraseña',
    EmailFlowScreen.requestPasswordReset =>
      'Escribe tu correo y te mandaremos un código para cambiar tu contraseña.',
    EmailFlowScreen.completePasswordReset => 'Elige una contraseña nueva',
  };

  String _textoBoton(EmailFlowScreen p) => switch (p) {
    EmailFlowScreen.startRegistration => 'Continuar',
    EmailFlowScreen.login => 'Iniciar sesión',
    EmailFlowScreen.verifyRegistration ||
    EmailFlowScreen.verifyPasswordReset => 'Verificar',
    EmailFlowScreen.completeRegistration => 'Crear cuenta',
    EmailFlowScreen.requestPasswordReset => 'Enviar código',
    EmailFlowScreen.completePasswordReset => 'Cambiar contraseña',
  };

  void _accionPrincipal(EmailFlowScreen p) {
    setState(() => _error = null);
    switch (p) {
      case EmailFlowScreen.startRegistration:
        _correo.startRegistration();
      case EmailFlowScreen.login:
        _correo.login();
      case EmailFlowScreen.verifyRegistration:
        _correo.verifyRegistrationCode();
      case EmailFlowScreen.verifyPasswordReset:
        _correo.verifyPasswordResetCode();
      case EmailFlowScreen.completeRegistration:
        _correo.finishRegistration();
      case EmailFlowScreen.requestPasswordReset:
        _correo.startPasswordReset();
      case EmailFlowScreen.completePasswordReset:
        _correo.finishPasswordReset();
    }
  }

  Widget _campoCorreo(EmailFlowScreen p) => CampoLogin(
    controller: _correo.emailController,
    hint: 'Correo',
    icono: Icons.mail_outline,
    teclado: TextInputType.emailAddress,
    autofill: const [AutofillHints.email],
    alEnviar: p == EmailFlowScreen.login ? null : () => _accionPrincipal(p),
  );

  Widget _campoContrasena(EmailFlowScreen p, {bool nueva = false}) =>
      CampoLogin(
        controller: _correo.passwordController,
        hint: nueva ? 'Contraseña nueva' : 'Contraseña',
        icono: Icons.lock_outline,
        oculto: !_verContrasena,
        autofill: [
          if (nueva) AutofillHints.newPassword else AutofillHints.password,
        ],
        alEnviar: () => _accionPrincipal(p),
        sufijo: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            tooltip: _verContrasena ? 'Ocultar' : 'Mostrar',
            onPressed: () => setState(() => _verContrasena = !_verContrasena),
            icon: Icon(
              _verContrasena
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: ColoresLogin.textoSuave,
            ),
          ),
        ),
      );

  List<Widget> _campos(EmailFlowScreen p) => switch (p) {
    EmailFlowScreen.startRegistration ||
    EmailFlowScreen.requestPasswordReset => [_campoCorreo(p)],
    EmailFlowScreen.login => [
      _campoCorreo(p),
      const SizedBox(height: 12),
      _campoContrasena(p),
    ],
    EmailFlowScreen.verifyRegistration ||
    EmailFlowScreen.verifyPasswordReset => [
      CampoLogin(
        controller: _correo.verificationCodeController,
        hint: 'Código',
        icono: Icons.pin_outlined,
        autofill: const [AutofillHints.oneTimeCode],
        alEnviar: () => _accionPrincipal(p),
      ),
    ],
    EmailFlowScreen.completeRegistration => [_campoContrasena(p, nueva: true)],
    EmailFlowScreen.completePasswordReset => [_campoContrasena(p, nueva: true)],
  };

  Widget _pie(EmailFlowScreen p) => switch (p) {
    EmailFlowScreen.startRegistration => PieLogin(
      pregunta: '¿Ya tienes cuenta? ',
      accion: 'Inicia sesión',
      alPresionar: () => _correo.navigateTo(EmailFlowScreen.login),
    ),
    EmailFlowScreen.login => PieLogin(
      pregunta: '¿Primera vez aquí? ',
      accion: 'Crea tu cuenta',
      alPresionar: () => _correo.navigateTo(EmailFlowScreen.startRegistration),
    ),
    EmailFlowScreen.verifyRegistration ||
    EmailFlowScreen.completeRegistration => PieLogin(
      pregunta: '¿Otro correo? ',
      accion: 'Volver',
      alPresionar: () => _correo.navigateTo(EmailFlowScreen.startRegistration),
    ),
    _ => PieLogin(
      pregunta: '¿Ya la recordaste? ',
      accion: 'Inicia sesión',
      alPresionar: () => _correo.navigateTo(EmailFlowScreen.login),
    ),
  };
}
