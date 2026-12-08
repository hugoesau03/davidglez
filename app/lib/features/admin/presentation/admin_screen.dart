import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/servidor.dart';
import '../../../shared/sitio.dart';
import '../../auth/presentation/login_screen.dart';
import '../../panel/data/panel_providers.dart' show yoProvider;
import '../../panel/presentation/usuarios_screen.dart' show etiquetaRol;
import '../data/admin_providers.dart';

/// Panel del super admin de Aether: planeadores (tenants) y sus usuarios.
/// El servidor valida el rol en cada llamada; aquí solo se acomoda la vista.
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key, this.estaAutenticado, this.alCambiarSesion});

  /// Solo para pruebas; por omisión, la sesión del cliente del servidor.
  final bool Function()? estaAutenticado;
  final Listenable? alCambiarSesion;

  @override
  Widget build(BuildContext context) {
    final autenticado = estaAutenticado ?? () => client.auth.isAuthenticated;
    // Con una sesión de prueba no se toca el cliente del servidor.
    final cambios =
        alCambiarSesion ??
        (estaAutenticado != null
            ? const _SinCambios()
            : client.auth.authInfoListenable);
    // Sin sesión, el login de administración aparece aquí mismo: la
    // dirección sigue siendo /admin.
    return ListenableBuilder(
      listenable: cambios,
      builder: (context, _) => autenticado()
          ? const _PanelAether()
          : const LoginScreen(administracion: true),
    );
  }
}

class _SinCambios implements Listenable {
  const _SinCambios();

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}

class _PanelAether extends ConsumerStatefulWidget {
  const _PanelAether();

  @override
  ConsumerState<_PanelAether> createState() => _PanelAetherState();
}

class _PanelAetherState extends ConsumerState<_PanelAether> {
  UuidValue? _elegido;
  String _busqueda = '';

  Future<void> _intentar(Future<void> Function() accion, String ok) async {
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await accion();
      mensajes.showSnackBar(SnackBar(content: Text(ok)));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar. Intenta de nuevo.')),
      );
    }
  }

  Future<void> _nuevoPlaneador() async {
    final datos = await showDialog<_DatosPlaneador>(
      context: context,
      builder: (_) => const _DialogoPlaneador(),
    );
    if (datos == null || !mounted) return;
    await _intentar(
      () => ref
          .read(gestionAetherProvider)
          .crearPlaneador(
            datos.nombre,
            datos.subdominio,
            datos.correoAdmin,
            datos.nombreAdmin,
          ),
      'Planeador creado. ${datos.nombreAdmin} ya puede entrar con su correo.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final yo = ref.watch(yoProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            IsotipoAether(tamano: 28),
            SizedBox(width: 12),
            Flexible(
              child: Text(
                'Aether · Administración',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => client.auth.signOutDevice(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: yo.asData?.value.role == Role.superAdmin
          ? FloatingActionButton.extended(
              onPressed: _nuevoPlaneador,
              icon: const Icon(Icons.add_business_outlined),
              label: const Text('Nuevo planeador'),
            )
          : null,
      body: yo.when(
        loading: () => const ListaEsqueleto(alto: 96),
        error: (_, _) => EstadoError(
          mensaje: 'No pudimos revisar tu cuenta.',
          alReintentar: () => ref.invalidate(yoProvider),
        ),
        data: (u) => u.role != Role.superAdmin
            ? ListView(
                padding: const EdgeInsets.all(24),
                children: const [
                  EstadoVacio(
                    icono: Icons.lock_outline,
                    titulo: 'Solo para el equipo de Aether',
                    mensaje: 'Tu cuenta no tiene acceso a la administración.',
                  ),
                ],
              )
            : _contenido(),
      ),
    );
  }

  Widget _contenido() {
    final planeadores = ref.watch(planeadoresProvider);
    return planeadores.when(
      loading: () => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < 4; i++)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: TarjetaEsqueleto(alto: 88),
            ),
        ],
      ),
      error: (_, _) => EstadoError(
        mensaje: 'No pudimos cargar los planeadores.',
        alReintentar: () => ref.invalidate(planeadoresProvider),
      ),
      data: (todos) {
        final texto = _busqueda.toLowerCase();
        final lista = [
          for (final p in todos)
            if (texto.isEmpty ||
                p.tenant.name.toLowerCase().contains(texto) ||
                p.tenant.subdomain.contains(texto) ||
                (p.correoAdmin?.contains(texto) ?? false))
              p,
        ];
        final elegido = todos.where((p) => p.tenant.id == _elegido).firstOrNull;

        final listado = _Listado(
          todos: todos,
          lista: lista,
          elegido: _elegido,
          alBuscar: (t) => setState(() => _busqueda = t.trim()),
          alElegir: (p) => setState(() => _elegido = p.tenant.id),
        );
        return LayoutBuilder(
          builder: (context, medidas) {
            if (medidas.maxWidth >= 1000) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 440, child: listado),
                  const VerticalDivider(width: 1),
                  Expanded(
                    child: elegido == null
                        // En una lista para que el aviso tome su altura.
                        ? ListView(
                            padding: const EdgeInsets.all(24),
                            children: const [
                              EstadoVacio(
                                icono: Icons.storefront_outlined,
                                titulo: 'Elige un planeador',
                                mensaje:
                                    'Verás su equipo y podrás invitar o '
                                    'quitar el acceso a sus usuarios.',
                              ),
                            ],
                          )
                        : _Detalle(planeador: elegido, alIntentar: _intentar),
                  ),
                ],
              );
            }
            // En celular y tableta el detalle reemplaza a la lista.
            if (elegido == null) return listado;
            return _Detalle(
              planeador: elegido,
              alIntentar: _intentar,
              alVolver: () => setState(() => _elegido = null),
            );
          },
        );
      },
    );
  }
}

