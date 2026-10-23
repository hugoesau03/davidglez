import 'package:serverpod/serverpod.dart';

import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Clientes del planeador para el panel.
class ClientesEndpoint extends Endpoint {
  static const _maximo = 200;

  @override
  bool get requireLogin => true;

  /// Clientes del tenant de la sesión por nombre, con cuántos eventos tienen
  /// y el próximo. [busqueda] filtra por nombre, teléfono o correo. El
  /// coordinador solo ve los clientes de sus eventos asignados.
  Future<List<ClienteResumen>> listar(Session session, String? busqueda) async {
    final ctx = await requerirEquipo(session);
    final soloAsignados = ctx.usuario.role == Role.coordinador;

    final eventos = await Event.db.find(
      session,
      where: (t) => soloAsignados
          ? t.tenantId.equals(ctx.tenantId) &
                t.coordinatorUserId.equals(ctx.userId)
          : t.tenantId.equals(ctx.tenantId),
      orderBy: (t) => t.date,
    );
    final porCliente = <UuidValue, List<Event>>{};
    for (final e in eventos) {
      porCliente.putIfAbsent(e.clientId, () => []).add(e);
    }
    if (soloAsignados && porCliente.isEmpty) return const [];

    final texto = busqueda?.trim() ?? '';
    final patron = '%${_escapar(texto)}%';

    final clientes = await EventClient.db.find(
      session,
      where: (t) {
        Expression<dynamic> filtro = t.tenantId.equals(ctx.tenantId);
        if (soloAsignados) {
          filtro = filtro & t.id.inSet(porCliente.keys.toSet());
        }
        if (texto.isNotEmpty) {
          filtro =
              filtro &
              (t.name.ilike(patron) |
                  t.phone.ilike(patron) |
                  t.email.ilike(patron));
        }
        return filtro;
      },
      orderBy: (t) => t.name,
      limit: _maximo,
    );

    final ahora = DateTime.now().toUtc();
    final hoy = DateTime.utc(ahora.year, ahora.month, ahora.day);

    return [
      for (final c in clientes)
        () {
          final suyos = porCliente[c.id] ?? const <Event>[];
          final proximo = suyos
              .where(
                (e) =>
                    !e.date.isBefore(hoy) &&
                    e.status != EstadoEvento.perdido &&
                    e.status != EstadoEvento.realizado,
              )
              .firstOrNull;
          return ClienteResumen(
            id: c.id!,
            name: c.name,
            phone: c.phone,
            email: c.email,
            origin: c.origin,
            eventCount: suyos.length,
            nextEventDate: proximo?.date,
            nextEventType: proximo?.type,
          );
        }(),
    ];
  }

  String _escapar(String texto) => texto
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');
}
