import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

/// Clientes del planeador con buscador por nombre, teléfono o correo.
class ClientesScreen extends ConsumerStatefulWidget {
  const ClientesScreen({super.key});

  @override
  ConsumerState<ClientesScreen> createState() => _ClientesScreenState();
}

class _ClientesScreenState extends ConsumerState<ClientesScreen> {
  String _busqueda = '';
  Timer? _espera;

  @override
  void dispose() {
    _espera?.cancel();
    super.dispose();
  }

  void _alEscribir(String texto) {
    _espera?.cancel();
    _espera = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _busqueda = texto.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final clientes = ref.watch(clientesProvider(_busqueda));

    return Scaffold(
      appBar: BarraPanel(
        title: const Text('Clientes'),
        actions: const [AccionesPanel()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: TextField(
                  onChanged: _alEscribir,
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    hintText: 'Nombre, teléfono o correo',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              Expanded(
                child: clientes.when(
                  loading: () => ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (var i = 0; i < 5; i++)
                        const Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: TarjetaEsqueleto(alto: 72),
                        ),
                    ],
                  ),
                  error: (_, _) => EstadoError(
                    mensaje: 'No pudimos cargar tus clientes.',
                    alReintentar: () =>
                        ref.invalidate(clientesProvider(_busqueda)),
                  ),
                  data: (lista) {
                    if (lista.isEmpty) {
                      return ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          _busqueda.isEmpty
                              ? const EstadoVacio(
                                  icono: Icons.people_outline,
                                  titulo: 'Aún no tienes clientes.',
                                  mensaje:
                                      'Aparecerán aquí cuando registres un '
                                      'evento o llegue un prospecto.',
                                )
                              : EstadoVacio(
                                  icono: Icons.search_off,
                                  titulo:
                                      'Ningún cliente coincide con "$_busqueda".',
                                  mensaje:
                                      'Revisa cómo lo escribiste o busca por '
                                      'teléfono o correo.',
                                ),
                        ],
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () =>
                          ref.refresh(clientesProvider(_busqueda).future),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        itemCount: lista.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (_, i) =>
                            _TarjetaCliente(cliente: lista[i]),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TarjetaCliente extends StatelessWidget {
  const _TarjetaCliente({required this.cliente});

  final ClienteResumen cliente;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final contacto = [
      if (cliente.phone != null && cliente.phone!.isNotEmpty) cliente.phone!,
      if (cliente.email != null && cliente.email!.isNotEmpty) cliente.email!,
    ].join(' · ');
    final eventos = cliente.eventCount == 1
        ? '1 evento'
        : '${cliente.eventCount} eventos';
    final proximo = cliente.nextEventDate == null
        ? null
        : 'Próximo: ${etiquetaTipoEvento(cliente.nextEventType ?? '')} · '
              '${formatoFechaEvento(cliente.nextEventDate!)}';

    return Card(
      child: ListTile(
        onTap: () => context.go('/panel/clientes/${cliente.id}'),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: tema.colorScheme.primary.withValues(alpha: 0.16),
          foregroundColor: tema.colorScheme.primary,
          child: Text(inicialesCliente(cliente.name)),
        ),
        title: Text(cliente.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (contacto.isNotEmpty) Text(contacto),
            Text(proximo == null ? eventos : '$eventos · $proximo'),
          ],
        ),
        trailing: cliente.origin == null
            ? null
            : Text(
                etiquetaOrigenCliente(cliente.origin!),
                style: tema.textTheme.labelSmall?.copyWith(
                  color: tema.colorScheme.onSurfaceVariant,
                ),
              ),
      ),
    );
  }
}

String inicialesCliente(String nombre) => nombre
    .trim()
    .split(RegExp(r'\s+'))
    .where((p) => p.isNotEmpty)
    .take(2)
    .map((p) => p[0].toUpperCase())
    .join();

const _origenes = {
  'pagina_web': 'Página web',
  'link_registro': 'Link de registro',
  'manual': 'Manual',
  'demo': 'Demo',
};

String etiquetaOrigenCliente(String origen) => _origenes[origen] ?? origen;
