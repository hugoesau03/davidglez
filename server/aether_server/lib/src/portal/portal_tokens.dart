import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

/// El link del portal vence este tiempo después de la fecha del evento, para
/// que el cliente pueda contestar la encuesta y ver documentos al terminar.
const Duration vigenciaDespuesDelEvento = Duration(days: 60);

/// 32 bytes aleatorios, en base64url sin relleno (43 caracteres).
String nuevoTokenDePortal() {
  final random = Random.secure();
  final bytes = List<int>.generate(32, (_) => random.nextInt(256));
  return base64Url.encode(bytes).replaceAll('=', '');
}

/// HMAC-SHA256 del token con `portalTokenHashPepper`. En la base de datos
/// solo se guarda esto, así una copia de la base no da acceso a los portales.
String hashDeTokenDePortal(Session session, String token) {
  final pepper = session.passwords['portalTokenHashPepper'];
  if (pepper == null || pepper.isEmpty) {
    throw StateError('Falta portalTokenHashPepper en config/passwords.yaml.');
  }
  return Hmac(
    sha256,
    utf8.encode(pepper),
  ).convert(utf8.encode(token)).toString();
}
