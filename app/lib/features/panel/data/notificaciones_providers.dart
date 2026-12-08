import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Cada cuánto se revisa si hay avisos nuevos mientras el panel está abierto.
const _cadaCuanto = Duration(seconds: 15);

/// Número de la campana; se actualiza solo cada minuto. Si el servidor no
/// responde, se queda con el último valor.
final noLeidasProvider = StreamProvider.autoDispose<int>((ref) async* {
  var ultimo = 0;
  while (true) {
    try {
      ultimo = await client.notificaciones.noLeidas();
    } on Object {
      // Sin red: se reintenta en la siguiente vuelta.
    }
    yield ultimo;
    await Future<void>.delayed(_cadaCuanto);
  }
});

final notificacionesProvider = FutureProvider.autoDispose<List<Notificacion>>(
  (ref) => client.notificaciones.listar(),
);

/// Marcar como leídas; los tests la reemplazan.
class GestionNotificaciones {
  GestionNotificaciones(this._ref);

  final Ref _ref;

  Future<void> marcarLeida(UuidValue id) async {
    await client.notificaciones.marcarLeida(id);
    _refrescar();
  }

  Future<void> marcarTodas() async {
    await client.notificaciones.marcarTodas();
    _refrescar();
  }

  void _refrescar() {
    _ref.invalidate(notificacionesProvider);
    _ref.invalidate(noLeidasProvider);
  }
}

final gestionNotificacionesProvider = Provider<GestionNotificaciones>(
  GestionNotificaciones.new,
);
