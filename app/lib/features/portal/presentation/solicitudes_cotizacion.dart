import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/widgets/extras_cotizacion.dart';
import '../data/portal_providers.dart';

class SolicitudesCotizacion extends ConsumerWidget {
  const SolicitudesCotizacion({
    super.key,
    required this.token,
    required this.evento,
  });

  final String token;
  final PortalEvent evento;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modulo = evento.modules
        .where((m) => m.module == ModuloPortal.cotizador)
        .firstOrNull;
    if (modulo?.active == false) return const SizedBox.shrink();
    return ExtrasCotizacion(
      base: evento.acceptedBaseTotal,
      extras: evento.extras ?? [],
      token: token,
      equipo: false,
      guardar: modulo?.readOnly == true
          ? null
          : ref.watch(guardarExtraPortalProvider(token)),
    );
  }
}
