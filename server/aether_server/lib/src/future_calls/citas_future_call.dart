import 'package:serverpod/serverpod.dart';

import '../agenda/citas_endpoint.dart';

/// Cada 15 minutos encola el recordatorio de 24 h de las citas que ya les toca.
class CitasFutureCall extends FutureCall {
  Future<void> recordatorios(Session session) async {
    final n = await enviarRecordatoriosDeCitas(session, DateTime.now());
    if (n > 0) session.log('Recordatorios de citas encolados: $n');
  }
}