class _Listado extends StatelessWidget {
  const _Listado({
    required this.todos,
    required this.lista,
    required this.elegido,
    required this.alBuscar,
    required this.alElegir,
  });

  final List<PlaneadorResumen> todos;
  final List<PlaneadorResumen> lista;
  final UuidValue? elegido;
  final ValueChanged<String> alBuscar;
  final ValueChanged<PlaneadorResumen> alElegir;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final usuarios = todos.fold<int>(0, (s, p) => s + p.usuarios);
    final eventos = todos.fold<int>(0, (s, p) => s + p.eventos);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        Row(
          children: [
            _Cifra(valor: todos.length, etiqueta: 'Planeadores'),
            const SizedBox(width: 8),
            _Cifra(valor: usuarios, etiqueta: 'Usuarios'),
            const SizedBox(width: 8),
            _Cifra(valor: eventos, etiqueta: 'Eventos'),
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          onChanged: alBuscar,
          decoration: const InputDecoration(
            hintText: 'Nombre, subdominio o correo',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 16),
        if (todos.isEmpty)
          const EstadoVacio(
            icono: Icons.storefront_outlined,
            titulo: 'Aún no hay planeadores',
            mensaje: 'Da de alta el primero con "Nuevo planeador".',
          )
        else if (lista.isEmpty)
          const EstadoVacio(
            icono: Icons.search_off,
            titulo: 'Ningún planeador coincide',
          )
        else
          for (final p in lista)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: p.tenant.id == elegido
                    ? tema.colorScheme.primaryContainer
                    : null,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  onTap: () => alElegir(p),
                  leading: CircleAvatar(
                    backgroundColor: tema.colorScheme.primary,
                    foregroundColor: tema.colorScheme.onPrimary,
                    child: Text(
                      p.tenant.name.isEmpty
                          ? '?'
                          : p.tenant.name.characters.first.toUpperCase(),
                    ),
                  ),
                  title: Text(p.tenant.name),
                  subtitle: Text(
                    '${p.tenant.subdomain}.$dominioBase\n'
                    '${p.usuarios == 1 ? '1 usuario' : '${p.usuarios} usuarios'}'
                    ' · ${p.eventos == 1 ? '1 evento' : '${p.eventos} eventos'}'
                    ' · plan ${p.tenant.plan}',
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),
      ],
    );
  }
}

