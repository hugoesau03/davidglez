import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

String _firma(Session session, String guestId) {
  final pepper = session.passwords['portalTokenHashPepper'];
  if (pepper == null || pepper.isEmpty) {
    throw StateError('Falta portalTokenHashPepper en config/passwords.yaml.');
  }
  return base64Url
      .encode(
        Hmac(
          sha256,
          utf8.encode('invitado:$pepper'),
        ).convert(utf8.encode(guestId)).bytes,
      )
      .replaceAll('=', '');
}

/// Token firmado de la invitación: `<id del invitado>.<HMAC>`. No se guarda;
/// el servidor lo recalcula, así el planeador siempre puede volver a compartirlo
/// y nadie puede adivinarlo ni falsificarlo (CLAUDE.md sección 13).
String tokenDeInvitado(Session session, UuidValue guestId) =>
    '${guestId.uuid}.${_firma(session, guestId.uuid)}';

/// El id del invitado si [token] trae una firma válida; nulo si no.
UuidValue? idDeTokenDeInvitado(Session session, String token) {
  final partes = token.split('.');
  if (partes.length != 2) return null;
  final UuidValue id;
  try {
    id = UuidValue.fromString(partes[0]);
  } on FormatException {
    return null;
  }
  final esperada = _firma(session, id.uuid);
  return _igualesEnTiempoConstante(esperada, partes[1]) ? id : null;
}

bool _igualesEnTiempoConstante(String a, String b) {
  if (a.length != b.length) return false;
  var resultado = 0;
  for (var i = 0; i < a.length; i++) {
    resultado |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
  }
  return resultado == 0;
}

/// Lugares con los que puede entrar el invitado: los confirmados si ya
/// respondió, y los asignados mientras no haya respondido.
int lugaresPermitidos(Guest g) => g.seatsConfirmed ?? g.seatsAssigned;

/// Decide una entrada en la puerta. Función pura para poder probarla aislada.
({String status, int entered, String message}) decidirEntrada({
  required Guest guest,
  required int yaDentro,
  required int personas,
}) {
  if (guest.rsvp == EstadoRsvp.noAsistira) {
    return (
      status: 'no_confirmado',
      entered: 0,
      message: 'Este invitado avisó que no asistirá.',
    );
  }
  final permitidos = lugaresPermitidos(guest);
  final restantes = permitidos - yaDentro;
  if (restantes <= 0) {
    return (
      status: 'ya_usado',
      entered: 0,
      message: 'Esta invitación ya entró completa.',
    );
  }
  if (personas < 1 || personas > restantes) {
    return (
      status: 'excede',
      entered: 0,
      message: 'Solo quedan $restantes lugares en esta invitación.',
    );
  }
  final completa = yaDentro + personas == permitidos;
  return (
    status: completa ? 'ok' : 'parcial',
    entered: personas,
    message: completa ? 'Bienvenido' : 'Entrada parcial registrada.',
  );
}
