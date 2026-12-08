import 'dart:convert';

import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:shared_preferences/shared_preferences.dart';

/// Almacenamiento local clave-valor del dispositivo (para trabajar sin señal).
abstract class AlmacenLocal {
  Future<String?> leer(String clave);
  Future<void> guardar(String clave, String? valor);
}

class AlmacenMemoria implements AlmacenLocal {
  final datos = <String, String>{};

  @override
  Future<String?> leer(String clave) async => datos[clave];

  @override
  Future<void> guardar(String clave, String? valor) async {
    if (valor == null) {
      datos.remove(clave);
    } else {
      datos[clave] = valor;
    }
  }
}

/// Funciona igual en web, Android e iOS.
class AlmacenPrefs implements AlmacenLocal {
  @override
  Future<String?> leer(String clave) async =>
      (await SharedPreferences.getInstance()).getString(clave);

  @override
  Future<void> guardar(String clave, String? valor) async {
    final p = await SharedPreferences.getInstance();
    if (valor == null) {
      await p.remove(clave);
    } else {
      await p.setString(clave, valor);
    }
  }
}

/// Una entrada registrada sin señal que falta mandar al servidor.
class EscaneoPendiente {
  const EscaneoPendiente(this.token, this.personas, this.hora);

  final String token;
  final int personas;
  final DateTime hora;

  Map<String, Object> toJson() => {
    'token': token,
    'personas': personas,
    'hora': hora.toUtc().toIso8601String(),
  };

  factory EscaneoPendiente.fromJson(Map<String, dynamic> j) => EscaneoPendiente(
    j['token'] as String,
    j['personas'] as int,
    DateTime.parse(j['hora'] as String),
  );
}

/// Misma regla que el servidor (`decidirEntrada`): completa, parcial, repetida
/// o rechazada. Debe mantenerse igual para que lo validado sin señal coincida
/// con lo que el servidor aceptará al sincronizar.
({String status, int entered, String message}) decidirEntradaLocal({
  required Guest guest,
  required int yaDentro,
  required int personas,
}) {
  if (guest.rsvp == EstadoRsvp.noAsistira) {
    return (
      status: 'no_confirmado',
      entered: 0,
      message: 'Este invitado avisó que no asistirá.',
    );
  }
  final permitidos = guest.seatsConfirmed ?? guest.seatsAssigned;
  final restantes = permitidos - yaDentro;
  if (restantes <= 0) {
    return (
      status: 'ya_usado',
      entered: 0,
      message: 'Esta invitación ya entró completa.',
    );
  }
  if (personas < 1 || personas > restantes) {
    return (
      status: 'excede',
      entered: 0,
      message: 'Solo quedan $restantes lugares en esta invitación.',
    );
  }
  final completa = yaDentro + personas == permitidos;
  return (
    status: completa ? 'ok' : 'parcial',
    entered: personas,
    message: completa ? 'Bienvenido' : 'Entrada parcial registrada.',
  );
}

/// Lista descargada y entradas pendientes de un evento, guardadas en el
/// dispositivo para validar la puerta aunque se caiga la señal.
class CheckinLocal {
  CheckinLocal(this._almacen, this._eventoId);

  final AlmacenLocal _almacen;
  final String _eventoId;

  String get _claveLista => 'checkin_lista_$_eventoId';
  String get _clavePendientes => 'checkin_pendientes_$_eventoId';

  Future<void> guardarLista(List<InvitadoInfo> lista) => _almacen.guardar(
    _claveLista,
    jsonEncode([for (final i in lista) i.toJson()]),
  );

  Future<List<InvitadoInfo>?> leerLista() async {
    final texto = await _almacen.leer(_claveLista);
    if (texto == null) return null;
    return [
      for (final j in jsonDecode(texto) as List<dynamic>)
        InvitadoInfo.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<List<EscaneoPendiente>> pendientes() async {
    final texto = await _almacen.leer(_clavePendientes);
    if (texto == null) return [];
    return [
      for (final j in jsonDecode(texto) as List<dynamic>)
        EscaneoPendiente.fromJson(j as Map<String, dynamic>),
    ];
  }

  Future<void> _guardarPendientes(List<EscaneoPendiente> p) => _almacen.guardar(
    _clavePendientes,
    p.isEmpty ? null : jsonEncode([for (final e in p) e.toJson()]),
  );

  /// La lista descargada con las entradas pendientes ya sumadas, para que lo
  /// que se ve en pantalla sin señal sea lo real.
  Future<List<InvitadoInfo>> listaConPendientes() async {
    final lista = await leerLista() ?? const <InvitadoInfo>[];
    final pend = await pendientes();
    return [
      for (final i in lista)
        InvitadoInfo(
          guest: i.guest,
          token: i.token,
          entered:
              i.entered +
              pend
                  .where((p) => p.token == i.token)
                  .fold<int>(0, (s, p) => s + p.personas),
        ),
    ];
  }

  /// Valida contra la lista guardada y, si deja entrar, deja la entrada en
  /// cola para sincronizar. El mensaje avisa que fue sin señal.
  Future<ResultadoCheckin> registrarSinSenal(
    String qr,
    int personas,
    DateTime ahora,
  ) async {
    final token = dom.tokenDeQrInvitado(qr);
    final lista = await listaConPendientes();
    final info = lista.where((i) => i.token == token).firstOrNull;
    if (info == null) {
      return ResultadoCheckin(
        status: 'invalido',
        guestName: '',
        entered: 0,
        alreadyIn: 0,
        allowed: 0,
        message: 'Sin señal: este QR no está en la lista descargada.',
      );
    }
    final d = decidirEntradaLocal(
      guest: info.guest,
      yaDentro: info.entered,
      personas: personas,
    );
    if (d.entered > 0) {
      final pend = await pendientes();
      await _guardarPendientes([
        ...pend,
        EscaneoPendiente(token, d.entered, ahora),
      ]);
    }
    return ResultadoCheckin(
      status: d.status,
      guestName: info.guest.name,
      entered: d.entered,
      alreadyIn: info.entered,
      allowed: info.guest.seatsConfirmed ?? info.guest.seatsAssigned,
      message: d.entered > 0 ? '${d.message} (sin señal)' : d.message,
    );
  }

  /// Manda las entradas pendientes con [enviar]. Si el servidor responde con
  /// un error de negocio (p. ej. otro celular ya registró esa entrada) se
  /// cuenta como conflicto y se descarta; si no hay red, se detiene y deja el
  /// resto para después.
  Future<({int enviados, int conflictos, int quedan})> sincronizar(
    Future<ResultadoCheckin> Function(String token, int personas) enviar,
  ) async {
    final pend = await pendientes();
    var enviados = 0;
    var conflictos = 0;
    final restantes = <EscaneoPendiente>[];
    var sinRed = false;
    for (final e in pend) {
      if (sinRed) {
        restantes.add(e);
        continue;
      }
      try {
        final r = await enviar(e.token, e.personas);
        if (r.entered > 0) {
          enviados++;
        } else {
          conflictos++;
        }
      } on AetherException {
        conflictos++;
      } on Object {
        sinRed = true;
        restantes.add(e);
      }
    }
    await _guardarPendientes(restantes);
    return (
      enviados: enviados,
      conflictos: conflictos,
      quedan: restantes.length,
    );
  }
}
