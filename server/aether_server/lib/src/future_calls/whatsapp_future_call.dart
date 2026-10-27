import 'package:serverpod/serverpod.dart';

import '../whatsapp/cola_whatsapp.dart';

/// Vacía la cola de WhatsApp cada minuto. Sin credenciales de Meta no hace
/// nada: los mensajes esperan en la cola.
class WhatsappFutureCall extends FutureCall {
  Future<void> procesarCola(Session session) async {
    final enviador = WhatsappCloudApi.desdeSesion(session);
    if (enviador == null) return;
    final n = await procesarColaWhatsapp(session, enviador, DateTime.now());
    if (n > 0) session.log('WhatsApp enviados: $n');
  }
}