class _Cifra extends StatelessWidget {
  const _Cifra({required this.valor, required this.etiqueta});

  final int valor;
  final String etiqueta;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$valor', style: tema.textTheme.headlineSmall),
              Text(
                etiqueta,
                style: tema.textTheme.bodySmall?.copyWith(
                  color: tema.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Detalle extends ConsumerWidget {
  const _Detalle({
    required this.planeador,
    required this.alIntentar,
    this.alVolver,
  });

  final PlaneadorResumen planeador;
  final Future<void> Function(Future<void> Function() accion, String ok)
  alIntentar;
  final VoidCallback? alVolver;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final t = planeador.tenant;
    final usuarios = ref.watch(usuariosDePlaneadorProvider(t.id!));
    final sitio = 'https://${t.subdomain}.$dominioBase';
    final gestion = ref.read(gestionAetherProvider);

    Future<void> invitar() async {
      final datos = await showDialog<(String, String, Role)>(
        context: context,
        builder: (_) => _DialogoInvitar(planeador: t.name),
      );
      if (datos == null) return;
      await alIntentar(
        () => gestion.invitar(t.id!, datos.$1, datos.$2, datos.$3),
        'Invitación creada. Entra con ${datos.$1}.',
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        if (alVolver != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: alVolver,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Planeadores'),
            ),
          ),
        Text(t.name, style: tema.textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'Alta: ${dom.formatoFechaEvento(t.createdAt)} · plan ${t.plan}'
          '${planeador.correoAdmin == null ? '' : ' · ${planeador.correoAdmin}'}',
          style: tema.textTheme.bodyMedium?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => launchUrl(Uri.parse(sitio)),
              icon: const Icon(Icons.open_in_new),
              label: Text('${t.subdomain}.$dominioBase'),
            ),
            FilledButton.icon(
              onPressed: invitar,
              icon: const Icon(Icons.person_add_alt),
              label: const Text('Invitar usuario'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Usuarios', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        usuarios.when(
          loading: () => const TarjetaEsqueleto(alto: 72),
          error: (_, _) => EstadoError(
            mensaje: 'No pudimos cargar sus usuarios.',
            alReintentar: () =>
                ref.invalidate(usuariosDePlaneadorProvider(t.id!)),
          ),
          data: (lista) => lista.isEmpty
              ? const EstadoVacio(
                  icono: Icons.group_outlined,
                  titulo: 'Sin usuarios',
                )
              : Column(
                  children: [
                    for (final u in lista)
                      _TarjetaUsuario(
                        usuario: u,
                        alCambiarAcceso: (activo) => alIntentar(
                          () => gestion.cambiarAcceso(t.id!, u.id!, activo),
                          activo
                              ? '${u.name} vuelve a tener acceso.'
                              : '${u.name} ya no tiene acceso.',
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _TarjetaUsuario extends StatelessWidget {
  const _TarjetaUsuario({required this.usuario, required this.alCambiarAcceso});

  final AppUser usuario;
  final ValueChanged<bool> alCambiarAcceso;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final u = usuario;
    final (estado, color) = !u.active
        ? ('Sin acceso', tema.colorScheme.error)
        : u.authUserId == null
        ? ('Invitación pendiente', tema.colorScheme.tertiary)
        : ('Activo', tema.colorScheme.primary);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(u.name, style: tema.textTheme.titleSmall),
                  Text(
                    '${u.email} · ${etiquetaRol(u.role)}',
                    style: tema.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.circle, size: 10, color: color),
                      const SizedBox(width: 6),
                      Text(estado, style: tema.textTheme.labelMedium),
                    ],
                  ),
                ],
              ),
            ),
            Semantics(
              label: u.active
                  ? 'Quitar acceso a ${u.name}'
                  : 'Dar acceso a ${u.name}',
              child: Switch(value: u.active, onChanged: alCambiarAcceso),
            ),
          ],
        ),
      ),
    );
  }
}

typedef _DatosPlaneador = ({
  String nombre,
  String subdominio,
  String nombreAdmin,
  String correoAdmin,
});

class _DialogoPlaneador extends StatefulWidget {
  const _DialogoPlaneador();

