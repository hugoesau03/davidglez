import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

/// Registro, verificación, login y recuperación de contraseña por correo.
class EmailIdpEndpoint extends EmailIdpBaseEndpoint {}

/// Login con Google (requiere `googleClientSecret` en passwords.yaml).
class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint {}

/// Renovación automática del JWT desde el cliente.
class JwtRefreshEndpoint extends RefreshJwtTokensEndpoint {}
