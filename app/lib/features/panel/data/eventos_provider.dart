import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

final eventosProvider = FutureProvider.autoDispose<List<EventSummary>>(
  (ref) => client.eventos.listar(),
);
