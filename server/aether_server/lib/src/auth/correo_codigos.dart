import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Correo del equipo (registro y cambio de contraseña) con su código.
///
/// Con `resendApiKey` en passwords.yaml se manda por Resend, desde
/// `emailFrom` (p. ej. `David González <no-reply@eventosdg.com>`). Sin la
/// llave, fuera de producción el código se imprime en la consola para
/// probar; en producción se registra el error.
EmailIdpConfig configCorreoEquipo() => EmailIdpConfigFromPasswords(
  sendRegistrationVerificationCode:
      (
        session, {
        required email,
        required accountRequestId,
        required verificationCode,
        required transaction,
      }) => _enviarCodigo(
        session,
        correo: email,
        codigo: verificationCode,
        asunto: 'Tu código para crear tu cuenta',
        texto: 'Usa este código para confirmar tu correo y crear tu cuenta:',
      ),
  sendPasswordResetVerificationCode:
      (
        session, {
        required email,
        required passwordResetRequestId,
        required verificationCode,
        required transaction,
      }) => _enviarCodigo(
        session,
        correo: email,
        codigo: verificationCode,
        asunto: 'Tu código para cambiar tu contraseña',
        texto: 'Usa este código para cambiar tu contraseña:',
      ),
);

Future<void> _enviarCodigo(
  Session session, {
  required String correo,
  required String codigo,
  required String asunto,
  required String texto,
}) async {
  final llave = session.passwords['resendApiKey'];
  if (llave == null || llave.isEmpty) {
    if (session.serverpod.runMode == ServerpodRunMode.production) {
      session.log(
        'No se mandó el código a $correo: falta resendApiKey.',
        level: LogLevel.error,
      );
    } else {
      session.log('Código para $correo: $codigo', level: LogLevel.warning);
    }
    return;
  }
  final remitente =
      session.passwords['emailFrom'] ??
      'Aether Eventos <no-reply@eventosdg.com>';
  try {
    final respuesta = await http
        .post(
          Uri.parse('https://api.resend.com/emails'),
          headers: {
            'Authorization': 'Bearer $llave',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'from': remitente,
            'to': [correo],
            'subject': asunto,
            'text':
                '$texto\n\n$codigo\n\nSi no lo pediste, ignora este correo.',
            'html':
                '<div style="font-family:Arial,sans-serif;font-size:16px;'
                'color:#222"><p>${_html(texto)}</p>'
                '<p style="font-size:28px;font-weight:bold;letter-spacing:4px">'
                '${_html(codigo)}</p><p style="color:#777;font-size:13px">'
                'Si no lo pediste, ignora este correo.</p></div>',
          }),
        )
        .timeout(const Duration(seconds: 15));
    if (respuesta.statusCode >= 300) {
      session.log(
        'Resend respondió ${respuesta.statusCode} al mandar a $correo: '
        '${respuesta.body}',
        level: LogLevel.error,
      );
    }
  } on Exception catch (e) {
    // Como el envío de Serverpod Cloud: un fallo se registra y no rompe el
    // registro; la persona puede pedir el código otra vez.
    session.log(
      'No se pudo mandar el código a $correo: $e',
      level: LogLevel.error,
    );
  }
}

String _html(String s) => const HtmlEscape().convert(s);
