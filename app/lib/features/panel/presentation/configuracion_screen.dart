import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../portal/presentation/portal_screen.dart' show colorDeMarca;
import '../data/panel_providers.dart';
import 'dialogo_link_portal.dart' show baseDelPortal;

/// P20 · Configuración → Mi marca (solo admin).
class ConfiguracionScreen extends ConsumerWidget {
  const ConfiguracionScreen({super.key, this.base});

  /// Solo para pruebas: reemplaza la dirección donde vive la app.
  final String? base;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marca = ref.watch(marcaProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: marca.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: EstadoError(
                mensaje: 'No pudimos cargar tu marca.',
                alReintentar: () => ref.invalidate(marcaProvider),
              ),
            ),
            data: (m) => _FormularioMarca(marca: m, base: base),
          ),
        ),
      ),
    );
  }
}

class _FormularioMarca extends ConsumerStatefulWidget {
  const _FormularioMarca({required this.marca, this.base});

  final MarcaTenant marca;
  final String? base;

  @override
  ConsumerState<_FormularioMarca> createState() => _FormularioMarcaState();
}

class _FormularioMarcaState extends ConsumerState<_FormularioMarca> {
  final _formKey = GlobalKey<FormState>();
  late final _nombre = TextEditingController(text: widget.marca.name);
  late final _primario = TextEditingController(
    text: widget.marca.primaryColor ?? '',
  );
  late final _secundario = TextEditingController(
    text: widget.marca.secondaryColor ?? '',
  );
  bool _guardando = false;

  @override
  void dispose() {
    _nombre.dispose();
    _primario.dispose();
    _secundario.dispose();
    super.dispose();
  }

  String? _validarColor(String? v) {
    final texto = v?.trim() ?? '';
    if (texto.isEmpty || dom.colorHexAEntero(texto) != null) return null;
    return 'Usa el formato #C2185B';
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    final mensajes = ScaffoldMessenger.of(context);
    setState(() => _guardando = true);
    try {
      await ref.read(guardarMarcaProvider)(
        MarcaTenant(
          name: _nombre.text.trim(),
          subdomain: widget.marca.subdomain,
          logoUrl: widget.marca.logoUrl,
          primaryColor: _primario.text.trim(),
          secondaryColor: _secundario.text.trim(),
        ),
      );
      mensajes.showSnackBar(const SnackBar(content: Text('Marca guardada')));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar tu marca.')),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final linkRegistro =
        '${widget.base ?? baseDelPortal()}/registro/${widget.marca.subdomain}';
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.tune),
                  title: const Text('Ajustes'),
                  subtitle: const Text('IVA, pagos, checklist y sitio público'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/panel/ajustes'),
                ),
                ListTile(
                  leading: const Icon(Icons.rule),
                  title: const Text('Reglas de precio'),
                  subtitle: const Text('Recargos, descuentos y mínimos'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/panel/reglas'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Mi marca', style: tema.textTheme.titleLarge),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nombre,
            decoration: const InputDecoration(labelText: 'Nombre comercial'),
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Campo obligatorio' : null,
          ),
          const SizedBox(height: 16),
          _CampoColor(
            controller: _primario,
            etiqueta: 'Color principal',
            validator: _validarColor,
            avisarContraste: true,
          ),
          const SizedBox(height: 16),
          _CampoColor(
            controller: _secundario,
            etiqueta: 'Color secundario',
            validator: _validarColor,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _guardando ? null : _guardar,
            child: const Text('Guardar'),
          ),
          const SizedBox(height: 32),
          Text('Link de registro', style: tema.textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text(
            'Compártelo por WhatsApp o redes para recibir prospectos.',
          ),
          Card(
            child: ListTile(
              title: SelectableText(linkRegistro),
              trailing: IconButton(
                tooltip: 'Copiar link',
                icon: const Icon(Icons.copy),
                onPressed: () async {
                  final mensajes = ScaffoldMessenger.of(context);
                  await Clipboard.setData(ClipboardData(text: linkRegistro));
                  mensajes.showSnackBar(
                    const SnackBar(content: Text('Link copiado')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CampoColor extends StatefulWidget {
  const _CampoColor({
    required this.controller,
    required this.etiqueta,
    required this.validator,
    this.avisarContraste = false,
  });

  final TextEditingController controller;
  final String etiqueta;
  final String? Function(String?) validator;
  final bool avisarContraste;

  @override
  State<_CampoColor> createState() => _CampoColorState();
}

class _CampoColorState extends State<_CampoColor> {
  @override
  Widget build(BuildContext context) {
    final texto = widget.controller.text.trim();
    final color = colorDeMarca(texto);
    final ilegible =
        widget.avisarContraste && !dom.legibleConTextoBlanco(texto);
    return TextFormField(
      controller: widget.controller,
      onChanged: (_) => setState(() {}),
      validator: widget.validator,
      decoration: InputDecoration(
        labelText: widget.etiqueta,
        hintText: '#C2185B',
        prefixIcon: Icon(
          Icons.circle,
          color: color ?? Theme.of(context).colorScheme.outline,
        ),
        helperText: ilegible
            ? 'Este color es muy claro: el texto blanco de los botones '
                  'no se leería bien. Prueba un tono más oscuro.'
            : null,
        helperMaxLines: 2,
      ),
    );
  }
}
