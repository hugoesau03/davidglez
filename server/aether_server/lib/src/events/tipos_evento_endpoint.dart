import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../registro/revalidar_sitio.dart';
import 'tipos_evento.dart';

/// Tipos de evento del planeador. Todo el equipo los lee; solo el admin los
/// agrega, renombra, ordena o desactiva. El tenant sale de la sesión.
class TiposEventoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Todos, activos e inactivos, en su orden.
  Future<List<EventType>> listar(Session session) async {
    final ctx = await requerirEquipo(session);
    return tiposDelTenant(session, ctx.tenantId);
  }

  Future<EventType> crear(Session session, String nombre) async {
    final ctx = await _admin(session);
    final limpio = _nombreValido(nombre);
    final clave = claveDeNombre(limpio);
    if (clave.isEmpty) throw _invalida('Escribe un nombre con letras.');
    final tipos = await tiposDelTenant(session, ctx.tenantId);
    if (tipos.any(
      (t) => t.key == clave || t.name.toLowerCase() == limpio.toLowerCase(),
    )) {
      throw _invalida('Ya tienes un tipo de evento con ese nombre.');
    }
    final orden = tipos.isEmpty
        ? 0
        : tipos.map((t) => t.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final creado = await session.db.transaction((tx) async {
      final nuevo = await EventType.db.insertRow(
        session,
        EventType(
          tenantId: ctx.tenantId,
          key: clave,
          name: limpio,
          sortOrder: orden,
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_type',
        entityId: nuevo.id!,
        action: 'create',
        after: {'key': clave, 'name': limpio},
        transaction: tx,
      );
      return nuevo;
    });
    await revalidarSitio(session, ctx.tenantId);
    return creado;
  }

  Future<EventType> renombrar(
    Session session,
    UuidValue id,
    String nombre,
  ) async {
    final ctx = await _admin(session);
    final limpio = _nombreValido(nombre);
    final tipo = await _tipo(session, ctx.tenantId, id);
    final tipos = await tiposDelTenant(session, ctx.tenantId);
    if (tipos.any(
      (t) => t.id != id && t.name.toLowerCase() == limpio.toLowerCase(),
    )) {
      throw _invalida('Ya tienes un tipo de evento con ese nombre.');
    }
    return _actualizar(
      session,
      ctx,
      tipo,
      tipo.copyWith(name: limpio),
      'rename',
      {'name': tipo.name},
      {'name': limpio},
    );
  }

  Future<EventType> cambiarColor(
    Session session,
    UuidValue id,
    String color,
  ) async {
    final ctx = await _admin(session);
    if (!RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(color)) {
      throw _invalida('Elige un color válido.');
    }
    final tipo = await _tipo(session, ctx.tenantId, id);
    return _actualizar(
      session,
      ctx,
      tipo,
      tipo.copyWith(color: color.toUpperCase()),
      'change_color',
      {'color': tipo.color},
      {'color': color.toUpperCase()},
    );
  }

  /// Desactivar no borra: los eventos que ya lo usan lo conservan.
  Future<EventType> cambiarActivo(
    Session session,
    UuidValue id,
    bool activo,
  ) async {
    final ctx = await _admin(session);
    final tipo = await _tipo(session, ctx.tenantId, id);
    if (!activo) {
      final tipos = await tiposDelTenant(session, ctx.tenantId);
      if (tipos.where((t) => t.active && t.id != id).isEmpty) {
        throw _invalida('Deja al menos un tipo de evento activo.');
      }
    }
    return _actualizar(
      session,
      ctx,
      tipo,
      tipo.copyWith(active: activo),
      activo ? 'activate' : 'deactivate',
      {'active': tipo.active},
      {'active': activo},
    );
  }

  /// Guarda el orden: [ids] debe traer todos los tipos del planeador.
  Future<List<EventType>> ordenar(
    Session session,
    List<UuidValue> ids,
  ) async {
    final ctx = await _admin(session);
    final tipos = await tiposDelTenant(session, ctx.tenantId);
    final actuales = {for (final t in tipos) t.id!};
    if (ids.length != actuales.length || !actuales.containsAll(ids)) {
      throw _invalida('La lista de tipos cambió; vuelve a intentarlo.');
    }
    final porId = {for (final t in tipos) t.id!: t};
    final ahora = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      await EventType.db.update(session, [
        for (var i = 0; i < ids.length; i++)
          porId[ids[i]]!.copyWith(sortOrder: i, updatedAt: ahora),
      ], transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_type',
        entityId: ids.first,
        action: 'reorder',
        before: {'order': tipos.map((t) => t.key).toList()},
        after: {'order': ids.map((i) => porId[i]!.key).toList()},
        transaction: tx,
      );
    });
    await revalidarSitio(session, ctx.tenantId);
    return tiposDelTenant(session, ctx.tenantId);
  }

  Future<ContextoEquipo> _admin(Session session) =>
      requerirEquipo(session, roles: {Role.adminPlaneador});

  Future<EventType> _tipo(
    Session session,
    UuidValue tenantId,
    UuidValue id,
  ) async {
    final tipo = await EventType.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(tenantId),
    );
    if (tipo == null) {
      throw AetherException(
        code: 'not_found',
        message: 'No encontramos ese tipo de evento.',
      );
    }
    return tipo;
  }

  Future<EventType> _actualizar(
    Session session,
    ContextoEquipo ctx,
    EventType antes,
    EventType despues,
    String accion,
    Map<String, Object?> before,
    Map<String, Object?> after,
  ) async {
    final guardado = await session.db.transaction((tx) async {
      final guardado = await EventType.db.updateRow(
        session,
        despues.copyWith(updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'event_type',
        entityId: antes.id!,
        action: accion,
        before: before,
        after: after,
        transaction: tx,
      );
      return guardado;
    });
    await revalidarSitio(session, ctx.tenantId);
    return guardado;
  }

  String _nombreValido(String nombre) {
    final limpio = nombre.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (limpio.isEmpty) throw _invalida('Escribe el nombre del tipo.');
    if (limpio.length > 40) {
      throw _invalida('El nombre admite hasta 40 letras.');
    }
    return limpio;
  }

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);
}
