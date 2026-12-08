import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart'
    show fechaParaServidor, formatoFechaEvento;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'acciones_panel.dart';
import '../data/panel_providers.dart';
import 'etiquetas_evento.dart';

const _etapasIniciales = [
  EstadoEvento.prospecto,
  EstadoEvento.cotizado,
  EstadoEvento.confirmado,
];

String? _obligatorio(String? v) =>
    v == null || v.trim().isEmpty ? 'Campo obligatorio' : null;

/// P4 · Nuevo evento: alta a mano cuando el cliente llama o escribe.
class NuevoEventoScreen extends ConsumerStatefulWidget {
  const NuevoEventoScreen({super.key, this.fechaInicial});

  /// Día tocado en el calendario (P3).
  final DateTime? fechaInicial;

  @override
  ConsumerState<NuevoEventoScreen> createState() => _NuevoEventoScreenState();
}

class _NuevoEventoScreenState extends ConsumerState<NuevoEventoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _telefono = TextEditingController();
  final _lugar = TextEditingController();
  String? _tipo;
  DateTime? _fecha;
  EstadoEvento _etapa = EstadoEvento.prospecto;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _fecha = widget.fechaInicial;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _telefono.dispose();
    _lugar.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha ?? hoy,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 5),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    final mensajes = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _guardando = true);
    try {
      final lugar = _lugar.text.trim();
      await ref.read(crearEventoProvider)(
        NuevoEvento(
          clientName: _nombre.text.trim(),
          clientPhone: _telefono.text.trim(),
          type: _tipo!,
          date: fechaParaServidor(_fecha!),
          place: lugar.isEmpty ? null : lugar,
          status: _etapa,
        ),
      );
      mensajes.showSnackBar(const SnackBar(content: Text('Evento creado')));
      router.go('/panel/eventos');
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
      if (mounted) setState(() => _guardando = false);
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos crear el evento.')),
      );
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BarraPanel(
        title: const Text('Nuevo evento'),
        actions: const [AccionesPanel()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextFormField(
                  controller: _nombre,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Cliente'),
                  validator: _obligatorio,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _telefono,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'WhatsApp'),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _tipo,
                  decoration: const InputDecoration(
                    labelText: 'Tipo de evento',
                  ),
                  items: [
                    for (final t in tiposDeEvento)
                      DropdownMenuItem(
                        value: t,
                        child: Text(etiquetaTipoEvento(t)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _tipo = v),
                  validator: (v) => v == null ? 'Elige un tipo' : null,
                ),
                const SizedBox(height: 16),
                FormField<DateTime>(
                  validator: (_) => _fecha == null ? 'Elige la fecha' : null,
                  builder: (campo) => InkWell(
                    onTap: _elegirFecha,
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Fecha',
                        errorText: campo.errorText,
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        _fecha == null ? '' : formatoFechaEvento(_fecha!),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _lugar,
                  decoration: const InputDecoration(labelText: 'Lugar'),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<EstadoEvento>(
                  initialValue: _etapa,
                  decoration: const InputDecoration(labelText: 'Etapa inicial'),
                  items: [
                    for (final e in _etapasIniciales)
                      DropdownMenuItem(
                        value: e,
                        child: Text(etiquetaEstadoEvento(e)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _etapa = v!),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _guardando ? null : _crear,
                  child: const Text('Crear evento'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
