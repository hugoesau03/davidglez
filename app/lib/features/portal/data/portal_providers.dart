import 'package:aether_client/aether_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

/// El evento del cliente según el token de su link. Un token vencido o
/// revocado llega como `AetherException(invalid_link)`.
final portalEventoProvider = FutureProvider.autoDispose
    .family<PortalEvent, String>((ref, token) => client.portal.miEvento(token));
