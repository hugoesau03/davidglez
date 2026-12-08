import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Avisa a la página web del planeador (Next.js) que su contenido cambió,
/// para que muestre al momento lo que el admin guardó en el panel (tipos de
/// evento, marca, ajustes) en vez de esperar a que venza su caché.
///
/// Se configura con `AETHER_WEB_URL` y `AETHER_REVALIDATE_SECRET` (o `webUrl`
/// y `revalidateSecret` en passwords.yaml); sin ellos no hace nada. Nunca
/// detiene la petición del usuario: si la web no responde, su caché vence
/// sola en un minuto.
Future<void> revalidarSitio(Session session, UuidValue tenantId) async {
  final base =
      Platform.environment['AETHER_WEB_URL'] ?? session.passwords['webUrl'];
  final secreto =
      Platform.environment['AETHER_REVALIDATE_SECRET'] ??
      session.passwords['revalidateSecret'];
  if (base == null || base.isEmpty || secreto == null || secreto.isEmpty) {
    return;
  }
  final tenant = await Tenant.db.findById(session, tenantId);
  if (tenant == null) return;
  // Sin esperar la respuesta: la web se actualiza en segundo plano.
  unawaited(_avisar(base, secreto, tenant.subdomain));
}

Future<void> _avisar(String base, String secreto, String planeador) async {
  try {
    final respuesta = await http
        .post(
          Uri.parse('${base.replaceAll(RegExp(r'/+$'), '')}/api/revalidar'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $secreto',
          },
          body: jsonEncode({'tenant': planeador}),
        )
        .timeout(const Duration(seconds: 5));
    if (respuesta.statusCode != 200) {
      stderr.writeln(
        'revalidarSitio: la web respondió ${respuesta.statusCode} '
        'para $planeador',
      );
    }
  } on Object catch (e) {
    stderr.writeln('revalidarSitio: no se pudo avisar a la web ($e)');
  }
}
