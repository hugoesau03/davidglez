import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../../../shared/servidor.dart';
import '../../portal/data/portal_providers.dart';
import '../../portal/presentation/cotizador_screen.dart';
import '../data/panel_providers.dart';

/// P16 · Probar como cliente: el cotizador tal como lo ve el cliente (C2),
/// con el formulario que se está editando y un evento de ejemplo. Calcula con
/// el servidor y nunca envía nada.
class PruebaClienteScreen extends ConsumerWidget {
  const PruebaClienteScreen({super.key, required this.formId, this.hoy});

  final UuidValue formId;

  /// Solo para pruebas: fecha de "hoy" del evento de ejemplo.
  final DateTime? hoy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formulario = ref.watch(formularioProvider(formId));
    return formulario.when(
      loading: () =>
          const Scaffold(body: ListaEsqueleto(cantidad: 4, alto: 110)),
      error: (_, _) => Scaffold(
        appBar: BarraPanel(
          title: const Text('Probar como cliente'),
          actions: const [AccionesPanel()],
        ),
        body: Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar el formulario.',
            alReintentar: () => ref.invalidate(formularioProvider(formId)),
          ),
        ),
      ),
      data: (f) {
        final ejemplo = PortalEvent(
          eventId: formId,
          tenantName: 'Vista previa',
          eventType: f.form.eventTypes?.firstOrNull ?? 'boda',
          date: (hoy ?? DateTime.now()).toUtc().add(const Duration(days: 180)),
          status: EstadoEvento.prospecto,
          quoteFormId: formId,
          announcements: [],
          tasks: [],
          payments: [],
          modules: [],
          program: [],
          inviteGiftLinks: [],
        );
        return ProviderScope(
          overrides: [
            portalEventoProvider.overrideWith((ref, t) async => ejemplo),
            portalFormularioProvider.overrideWith((ref, t) async => f),
            calcularPortalProvider.overrideWithValue(
              (token, solicitud) => client.quote.calcular(solicitud),
            ),
            enviarCambioPortalProvider.overrideWithValue(
              (token, solicitud) async => throw AetherException(
                code: 'preview',
                message: 'Es una vista previa: no se envía nada al planeador.',
              ),
            ),
          ],
          child: CotizadorScreen(
            token: 'vista-previa',
            rutaVolver: '/panel/catalogo/${formId.uuid}',
          ),
        );
      },
    );
  }
}
