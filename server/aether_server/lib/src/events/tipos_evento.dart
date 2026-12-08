import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Tipos de evento del planeador, en su orden. La primera vez se le crean
/// los tipos base (Boda, XV años, Bautizo, Primera comunión, Empresarial y
/// Renta de mobiliario) para que empiece con algo y luego los ajuste.
Future<List<EventType>> tiposDelTenant(
  Session session,
  UuidValue tenantId, {
  Transaction? transaction,
}) async {
  Future<List<EventType>> leer() => EventType.db.find(
    session,
    where: (t) => t.tenantId.equals(tenantId),
    orderByList: (t) => [t.sortOrder.asc(), t.name.asc()],
    transaction: transaction,
  );
  final tipos = await leer();
  if (tipos.isNotEmpty) return tipos;
  var orden = 0;
  try {
    await EventType.db.insert(session, [
      for (final e in dom.tiposEventoConNombre.entries)
        EventType(
          tenantId: tenantId,
          key: e.key,
          name: e.value,
          sortOrder: orden++,
        ),
    ], transaction: transaction);
  } on DatabaseException {
    // Otra petición los creó al mismo tiempo (índice único): se leen.
  }
  return leer();
}

/// Clave → nombre de todos los tipos del planeador (incluye inactivos, para
/// nombrar bien los eventos que ya los usan).
Future<Map<String, String>> nombresDeTipos(
  Session session,
  UuidValue tenantId,
) async => {
  for (final t in await tiposDelTenant(session, tenantId)) t.key: t.name,
};

/// Nombre del tipo para mensajes y avisos; si no existe, la clave tal cual.
Future<String> nombreDeTipo(
  Session session,
  UuidValue tenantId,
  String clave,
) async => (await nombresDeTipos(session, tenantId))[clave] ?? clave;

/// Exige que [clave] sea un tipo del planeador; con [soloActivo], además
/// que esté activo (para eventos nuevos o al cambiarle el tipo a uno).
Future<void> exigirTipoValido(
  Session session,
  UuidValue tenantId,
  String clave, {
  bool soloActivo = true,
}) async {
  final tipos = await tiposDelTenant(session, tenantId);
  final ok = tipos.any((t) => t.key == clave && (!soloActivo || t.active));
  if (!ok) {
    throw AetherException(
      code: 'invalid_request',
      message: 'Elige un tipo de evento de la lista.',
    );
  }
}

/// "Baby shower" → "baby_shower": minúsculas, sin acentos y con guion bajo.
String claveDeNombre(String nombre) {
  const acentos = {
    'á': 'a',
    'é': 'e',
    'í': 'i',
    'ó': 'o',
    'ú': 'u',
    'ü': 'u',
    'ñ': 'n',
  };
  final base = nombre.trim().toLowerCase().split('').map((c) {
    return acentos[c] ?? c;
  }).join();
  return base
      .replaceAll(RegExp('[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
}
