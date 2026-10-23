import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Quién usa el panel: nombre para el saludo y rol para el menú.
final yoProvider = FutureProvider<AppUser>((ref) => client.equipo.yo());

final tableroProvider = FutureProvider.autoDispose<TableroResumen>(
  (ref) => client.tablero.resumen(),
);

final eventosProvider = FutureProvider.autoDispose<List<EventSummary>>(
  (ref) => client.eventos.listar(),
);
