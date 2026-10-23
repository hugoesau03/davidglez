import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../shared/servidor.dart';
import '../data/eventos_provider.dart';
import 'etiquetas_evento.dart';

class PanelScreen extends ConsumerWidget {
  const PanelScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventos = ref.watch(eventosProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eventos'),
        actions: [
          TextButton(
            onPressed: () => client.auth.signOutDevice(),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: eventos.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => _Mensaje(
              texto: 'No pudimos cargar los eventos.',
              accion: TextButton(
                onPressed: () => ref.invalidate(eventosProvider),
                child: const Text('Reintentar'),
              ),
            ),
            data: (lista) => lista.isEmpty
                ? const _Mensaje(texto: 'Aún no hay eventos.')
                : RefreshIndicator(
                    onRefresh: () => ref.refresh(eventosProvider.future),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: lista.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) => _TarjetaEvento(evento: lista[i]),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _TarjetaEvento extends StatelessWidget {
  const _TarjetaEvento({required this.evento});

  final EventSummary evento;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colorEstado = colorEstadoEvento(evento.status, tema.colorScheme);
    final detalle = [
      formatoFechaEvento(evento.date),
      if (evento.place != null) evento.place!,
    ].join(' · ');

    return Card(
      child: ListTile(
        title: Text(
          '${etiquetaTipoEvento(evento.type)} · ${evento.clientName}',
        ),
        subtitle: Text(detalle),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: colorEstado),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            etiquetaEstadoEvento(evento.status),
            style: tema.textTheme.labelMedium?.copyWith(color: colorEstado),
          ),
        ),
      ),
    );
  }
}

class _Mensaje extends StatelessWidget {
  const _Mensaje({required this.texto, this.accion});

  final String texto;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text(texto), ?accion],
      ),
    );
  }
}
