import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../data/checkin_providers.dart';

/// Lugares con los que puede entrar un invitado y cuántos faltan por entrar.
int lugaresRestantes(InvitadoInfo i) {
  if (i.guest.rsvp == EstadoRsvp.noAsistira) return 0;
  final permitidos = i.guest.seatsConfirmed ?? i.guest.seatsAssigned;
  return (permitidos - i.entered).clamp(0, permitidos);
}

typedef ConstructorEscaner =
    Widget Function(BuildContext context, void Function(String) alLeer);

Widget _escanerReal(BuildContext context, void Function(String) alLeer) =>
    MobileScanner(
      onDetect: (captura) {
        final valor = captura.barcodes
            .map((b) => b.rawValue)
            .whereType<String>()
            .firstOrNull;
        if (valor != null) alLeer(valor);
      },
    );

/// Check-in en la puerta: escáner QR con la cámara y búsqueda manual por
/// nombre. Cada invitación entra completa o por partes.
class CheckinScreen extends ConsumerStatefulWidget {
  const CheckinScreen({
    super.key,
    required this.eventoId,
    this.escaner = _escanerReal,
  });

  final String eventoId;

  /// Solo para pruebas: reemplaza la cámara.
  final ConstructorEscaner escaner;

  @override
  ConsumerState<CheckinScreen> createState() => _CheckinScreenState();
}

class _CheckinScreenState extends ConsumerState<CheckinScreen> {
  String _busqueda = '';
  ResultadoCheckin? _resultado;
  String? _ultimoLeido;
  bool _ocupado = false;

  UuidValue get _evento => UuidValue.fromString(widget.eventoId);

  Future<void> _entrar(String token, int? personas) async {
    if (_ocupado) return;
    setState(() => _ocupado = true);
    try {
      final lista = ref.read(listaCheckinProvider(_evento)).value ?? const [];
      final info = lista.where((i) => i.token == token).firstOrNull;
      // Sin dato de la lista (QR de otro evento) deja que el servidor decida.
      final cuantas = personas ?? (info == null ? 1 : lugaresRestantes(info));
      final r = await ref.read(registrarEntradaProvider)(
        _evento,
        token,
        cuantas < 1 ? 1 : cuantas,
      );
      if (mounted) setState(() => _resultado = r);
    } on AetherException catch (e) {
      if (mounted) {
        setState(
          () => _resultado = ResultadoCheckin(
            status: 'invalido',
            guestName: '',
            entered: 0,
            alreadyIn: 0,
            allowed: 0,
            message: e.message,
          ),
        );
      }
    } on Object {
      if (mounted) {
        setState(
          () => _resultado = ResultadoCheckin(
            status: 'invalido',
            guestName: '',
            entered: 0,
            alreadyIn: 0,
            allowed: 0,
            message: 'No pudimos registrar la entrada.',
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  void _alLeer(String token) {
    // La cámara repite la lectura varias veces por segundo.
    if (token == _ultimoLeido) return;
    _ultimoLeido = token;
    _entrar(token, null);
  }

  Future<void> _elegirPersonas(InvitadoInfo i) async {
    final restantes = lugaresRestantes(i);
    if (restantes == 0) {
      _entrar(i.token, 1);
      return;
    }
    final n = await showDialog<int>(
      context: context,
      builder: (_) => SimpleDialog(
        title: Text('¿Cuántas personas entran? (${i.guest.name})'),
        children: [
          for (var k = 1; k <= restantes; k++)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, k),
              child: Text('$k'),
            ),
        ],
      ),
    );
    if (n != null) {
      _ultimoLeido = null;
      await _entrar(i.token, n);
    }
  }

  Color _color(String status, ColorScheme c) => switch (status) {
    'ok' => Colors.green,
    'parcial' => Colors.amber.shade700,
    _ => c.error,
  };

  @override
  Widget build(BuildContext context) {
    final lista = ref.watch(listaCheckinProvider(_evento));
    final tema = Theme.of(context);
    final r = _resultado;
    return Scaffold(
      appBar: AppBar(title: const Text('Check-in')),
      body: Column(
        children: [
          SizedBox(height: 220, child: widget.escaner(context, _alLeer)),
          if (r != null)
            Container(
              width: double.infinity,
              color: _color(r.status, tema.colorScheme),
              padding: const EdgeInsets.all(12),
              child: Text(
                [
                  if (r.guestName.isNotEmpty) r.guestName,
                  r.message,
                ].join(' · '),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar invitado por nombre',
              ),
              onChanged: (v) => setState(() => _busqueda = v.toLowerCase()),
            ),
          ),
          Expanded(
            child: lista.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(
                child: TextButton(
                  onPressed: () =>
                      ref.invalidate(listaCheckinProvider(_evento)),
                  child: const Text('No pudimos cargar la lista. Reintentar'),
                ),
              ),
              data: (invitados) {
                final visibles = invitados
                    .where(
                      (i) => i.guest.name.toLowerCase().contains(_busqueda),
                    )
                    .toList();
                final dentro = invitados.fold<int>(0, (s, i) => s + i.entered);
                return Column(
                  children: [
                    Text('Dentro: $dentro personas'),
                    Expanded(
                      child: ListView(
                        children: [
                          for (final i in visibles)
                            ListTile(
                              title: Text(i.guest.name),
                              subtitle: Text(
                                '${i.entered} de '
                                '${i.guest.seatsConfirmed ?? i.guest.seatsAssigned}'
                                ' han entrado',
                              ),
                              trailing: lugaresRestantes(i) == 0
                                  ? const Icon(Icons.check_circle)
                                  : FilledButton(
                                      onPressed: () => _elegirPersonas(i),
                                      child: const Text('Entrada'),
                                    ),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
