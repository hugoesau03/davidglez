import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';
import 'checkin_local.dart';

/// Dónde se guarda la lista y las entradas pendientes en este dispositivo.
final almacenCheckinProvider = Provider<AlmacenLocal>((ref) => AlmacenPrefs());

final checkinLocalProvider = Provider.family<CheckinLocal, UuidValue>(
  (ref, eventoId) =>
      CheckinLocal(ref.watch(almacenCheckinProvider), eventoId.uuid),
);

/// Pide la lista al servidor; los tests la reemplazan.
final descargarListaProvider =
    Provider<Future<List<InvitadoInfo>> Function(UuidValue)>(
      (ref) =>
          (eventoId) => client.checkin.lista(eventoId),
    );

/// Manda una entrada al servidor; los tests la reemplazan.
final enviarEntradaProvider =
    Provider<Future<ResultadoCheckin> Function(UuidValue, String, int)>(
      (ref) =>
          (eventoId, token, personas) =>
              client.checkin.registrar(eventoId, token, personas),
    );

/// Entradas registradas sin señal que aún no llegan al servidor.
final pendientesCheckinProvider = FutureProvider.autoDispose
    .family<int, UuidValue>(
      (ref, eventoId) async =>
          (await ref.watch(checkinLocalProvider(eventoId)).pendientes()).length,
    );

/// Lista de invitados del evento para validar y buscar en la puerta. Con red:
/// manda primero lo pendiente, descarga la lista y la guarda en el
/// dispositivo. Sin red: usa la última lista guardada con las entradas
/// pendientes ya sumadas.
final listaCheckinProvider = FutureProvider.autoDispose
    .family<List<InvitadoInfo>, UuidValue>((ref, eventoId) async {
      final local = ref.watch(checkinLocalProvider(eventoId));
      final enviar = ref.watch(enviarEntradaProvider);
      final descargar = ref.watch(descargarListaProvider);
      try {
        await local.sincronizar((t, p) => enviar(eventoId, t, p));
        final lista = await descargar(eventoId);
        await local.guardarLista(lista);
      } on AetherException {
        rethrow;
      } on Object {
        if (await local.leerLista() == null) rethrow;
      }
      return local.listaConPendientes();
    });

/// Registra la entrada de [personas] con el [token] del QR (o de la búsqueda
/// manual). Si no hay red, valida contra la lista guardada y deja la entrada
/// en cola para sincronizar después.
final registrarEntradaProvider =
    Provider<Future<ResultadoCheckin> Function(UuidValue, String, int)>(
      (ref) => (eventoId, token, personas) async {
        final enviar = ref.read(enviarEntradaProvider);
        final local = ref.read(checkinLocalProvider(eventoId));
        ResultadoCheckin r;
        try {
          r = await enviar(eventoId, token, personas);
        } on AetherException {
          rethrow;
        } on Object {
          r = await local.registrarSinSenal(token, personas, DateTime.now());
        }
        ref.invalidate(listaCheckinProvider(eventoId));
        ref.invalidate(pendientesCheckinProvider(eventoId));
        return r;
      },
    );

/// Intenta mandar ya las entradas pendientes (botón "Sincronizar").
final sincronizarCheckinProvider =
    Provider<
      Future<({int enviados, int conflictos, int quedan})> Function(UuidValue)
    >(
      (ref) => (eventoId) async {
        final enviar = ref.read(enviarEntradaProvider);
        final r = await ref
            .read(checkinLocalProvider(eventoId))
            .sincronizar((t, p) => enviar(eventoId, t, p));
        ref.invalidate(listaCheckinProvider(eventoId));
        ref.invalidate(pendientesCheckinProvider(eventoId));
        return r;
      },
    );
