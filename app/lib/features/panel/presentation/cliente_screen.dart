import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'acciones_panel.dart';
import '../../../shared/permisos.dart';
import '../data/panel_providers.dart';
import 'agenda_screen.dart';
import 'clientes_screen.dart';
import 'etiquetas_evento.dart';

/// Perfil del cliente: contacto, sus eventos y sus citas. El admin puede
/// editar nombre, teléfono y correo.
class ClienteScreen extends ConsumerWidget {
  const ClienteScreen({super.key, required this.clienteId});

  final UuidValue clienteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(clienteProvider(clienteId));
    final admin = ref.watch(yoProvider).value.puedeEditarEventos;
    final yo = ref.watch(yoProvider).value;
    final agendar = yo.puedeAgendarCitas && yo.tieneSeccion('agenda');

    return Scaffold(
      appBar: BarraPanel(
        title: const Text('Cliente'),
        actions: [
          if (admin && perfil.hasValue)
            IconButton(
              tooltip: 'Editar cliente',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _editar(context, ref, perfil.value!),
            ),
          const AccionesPanel(),
        ],
      ),
      body: perfil.when(
        loading: () => ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            TarjetaEsqueleto(alto: 140),
            SizedBox(height: 16),
            TarjetaEsqueleto(alto: 72),
            SizedBox(height: 8),
            TarjetaEsqueleto(alto: 72),
          ],
        ),
        error: (e, _) => EstadoError(
          mensaje: e is AetherException
              ? e.message
              : 'No pudimos cargar este cliente.',
          alReintentar: () => ref.invalidate(clienteProvider(clienteId)),
        ),
        data: (c) => RefreshIndicator(
          onRefresh: () => ref.refresh(clienteProvider(clienteId).future),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  _Encabezado(cliente: c),
                  const SizedBox(height: 24),
                  _Titulo('Eventos (${c.events.length})'),
                  if (c.events.isEmpty)
                    const EstadoVacio(
                      icono: Icons.event_outlined,
                      titulo: 'Sin eventos.',
                      mensaje: 'Este cliente todavía no tiene eventos.',
                    )
                  else
                    for (final e in c.events) _TarjetaEvento(evento: e),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _Titulo('Citas (${c.appointments.length})'),
                      ),
                      if (agendar)
                        TextButton.icon(
                          // Con un solo evento vigente, ya va elegido.
                          onPressed: () {
                            final vigentes = [
                              for (final e in c.events)
                                if (e.status != EstadoEvento.perdido) e,
                            ];
                            agendarCitaPara(
                              context,
                              ref,
                              eventos: c.events,
                              eventoId: vigentes.length == 1
                                  ? vigentes.single.id
                                  : null,
                            );
                          },
                          icon: const Icon(Icons.event_available_outlined),
                          label: const Text('Agendar cita'),
                        ),
                    ],
                  ),
                  if (c.appointments.isEmpty)
                    EstadoVacio(
                      icono: Icons.calendar_month_outlined,
                      titulo: 'Sin citas.',
                      mensaje: agendar
                          ? 'Agenda una visita, degustación o junta con '
                                '"Agendar cita".'
                          : 'Aún no tiene citas.',
                    )
                  else
                    for (final a in c.appointments)
                      _TarjetaCita(cita: a, eventos: c.events),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    ClienteDetalle c,
  ) async {
    final guardado = await showDialog<bool>(
      context: context,
      builder: (_) => DialogoEditarCliente(cliente: c),
    );
    if ((guardado ?? false) && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Cliente actualizado.')));
    }
  }
}

class _Encabezado extends StatelessWidget {
  const _Encabezado({required this.cliente});

