import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Estado de los módulos del portal de un evento. Un módulo sin fila está
/// activo y abierto.
class ModulosDelEvento {
  ModulosDelEvento(List<EventModule> filas, this.ahora)
    : _filas = {for (final f in filas) f.module: f};

  final Map<ModuloPortal, EventModule> _filas;
  final DateTime ahora;

  bool activo(ModuloPortal m) => _filas[m]?.active ?? true;

  bool soloLectura(ModuloPortal m) {
    final cierre = _filas[m]?.closesAt;
    return cierre != null && ahora.isAfter(cierre);
  }

  /// El cliente puede cambiar cosas en el módulo.
  bool editable(ModuloPortal m) => activo(m) && !soloLectura(m);

  /// Lanza si el cliente no puede escribir en el módulo.
  void exigirEditable(ModuloPortal m) {
    if (!activo(m)) {
      throw AetherException(
        code: 'module_off',
        message: 'Esta sección no está disponible en tu portal.',
      );
    }
    if (soloLectura(m)) {
      throw AetherException(
        code: 'module_closed',
        message: 'Esta sección ya cerró; tu planeador puede ayudarte.',
      );
    }
  }

  /// Lanza si el módulo está apagado.
  void exigirActivo(ModuloPortal m) {
    if (!activo(m)) {
      throw AetherException(
        code: 'module_off',
        message: 'Esta sección no está disponible en tu portal.',
      );
    }
  }

  List<PortalModulo> paraPortal() => [
    for (final m in ModuloPortal.values)
      PortalModulo(
        module: m,
        active: activo(m),
        readOnly: soloLectura(m),
      ),
  ];
}

Future<ModulosDelEvento> cargarModulos(
  Session session,
  Event evento, {
  DateTime? ahora,
}) async => ModulosDelEvento(
  await EventModule.db.find(
    session,
    where: (t) =>
        t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
  ),
  ahora ?? DateTime.now().toUtc(),
);
