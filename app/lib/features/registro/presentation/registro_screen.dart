import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import '../../panel/presentation/etiquetas_evento.dart';
import '../../portal/data/portal_providers.dart' show abrirUrlProvider;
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
          const Scaffold(body: ListaEsqueleto(cantidad: 4, alto: 110)),
      error: (e, _) => Scaffold(
        body: Center(
          child: e is AetherException
              ? Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(e.message, textAlign: TextAlign.center),
                )
              : EstadoError(
                  mensaje: 'No pudimos abrir el registro.',
                  alReintentar: () =>
                      ref.invalidate(registroInfoProvider(tenant)),
                ),
        ),
      ),
      data: (marca) => Theme(
        data: temaAether(
          brillo: Theme.of(context).brightness,
          familiaFuente: fuenteDelTema(context),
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

  /// Lo opcional va plegado para que el formulario se vea corto.
  bool _masDetalles = false;

  /// Después del primer intento, los errores se corrigen al escribir.
  bool _intentado = false;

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
    setState(() => _intentado = true);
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
        const SnackBar(
          content: Text(
            'No pudimos enviar tu registro. Revisa tu conexión e intenta de '
            'nuevo; tus datos siguen aquí.',
          ),
        ),
      );
      if (mounted) setState(() => _enviando = false);
    }
  }

  String? _obligatorio(String? v) =>
      v == null || v.trim().isEmpty ? 'Campo obligatorio' : null;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fechaTexto = _fecha == null
        ? null
        : dom.formatoFechaEvento(dom.fechaParaServidor(_fecha!));
    return Scaffold(
      appBar: AppBar(title: Text(widget.marca.tenantName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Form(
            key: _formKey,
            autovalidateMode: _intentado
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: AutofillGroup(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text('Cotiza tu evento', style: tema.textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text(
                    'Toma un minuto. Al enviar, armas tu cotización y ves el '
                    'precio al momento.',
                    style: tema.textTheme.bodyMedium?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const TituloSeccion('Tus datos'),
                  TextFormField(
                    controller: _nombre,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    decoration: const InputDecoration(labelText: 'Tu nombre'),
                    validator: _obligatorio,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _telefono,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    decoration: const InputDecoration(
                      labelText: 'WhatsApp',
                      hintText: '55 1234 5678',
                      helperText: 'Por aquí te mandamos tu cotización.',
                    ),
                    validator: (v) => dom.normalizarTelefono(v) == null
                        ? 'Escribe tu WhatsApp con 10 dígitos'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _correo,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.email],
                    decoration: const InputDecoration(
                      labelText: 'Correo (opcional)',
                    ),
                  ),
                  const TituloSeccion('Tu evento'),
                  DropdownButtonFormField<String>(
                    initialValue: _tipo,
                    decoration: const InputDecoration(
                      labelText: 'Tipo de evento',
                    ),
                    items: [
                      for (final t
                          in widget.marca.eventTypes ??
                              [
                                for (final k in tiposDeEvento)
                                  TipoEventoPublico(
                                    key: k,
                                    name: etiquetaTipoEvento(k),
                                  ),
                              ])
                        DropdownMenuItem(value: t.key, child: Text(t.name)),
                    ],
                    onChanged: (v) => setState(() => _tipo = v),
                    validator: (v) => v == null ? 'Elige un tipo' : null,
                  ),
                  const SizedBox(height: 16),
                  FormField<DateTime>(
                    validator: (_) => _fecha == null ? 'Elige la fecha' : null,
                    builder: (campo) => Semantics(
                      button: true,
                      label: fechaTexto == null
                          ? 'Fecha tentativa, sin elegir'
                          : 'Fecha tentativa, $fechaTexto',
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () async {
                          await _elegirFecha();
                          campo.didChange(_fecha);
                        },
                        child: InputDecorator(
                          isEmpty: _fecha == null,
                          decoration: InputDecoration(
                            labelText: 'Fecha tentativa',
                            errorText: campo.errorText,
                            suffixIcon: const Icon(Icons.calendar_today),
                          ),
                          child: Text(fechaTexto ?? ''),
                        ),
                      ),
                    ),
                  ),
                  if (_fechaOcupada)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 18,
                            color: tema.colorScheme.secondary,
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Esa fecha ya tiene un evento. Puedes enviar tu '
                              'registro de todos modos o elegir otra fecha.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                  if (!_masDetalles)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => setState(() => _masDetalles = true),
                        icon: const Icon(Icons.add),
                        label: const Text(
                          'Agregar invitados, lugar o comentarios',
                        ),
                      ),
                    )
                  else ...[
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _invitados,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Invitados aproximados (opcional)',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _lugar,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Lugar, si ya lo tienes (opcional)',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _comentarios,
                      minLines: 2,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Comentarios (opcional)',
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  _AvisoPrivacidad(marca: widget.marca),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _enviando ? null : _enviar,
                    child: _enviando
                        ? const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              SizedBox(width: 12),
                              Text('Enviando…'),
                            ],
                          )
                        : const Text('Enviar y cotizar mi evento'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Aviso antes de enviar (LFPDPPP). Sin link configurado se dice solo lo que
/// es cierto: con quién se comparten los datos.
class _AvisoPrivacidad extends ConsumerWidget {
  const _AvisoPrivacidad({required this.marca});

  final RegistroInfo marca;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final estilo = tema.textTheme.bodySmall?.copyWith(
      color: tema.colorScheme.onSurfaceVariant,
    );
    final link = marca.privacyNoticeUrl;
    if (link == null || link.isEmpty) {
      return Text(
        'Al enviar, compartes tus datos con ${marca.tenantName} para cotizar '
        'tu evento.',
        style: estilo,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Al enviar aceptas el aviso de privacidad de ${marca.tenantName}.',
          style: estilo,
        ),
        TextButton(
          onPressed: () => ref.read(abrirUrlProvider)(Uri.parse(link)),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          child: const Text('Leer el aviso de privacidad'),
        ),
      ],
    );
  }
}
