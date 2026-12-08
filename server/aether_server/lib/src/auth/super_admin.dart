import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../users/equipo_endpoint.dart';

/// El super admin de Aether con [email], creándolo si no existe. No pertenece
/// a ningún tenant (ver CLAUDE.md sección 4). Si el correo ya es de un
/// usuario de un planeador, no lo toca y falla: un correo, una cuenta.
Future<AppUser> asegurarSuperAdmin(
  Session session,
  String email, {
  Transaction? transaction,
}) async {
  final correo = normalizarCorreo(email);
  final existente = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.email.equals(correo),
    transaction: transaction,
  );
  if (existente != null) {
    if (existente.role != Role.superAdmin || existente.tenantId != null) {
      throw AetherException(
        code: 'already_exists',
        message: 'Ese correo ya es de un usuario de un planeador.',
      );
    }
    return existente;
  }
  return AppUser.db.insertRow(
    session,
    AppUser(email: correo, name: 'Aether', role: Role.superAdmin),
    transaction: transaction,
  );
}
