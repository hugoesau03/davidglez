import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Máximo de intentos antes de dar el mensaje por fallido.
const int maxIntentosWhatsapp = 5;

/// Quien envía de verdad. En producción es [WhatsappCloudApi]; las pruebas
/// usan uno falso. Devuelve el id del mensaje en el proveedor.
abstract class EnviadorWhatsapp {
  Future<String> enviar({
    required String telefono,
    required String plantilla,
    required List<String> parametros,
  });
}

/// WhatsApp Cloud API de Meta. Credenciales en `passwords.yaml`
/// (`whatsappToken`, `whatsappPhoneId`); nunca en el repositorio.
class WhatsappCloudApi implements EnviadorWhatsapp {
  WhatsappCloudApi({
    required this.token,
    required this.phoneId,
    http.Client? cliente,
  }) : _cliente = cliente ?? http.Client();

  final String token;
  final String phoneId;
  final http.Client _cliente;

  /// Nulo si faltan credenciales: la cola espera sin gastar intentos.
  static WhatsappCloudApi? desdeSesion(Session session) {
    final token = session.passwords['whatsappToken'];
    final phoneId = session.passwords['whatsappPhoneId'];
    if (token == null || token.isEmpty || phoneId == null || phoneId.isEmpty) {
      return null;
    }
    return WhatsappCloudApi(token: token, phoneId: phoneId);
  }

  @override
  Future<String> enviar({
    required String telefono,
    required String plantilla,
    required List<String> parametros,
  }) async {
    final respuesta = await _cliente.post(
      Uri.https('graph.facebook.com', '/v21.0/$phoneId/messages'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'messaging_product': 'whatsapp',
        'to': telefono.replaceFirst('+', ''),
        'type': 'template',
        'template': {
          'name': plantilla,
          'language': {'code': 'es_MX'},
          'components': [
            if (parametros.isNotEmpty)
              {
                'type': 'body',
                'parameters': [
                  for (final p in parametros) {'type': 'text', 'text': p},
                ],
              },
          ],
        },
      }),
    );
    if (respuesta.statusCode != 200) {
      throw StateError('Meta respondió ${respuesta.statusCode}');
    }
    final cuerpo = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final mensajes = cuerpo['messages'] as List<dynamic>?;
    final id = mensajes?.isNotEmpty == true
        ? (mensajes!.first as Map<String, dynamic>)['id'] as String?
        : null;
    if (id == null) throw StateError('Meta no devolvió el id del mensaje');
    return id;
  }
}

/// Espera antes del siguiente intento: 1, 2, 4, 8 minutos…
Duration esperaReintento(int intentos) =>
    Duration(minutes: 1 << (intentos - 1).clamp(0, 10));

/// Pone un mensaje en la cola; no envía nada.
Future<WhatsappMessage> encolarWhatsapp(
  Session session, {
  required UuidValue tenantId,
  required String telefono,
  required String plantilla,
  List<String> parametros = const [],
  UuidValue? guestId,
  UuidValue? eventId,
  Transaction? transaction,
}) => WhatsappMessage.db.insertRow(
  session,
  WhatsappMessage(
    tenantId: tenantId,
    guestId: guestId,
    eventId: eventId,
    toPhone: telefono,
    template: plantilla,
    params: jsonEncode(parametros),
  ),
  transaction: transaction,
);

/// Envía los mensajes encolados que ya les toca. Un fallo no detiene a los
/// demás: se reintenta con espera creciente y, tras [maxIntentosWhatsapp],
/// queda como fallido. Devuelve cuántos salieron.
Future<int> procesarColaWhatsapp(
  Session session,
  EnviadorWhatsapp enviador,
  DateTime ahora,
) async {
  final pendientes = await WhatsappMessage.db.find(
    session,
    where: (t) =>
        t.status.equals(EstadoMensaje.encolado) &
        (t.nextAttemptAt <= ahora.toUtc()),
    orderByList: (t) => [t.nextAttemptAt.asc()],
    limit: 50,
  );
  var enviados = 0;
  for (final m in pendientes) {
    try {
      final id = await enviador.enviar(
        telefono: m.toPhone,
        plantilla: m.template,
        parametros: (jsonDecode(m.params) as List<dynamic>).cast<String>(),
      );
      await WhatsappMessage.db.updateRow(
        session,
        m.copyWith(
          status: EstadoMensaje.enviado,
          providerMessageId: id,
          attempts: m.attempts + 1,
          lastError: null,
          updatedAt: ahora.toUtc(),
        ),
      );
      enviados++;
    } on Object catch (e) {
      final intentos = m.attempts + 1;
      await WhatsappMessage.db.updateRow(
        session,
        m.copyWith(
          status: intentos >= maxIntentosWhatsapp
              ? EstadoMensaje.fallido
              : EstadoMensaje.encolado,
          attempts: intentos,
          lastError: e.toString(),
          nextAttemptAt: ahora.toUtc().add(esperaReintento(intentos)),
          updatedAt: ahora.toUtc(),
        ),
      );
    }
  }
  return enviados;
}
