import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

Map<String, dynamic> _datos(String? valor) =>
    valor == null ? {} : jsonDecode(valor) as Map<String, dynamic>;
String _mesa(Object? nombre) =>
    nombre == null || nombre == '' ? 'Sin mesa' : 'Mesa $nombre';

Future<List<CambioMapa>> historialDeMesas(Session session, Event evento) async {
  final mesas = await MesaEvento.db.find(
    session,
    where: (t) =>
        t.tenantId.equals(evento.tenantId) & t.eventId.equals(evento.id!),
  );
  final invitados = await Guest.db.find(
    session,
    where: (t) =>
        t.tenantId.equals(evento.tenantId) & t.eventId.equals(evento.id!),
  );
  final idsMesas = {for (final m in mesas) m.id!};
  final idsInvitados = {for (final g in invitados) g.id!};
  final ids = {...idsMesas, ...idsInvitados};
  final eventoJson = '%"eventId":"${evento.id}"%';
  final registros = await AuditLog.db.find(
    session,
    where: (t) =>
        t.tenantId.equals(evento.tenantId) &
        t.entity.inSet({'mesa_evento', 'elemento_mapa', 'guest'}) &
        (t.entityId.inSet(ids) |
            t.after.like(eventoJson) |
            t.before.like(eventoJson)),
    orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
  );
  final usuarios = await AppUser.db.find(
    session,
    where: (t) => t.tenantId.equals(evento.tenantId),
  );
  final nombres = {for (final u in usuarios) u.id: u.name};
  final cliente = await EventClient.db.findFirstRow(
    session,
    where: (t) =>
        t.id.equals(evento.clientId) & t.tenantId.equals(evento.tenantId),
  );
  final resultado = <CambioMapa>[];
  for (final r in registros) {
    final antes = _datos(r.before);
    final despues = _datos(r.after);
    final propio =
        antes['eventId'] == evento.id.toString() ||
        despues['eventId'] == evento.id.toString();
    final pertenece = switch (r.entity) {
      'mesa_evento' => idsMesas.contains(r.entityId),
      'guest' => idsInvitados.contains(r.entityId),
      _ => false,
    };
    if (!propio && !pertenece) continue;
    String? descripcion;
    if (r.entity == 'mesa_evento') {
      final nombre =
          despues['label'] ??
          antes['label'] ??
          mesas.where((m) => m.id == r.entityId).firstOrNull?.label ??
          '';
      if (r.action == 'create') {
        descripcion =
            'Se creó la mesa $nombre con ${despues['capacity']} lugares.';
      } else if (r.action == 'delete') {
        descripcion = 'Se eliminó la mesa $nombre.';
      } else if (r.action == 'update') {
        final cambios = <String>[];
        if (antes['capacity'] != despues['capacity']) {
          cambios.add(
            antes['capacity'] == null
                ? '${despues['capacity']} lugares'
                : 'Capacidad ${antes['capacity']} → ${despues['capacity']} lugares',
          );
        }
        if (antes.containsKey('x') &&
            (antes['x'] != despues['x'] || antes['y'] != despues['y'])) {
          cambios.add('Se cambió su posición');
        }
        if (antes['shape'] != despues['shape'])
          cambios.add('Se cambió su forma');
        if (antes['width'] != despues['width'] ||
            antes['height'] != despues['height']) {
          cambios.add('Se cambió su tamaño');
        }
        if (cambios.isNotEmpty) {
          descripcion = 'Mesa $nombre · ${cambios.join(' · ')}';
        }
      }
    } else if (r.entity == 'elemento_mapa') {
      final tipo = despues['shape'] == 'texto' ? 'texto' : 'figura';
      final nombre = despues['label'] as String? ?? '';
      final accion = switch (r.action) {
        'create' => 'Se agregó',
        'delete' => 'Se eliminó',
        _ => 'Se editó',
      };
      descripcion = '$accion ${nombre.isEmpty ? tipo : '$tipo «$nombre»'}.';
    } else {
      final nombre =
          despues['name'] ??
          antes['name'] ??
          invitados.where((g) => g.id == r.entityId).firstOrNull?.name ??
          'Invitado';
      if ((r.action == 'assign_table' || r.action == 'update') &&
          antes['table'] != despues['table']) {
        descripcion =
            '$nombre · ${_mesa(antes['table'])} → ${_mesa(despues['table'])}';
      } else if (r.action == 'update' && antes['seats'] != despues['seats']) {
        descripcion =
            '$nombre · Lugares ${antes['seats']} → ${despues['seats']}';
      } else if (r.action == 'delete' && antes['table'] != null) {
        descripcion =
            'Se quitó a $nombre de la lista · ${_mesa(antes['table'])}';
      }
    }
    if (descripcion == null) continue;
    final autor = switch (r.actor) {
      'client' => cliente?.name ?? 'Cliente',
      'team' || 'aether' => nombres[r.userId] ?? 'Equipo del planeador',
      _ => 'Sistema',
    };
    resultado.add(
      CambioMapa(
        id: r.id!,
        createdAt: r.createdAt,
        author: autor,
        description: descripcion,
      ),
    );
  }
  return resultado;
}
