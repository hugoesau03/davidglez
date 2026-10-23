import 'dart:async';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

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
      appBar: AppBar(title: const Text('Clientes')),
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
                          child: Esqueleto(alto: 72, radio: 16),
                        ),
                    ],
                  ),
                  error: (_, _) => _Aviso(
                    texto:
                        'No pudimos cargar tus clientes. Revisa tu conexión e intenta de nuevo.',
                    accion: TextButton(
                      onPressed: () =>
                          ref.invalidate(clientesProvider(_busqueda)),
                      child: const Text('Reintentar'),
                    ),
                  ),
                  data: (lista) {
                    if (lista.isEmpty) {
                      return _Aviso(
                        texto: _busqueda.isEmpty
                            ? 'Aún no tienes clientes. Aparecerán aquí cuando registres un evento o llegue un prospecto.'
                            : 'Ningún cliente coincide con "$_busqueda".',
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: tema.colorScheme.primary.withValues(alpha: 0.16),
          foregroundColor: tema.colorScheme.primary,
          child: Text(_iniciales(cliente.name)),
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
                _etiquetaOrigen(cliente.origin!),
                style: tema.textTheme.labelSmall?.copyWith(
                  color: tema.colorScheme.onSurfaceVariant,
                ),
              ),
      ),
    );
  }
}

String _iniciales(String nombre) => nombre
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

String _etiquetaOrigen(String origen) => _origenes[origen] ?? origen;

class _Aviso extends StatelessWidget {
  const _Aviso({required this.texto, this.accion});

  final String texto;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              texto,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            ?accion,
          ],
        ),
      ),
    );
  }
}