  @override
  State<_DialogoPlaneador> createState() => _DialogoPlaneadorState();
}

class _DialogoPlaneadorState extends State<_DialogoPlaneador> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _sub = TextEditingController();
  final _nombreAdmin = TextEditingController();
  final _correo = TextEditingController();

  /// Mientras no se edite a mano, el subdominio sigue al nombre.
  bool _subTocado = false;

  @override
  void dispose() {
    for (final c in [_nombre, _sub, _nombreAdmin, _correo]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _form,
      child: DialogoAether(
        titulo: const Text('Nuevo planeador'),
        contenido: [
          TextFormField(
            controller: _nombre,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nombre comercial'),
            onChanged: (v) {
              if (!_subTocado) {
                _sub.text = dom.sugerirSubdominio(v) ?? '';
                setState(() {});
              }
            },
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? 'Escribe el nombre.' : null,
          ),
          TextFormField(
            controller: _sub,
            decoration: InputDecoration(
              labelText: 'Subdominio',
              suffixText: '.$dominioBase',
              helperText: 'Su página y su app vivirán en esta dirección.',
            ),
            onChanged: (_) => _subTocado = true,
            validator: (v) =>
                RegExp(
                  r'^[a-z0-9](?:[a-z0-9-]{1,38}[a-z0-9])$',
                ).hasMatch(v?.trim() ?? '')
                ? null
                : 'De 3 a 40 letras minúsculas, números o guiones.',
          ),
          TextFormField(
            controller: _nombreAdmin,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Nombre de quien administra',
            ),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? 'Escribe su nombre.' : null,
          ),
          TextFormField(
            controller: _correo,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Su correo',
              helperText: 'Entra la primera vez con este correo verificado.',
            ),
            validator: (v) =>
                RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
                ? null
                : 'El correo no es válido.',
          ),
        ],
        acciones: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (!_form.currentState!.validate()) return;
              Navigator.pop<_DatosPlaneador>(context, (
                nombre: _nombre.text.trim(),
                subdominio: _sub.text.trim(),
                nombreAdmin: _nombreAdmin.text.trim(),
                correoAdmin: _correo.text.trim(),
              ));
            },
            child: const Text('Crear'),
          ),
        ],
      ),
    );
  }
}

class _DialogoInvitar extends StatefulWidget {
  const _DialogoInvitar({required this.planeador});

  final String planeador;

  @override
  State<_DialogoInvitar> createState() => _DialogoInvitarState();
}

class _DialogoInvitarState extends State<_DialogoInvitar> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  Role _rol = Role.adminPlaneador;

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _form,
      child: DialogoAether(
        titulo: Text('Invitar a ${widget.planeador}'),
        contenido: [
          TextFormField(
            controller: _nombre,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nombre'),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? 'Escribe su nombre.' : null,
          ),
          TextFormField(
            controller: _correo,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo'),
            validator: (v) =>
                RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
                ? null
                : 'El correo no es válido.',
          ),
          DropdownButtonFormField<Role>(
            initialValue: _rol,
            decoration: const InputDecoration(labelText: 'Rol'),
            items: [
              for (final r in [Role.adminPlaneador, Role.coordinador])
                DropdownMenuItem(value: r, child: Text(etiquetaRol(r))),
            ],
            onChanged: (r) => setState(() => _rol = r!),
          ),
        ],
        acciones: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (!_form.currentState!.validate()) return;
              Navigator.pop<(String, String, Role)>(context, (
                _correo.text.trim(),
                _nombre.text.trim(),
                _rol,
              ));
            },
            child: const Text('Invitar'),
          ),
        ],
      ),
    );
  }
}
