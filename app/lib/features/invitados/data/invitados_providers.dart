import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Invitación del invitado según el token firmado de su link.
final invitacionProvider = FutureProvider.autoDispose
    .family<Invitacion, String>((ref, token) {
      final actualizacion = Timer(
        const Duration(seconds: 30),
        ref.invalidateSelf,
      );
      ref.onDispose(actualizacion.cancel);
      return client.rsvp.invitacion(token);
    });

/// El invitado confirma (con cuántos) o avisa que no podrá asistir.
final responderRsvpProvider =
    Provider<Future<void> Function(String, bool, int)>(
      (ref) => (token, asistira, personas) async {
        await client.rsvp.responder(token, asistira, personas);
        ref.invalidate(invitacionProvider(token));
      },
    );
