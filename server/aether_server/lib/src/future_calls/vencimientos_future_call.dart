import 'package:serverpod/serverpod.dart';

import '../quoting/vencimientos.dart';

/// Tarea diaria: vence las cotizaciones enviadas que pasaron su vigencia.
/// Nunca corre dentro de la petición de un usuario (CLAUDE.md principio 7).
class VencimientosFutureCall extends FutureCall {
  Future<void> revisar(Session session) async {
    final vencidas = await vencerCotizaciones(session, DateTime.now());
    session.log('Cotizaciones vencidas: $vencidas');
  }
}
