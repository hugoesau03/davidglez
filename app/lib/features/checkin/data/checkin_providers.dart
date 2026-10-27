import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Lista de invitados del evento para validar y buscar en la puerta.
final listaCheckinProvider = FutureProvider.autoDispose
    .family<List<InvitadoInfo>, UuidValue>(
      (ref, eventoId) => client.checkin.lista(eventoId),
    );

/// Registra la entrada de [personas] con el [token] del QR (o de la búsqueda
/// manual). Refresca la lista para que los lugares restantes sean los reales.
final registrarEntradaProvider =
    Provider<Future<ResultadoCheckin> Function(UuidValue, String, int)>(
      (ref) => (eventoId, token, personas) async {
        final r = await client.checkin.registrar(eventoId, token, personas);
        ref.invalidate(listaCheckinProvider(eventoId));
        return r;
      },
    );