  final ClienteDetalle cliente;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final telefono = cliente.phone;
    final correo = cliente.email;
    final origen = [
      if (cliente.origin != null) etiquetaOrigenCliente(cliente.origin!),
      if (cliente.utmSource != null) 'campaña ${cliente.utmSource}',
    ].join(' · ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: tema.colorScheme.primary.withValues(
                    alpha: 0.16,
                  ),
                  foregroundColor: tema.colorScheme.primary,
                  child: Text(
                    inicialesCliente(cliente.name),
                    style: tema.textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(cliente.name, style: tema.textTheme.titleLarge),
                      Text(
                        [
                          if (origen.isNotEmpty) origen,
                          'Cliente desde '
                              '${dom.formatoFechaEvento(cliente.createdAt.toLocal())}',
                        ].join(' · '),
                        style: tema.textTheme.bodySmall?.copyWith(
                          color: tema.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _Dato(
              icono: Icons.phone_outlined,
              texto: telefono ?? 'Sin teléfono',
            ),
            _Dato(icono: Icons.mail_outline, texto: correo ?? 'Sin correo'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (telefono != null) ...[
                  FilledButton.tonalIcon(
                    onPressed: () => launchUrl(
                      dom.enlaceWhatsapp(
                        telefono: telefono,
                        mensaje: 'Hola ${cliente.name.split(' ').first}',
                      ),
                      mode: LaunchMode.externalApplication,
                    ),
                    icon: const Icon(Icons.chat_outlined),
                    label: const Text('WhatsApp'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        launchUrl(Uri(scheme: 'tel', path: telefono)),
                    icon: const Icon(Icons.call_outlined),
                    label: const Text('Llamar'),
                  ),
                ],
                if (correo != null)
                  OutlinedButton.icon(
                    onPressed: () =>
                        launchUrl(Uri(scheme: 'mailto', path: correo)),
                    icon: const Icon(Icons.mail_outline),
                    label: const Text('Correo'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({required this.icono, required this.texto});

  final IconData icono;
  final String texto;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icono, size: 18, color: tema.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(child: SelectableText(texto)),
        ],
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(texto, style: Theme.of(context).textTheme.titleMedium),
  );
}

class _TarjetaEvento extends StatelessWidget {
  const _TarjetaEvento({required this.evento});

  final EventSummary evento;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final color = colorEstadoEvento(evento.status, colores);
    return Card(
      child: ListTile(
        onTap: () => context.go('/panel/eventos/${evento.id}'),
        leading: Icon(Icons.event_outlined, color: color),
        title: Text(
          '${etiquetaTipoEvento(evento.type)} · '
          '${dom.formatoFechaEvento(evento.date)}',
        ),
        subtitle: Text(
          [
            etiquetaEstadoEvento(evento.status),
            if (evento.place != null) evento.place!,
            if (evento.guests != null) '${evento.guests} invitados',
          ].join(' · '),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _TarjetaCita extends StatelessWidget {
  const _TarjetaCita({required this.cita, required this.eventos});

  final Appointment cita;
  final List<EventSummary> eventos;

  @override
  Widget build(BuildContext context) {
    final inicio = cita.startsAt.toLocal();
    final evento = eventos.where((e) => e.id == cita.eventId).firstOrNull;
    return Card(
      child: ListTile(
        leading: Icon(
          iconoTipoCita(cita.type),
          color: colorTipoCita(cita.type),
        ),
        title: Text('${etiquetaTipoCita(cita.type)} · ${cita.title}'),
        subtitle: Text(
          [
            '${dom.formatoFechaEvento(DateTime.utc(inicio.year, inicio.month, inicio.day))}, '
                '${dom.formatoHora(inicio.hour, inicio.minute)}',
            etiquetaEstadoCita(cita.status),
            if (evento != null) etiquetaTipoEvento(evento.type),
          ].join(' · '),
        ),
      ),
    );
  }
}

/// Edita nombre, teléfono y correo. Devuelve true si se guardó.
class DialogoEditarCliente extends ConsumerStatefulWidget {
  const DialogoEditarCliente({super.key, required this.cliente});

  final ClienteDetalle cliente;

  @override
  ConsumerState<DialogoEditarCliente> createState() =>
      _DialogoEditarClienteState();
}

class _DialogoEditarClienteState extends ConsumerState<DialogoEditarCliente> {
  final _form = GlobalKey<FormState>();
  late final _nombre = TextEditingController(text: widget.cliente.name);
  late final _telefono = TextEditingController(text: widget.cliente.phone);
  late final _correo = TextEditingController(text: widget.cliente.email);
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _nombre.dispose();
    _telefono.dispose();
    _correo.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _guardando = true;
      _error = null;
    });
    String? opcional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    try {
      await ref.read(guardarClienteProvider)(
        widget.cliente.id,
        _nombre.text.trim(),
        opcional(_telefono),
        opcional(_correo),
      );
      if (mounted) Navigator.pop(context, true);
    } on AetherException catch (e) {
      setState(() => _error = e.message);
    } on Object {
      setState(() => _error = 'No pudimos guardar. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // El Form envuelve al diálogo para validar los campos de su contenido.
    return Form(
      key: _form,
      child: DialogoAether(
        titulo: const Text('Editar cliente'),
        ancho: 420,
        contenido: [
          TextFormField(
            controller: _nombre,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nombre'),
            validator: (v) => (v?.trim().isEmpty ?? true)
                ? 'Escribe el nombre del cliente.'
                : null,
          ),
          TextFormField(
            controller: _telefono,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Teléfono',
              hintText: '55 1234 5678',
            ),
            validator: (v) =>
                (v?.trim().isNotEmpty ?? false) &&
                    dom.normalizarTelefono(v) == null
                ? 'El teléfono no es válido.'
                : null,
          ),
          TextFormField(
            controller: _correo,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo'),
            validator: (v) =>
                (v?.trim().isNotEmpty ?? false) &&
                    !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v!.trim())
                ? 'El correo no es válido.'
                : null,
          ),
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
        acciones: [
          TextButton(
            onPressed: _guardando ? null : () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: _guardando ? null : _guardar,
            child: Text(_guardando ? 'Guardando…' : 'Guardar'),
          ),
        ],
      ),
    );
  }
}
