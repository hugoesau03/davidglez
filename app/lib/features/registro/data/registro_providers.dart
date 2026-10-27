import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// Marca del planeador dueño del link de registro.
final registroInfoProvider = FutureProvider.autoDispose
    .family<RegistroInfo, String>(
      (ref, tenant) => client.registro.marca(tenant),
    );

/// ¿Ya hay un evento confirmado en esa fecha? Solo informa.
final fechaOcupadaProvider = Provider<Future<bool> Function(String, DateTime)>(
  (ref) =>
      (tenant, fecha) => client.registro.fechaOcupada(tenant, fecha),
);

/// Envía el registro; los tests lo reemplazan por uno falso.
final registrarProspectoProvider =
    Provider<Future<PortalLink> Function(String, RegistroProspecto)>(
      (ref) =>
          (tenant, datos) => client.registro.registrar(tenant, datos),
    );
