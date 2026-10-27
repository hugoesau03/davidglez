import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/etiquetas_evento.dart';
import '../../portal/presentation/portal_screen.dart' show colorDeMarca;
import '../data/registro_providers.dart';

/// A4 · Link de registro: el prospecto deja sus datos y pasa a su portal.
class RegistroScreen extends ConsumerWidget {
  const RegistroScreen({super.key, required this.tenant});

  final String tenant;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(registroInfoProvider(tenant));
    return info.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              e is AetherException
                  ? e.message
                  : 'No pudimos abrir el registro. Intenta de nuevo.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      data: (marca) => Theme(
        data: temaAether(
          brillo: Theme.of(context).brightness,
          familiaFuente: null,
          paleta: PaletaMarca(
            primario:
                colorDeMarca(marca.primaryColor) ??
                const PaletaMarca().primario,
            acento:
                colorDeMarca(marca.secondaryColor) ??
                const PaletaMarca().acento,
          ),
        ),
        child: _Formulario(tenant: tenant, marca: marca),
      ),
    );
  }
}

class _Formulario extends ConsumerStatefulWidget {
  const _Formulario({required this.tenant, required this.marca});

  final String tenant;
  final RegistroInfo marca;

  @override
  ConsumerState<_Formulario> createState() => _FormularioState();
}

class _FormularioState extends ConsumerState<_Formulario> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _telefono = TextEditingController();
  final _correo = TextEditingController();
  final _invitados = TextEditingController();
  final _lugar = TextEditingController();
  final _comentarios = TextEditingController();
  String? _tipo;
  DateTime? _fecha;
  bool _fechaOcupada = false;
  bool _enviando = false;

  @override
  void dispose() {
    for (final c in [
      _nombre,
      _telefono,
      _correo,
      _invitados,
      _lugar,
      _comentarios,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha ?? hoy,
      firstDate: hoy,
      lastDate: DateTime(hoy.year + 5),
    );
    if (elegida == null) return;
    setState(() {
      _fecha = elegida;
      _fechaOcupada = false;
    });
    try {
      final ocupada = await ref.read(fechaOcupadaProvider)(
        widget.tenant,
        dom.fechaParaServidor(elegida),
      );
      if (mounted && _fecha == elegida) setState(() => _fechaOcupada = ocupada);
    } on Object {
      // Solo es un aviso; si falla, el registro sigue siendo posible.
    }
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    final mensajes = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _enviando = true);
    try {
      final correo = _correo.text.trim();
      final lugar = _lugar.text.trim();
      final comentarios = _comentarios.text.trim();
      final link = await ref.read(registrarProspectoProvider)(
        widget.tenant,
        RegistroProspecto(
          name: _nombre.text.trim(),
          phone: _telefono.text.trim(),
          email: correo.isEmpty ? null : correo,
          type: _tipo!,
          date: dom.fechaParaServidor(_fecha!),
          guests: int.tryParse(_invitados.text.trim()),
          place: lugar.isEmpty ? null : lugar,
          comments: comentarios.isEmpty ? null : comentarios,
        ),
      );
      router.go('/mi-evento/${link.token}');
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
      if (mounted) setState(() => _enviando = false);
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos enviar tu registro.')),
      );
      if (mounted) setState(() => _enviando = false);
    }
  }

  String? _obligatorio(String? v) =>
      v == null || v.trim().isEmpty ? 'Campo obligatorio' : null;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.marca.tenantName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Cotiza tu evento', style: tema.textTheme.headlineSmall),
                const SizedBox(height: 4),
                const Text('Cuéntanos de tu evento y arma tu cotización.'),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nombre,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Tu nombre'),
                  validator: _obligatorio,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _telefono,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'WhatsApp'),
                  validator: (v) => dom.normalizarTelefono(v) == null
                      ? 'Escribe tu WhatsApp con 10 dígitos'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _correo,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Correo (opcional)',
                  ),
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
                        labelText: 'Fecha tentativa',
                        errorText: campo.errorText,
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        _fecha == null
                            ? ''
                            : dom.formatoFechaEvento(
                                dom.fechaParaServidor(_fecha!),
                              ),
                      ),
                    ),
                  ),
                ),
                if (_fechaOcupada)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'Esa fecha ya tiene un evento. Puedes enviar tu '
                      'registro de todos modos o elegir otra fecha.',
                      style: TextStyle(color: tema.colorScheme.tertiary),
                    ),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _invitados,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Invitados aproximados (opcional)',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _lugar,
                  decoration: const InputDecoration(
                    labelText: 'Lugar, si ya lo tienes (opcional)',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _comentarios,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Comentarios (opcional)',
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _enviando ? null : _enviar,
                  child: const Text('Enviar y cotizar mi evento'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
