import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../../../shared/permisos.dart';
import '../../../shared/servidor.dart';
import '../../auth/presentation/login_diseno.dart' show mensajeDeErrorLogin;
import '../data/panel_providers.dart';
import 'dialogo_permisos.dart' show nombresSeccion;
import 'etiquetas_evento.dart';
import 'usuarios_screen.dart' show etiquetaRol;

/// Mi cuenta: quién soy, qué puedo ver y hacer, cambiar mi contraseña y
/// cerrar sesión. Se abre desde el avatar de Inicio.
class CuentaScreen extends ConsumerWidget {
  const CuentaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yo = ref.watch(yoProvider);
    final marca = ref.watch(marcaPanelProvider).asData?.value;
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(onPressed: () => context.go('/panel')),
        title: const Text('Mi cuenta'),
        actions: const [AccionesPanel()],
      ),
      body: yo.when(
        loading: () => const ListaEsqueleto(cantidad: 3, alto: 110),
        error: (_, _) => EstadoError(
          mensaje: 'No pudimos cargar tu cuenta.',
          alReintentar: () => ref.invalidate(yoProvider),
        ),
        data: (u) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                _Encabezado(usuario: u, planeador: marca?.name),
                const SizedBox(height: 24),
                Text(
                  'Lo que puedes hacer',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                _Permisos(usuario: u),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => DialogoCambiarContrasena(correo: u.email),
                  ),
                  icon: const Icon(Icons.lock_reset_outlined),
                  label: const Text('Cambiar contraseña'),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => client.auth.signOutDevice(),
                  icon: const Icon(Icons.logout),
                  label: const Text('Cerrar sesión'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Encabezado extends StatelessWidget {
  const _Encabezado({required this.usuario, required this.planeador});

  final AppUser usuario;
  final String? planeador;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final iniciales = usuario.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: tema.colorScheme.primary,
              foregroundColor: tema.colorScheme.onPrimary,
              child: Text(iniciales, style: tema.textTheme.titleMedium),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(usuario.name, style: tema.textTheme.titleLarge),
                  SelectableText(usuario.email),
                  const SizedBox(height: 4),
                  Text(
                    [etiquetaRol(usuario.role), ?planeador].join(' · '),
                    style: tema.textTheme.bodySmall?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lo que puede ver y hacer: todo si es admin; si no, sus permisos.
class _Permisos extends StatelessWidget {
  const _Permisos({required this.usuario});

  final AppUser usuario;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    if (usuario.esAdmin) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.verified_user_outlined),
          title: Text('Administrador'),
          subtitle: Text(
            'Puedes ver y hacer todo, incluida la configuración y el equipo.',
          ),
        ),
      );
    }
    final p = usuario.permisos;
    final tipos = p.tiposEvento;
    Widget fila(String texto, bool si) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            si ? Icons.check_circle : Icons.remove_circle_outline,
            size: 20,
            color: si ? tema.colorScheme.primary : tema.colorScheme.outline,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(texto)),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Secciones', style: tema.textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(
              p.secciones.isEmpty
                  ? 'Solo Inicio'
                  : p.secciones.map((s) => nombresSeccion[s] ?? s).join(', '),
            ),
            const SizedBox(height: 12),
            Text('Eventos', style: tema.textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(
              '${p.todosLosEventos ? 'Todos los eventos' : 'Solo los que tienes asignados'}'
              '${tipos == null
                  ? ''
                  : tipos.isEmpty
                  ? ', de ningún tipo'
                  : ': ${tipos.map(etiquetaTipoEvento).join(', ')}'}',
            ),
            const SizedBox(height: 12),
            fila('Ver precios, pagos y costos', p.verDinero),
            fila('Crear y editar eventos', p.editarEventos),
            fila('Enviar cotizaciones', p.enviarCotizaciones),
            fila('Registrar pagos', p.registrarPagos),
            fila('Agendar citas', p.agendarCitas),
            const SizedBox(height: 8),
            Text(
              'Si necesitas algo más, pídeselo a quien administra tu cuenta.',
              style: tema.textTheme.bodySmall?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cambia la contraseña con un código que llega al correo de la cuenta (el
/// mismo camino que "¿Olvidaste tu contraseña?").
class DialogoCambiarContrasena extends StatefulWidget {
  const DialogoCambiarContrasena({super.key, required this.correo});

  final String correo;

  @override
  State<DialogoCambiarContrasena> createState() =>
      _DialogoCambiarContrasenaState();
}

class _DialogoCambiarContrasenaState extends State<DialogoCambiarContrasena> {
  late final EmailAuthController _correo;
  String? _error;
  bool _listo = false;

  @override
  void initState() {
    super.initState();
    _correo =
        EmailAuthController(
            client: client,
            startScreen: EmailFlowScreen.requestPasswordReset,
            onAuthenticated: () => setState(() => _listo = true),
            onError: (e) => setState(() => _error = mensajeDeErrorLogin(e)),
          )
          ..emailController.text = widget.correo
          ..addListener(_alCambiar);
  }

  void _alCambiar() {
    if (mounted) setState(() => _error = null);
  }

  @override
  void dispose() {
    _correo
      ..removeListener(_alCambiar)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final paso = _correo.currentScreen;
    final cargando = _correo.isLoading;
    final (mensaje, campo, boton, accion) = switch (paso) {
      _ when _listo => (
        'Listo, tu contraseña cambió.',
        null,
        'Cerrar',
        () => Navigator.pop(context),
      ),
      EmailFlowScreen.verifyPasswordReset => (
        'Escribe el código que te mandamos a ${widget.correo}.',
        TextField(
          controller: _correo.verificationCodeController,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Código'),
        ),
        'Verificar',
        _correo.verifyPasswordResetCode,
      ),
      EmailFlowScreen.completePasswordReset => (
        'Elige tu contraseña nueva.',
        TextField(
          controller: _correo.passwordController,
          autofocus: true,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Contraseña nueva'),
        ),
        'Cambiar contraseña',
        _correo.finishPasswordReset,
      ),
      _ => (
        'Te mandaremos un código a ${widget.correo} para confirmar que '
            'eres tú.',
        null,
        'Enviar código',
        _correo.startPasswordReset,
      ),
    };
    return DialogoAether(
      titulo: const Text('Cambiar contraseña'),
      ancho: 420,
      contenido: [
        Text(mensaje),
        ?campo,
        if (_error != null)
          Text(
            _error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
      acciones: [
        if (!_listo)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        FilledButton(
          onPressed: cargando ? null : () => accion(),
          child: Text(cargando ? 'Un momento…' : boton),
        ),
      ],
    );
  }
}
