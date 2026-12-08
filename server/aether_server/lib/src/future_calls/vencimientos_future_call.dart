import 'package:serverpod/serverpod.dart';

import '../notificaciones/pagos_vencidos.dart';
import '../quoting/vencimientos.dart';

/// Tarea diaria: vence las cotizaciones enviadas que pasaron su vigencia y
/// avisa de los pagos vencidos.
/// Nunca corre dentro de la petición de un usuario (CLAUDE.md principio 7).
class VencimientosFutureCall extends FutureCall {
  Future<void> revisar(Session session) async {
    final vencidas = await vencerCotizaciones(session, DateTime.now());
    session.log('Cotizaciones vencidas: $vencidas');
    final pagos = await avisarPagosVencidos(session, DateTime.now());
    session.log('Pagos vencidos revisados: $pagos');
  }
}
