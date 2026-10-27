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

/// Un link de portal nuevo para un evento con fecha [fechaEvento]: el token en
/// claro (solo para entregarlo), su HMAC para guardar y cuándo vence.
({String token, String hash, DateTime expiresAt}) emitirLinkDePortal(
  Session session,
  DateTime fechaEvento,
) {
  final token = nuevoTokenDePortal();
  final ahora = DateTime.now().toUtc();
  final referencia = fechaEvento.isAfter(ahora) ? fechaEvento : ahora;
  return (
    token: token,
    hash: hashDeTokenDePortal(session, token),
    expiresAt: referencia.add(vigenciaDespuesDelEvento),
  );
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
