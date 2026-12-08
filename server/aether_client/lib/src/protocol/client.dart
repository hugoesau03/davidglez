/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:aether_client/src/protocol/agenda/appointment.dart'
    as _iizcyipk;
import 'package:aether_client/src/protocol/agenda/cita_info.dart' as _iey7h4bh;
import 'package:aether_client/src/protocol/agenda/closed_day.dart' as _i7nbl7o3;
import 'package:aether_client/src/protocol/agenda/estado_cita.dart'
    as _iwlt3b86;
import 'package:aether_client/src/protocol/agenda/tipo_cita.dart' as _iqdx59jq;
import 'package:aether_client/src/protocol/announcements/announcement.dart'
    as _il1fg716;
import 'package:aether_client/src/protocol/archivos/foto_por_subir.dart'
    as _iitd8g9z;
import 'package:aether_client/src/protocol/branding/marca_tenant.dart'
    as _ig7v4npr;
import 'package:aether_client/src/protocol/cambios/estado_extra.dart'
    as _i06lfpci;
import 'package:aether_client/src/protocol/cambios/extra_evento.dart'
    as _izyhwv98;
import 'package:aether_client/src/protocol/cambios/portal_cambio.dart'
    as _isih54d8;
import 'package:aether_client/src/protocol/cambios/quote_change_request.dart'
    as _iw3gl3t4;
import 'package:aether_client/src/protocol/clients/cliente_detalle.dart'
    as _irnp0iap;
import 'package:aether_client/src/protocol/clients/cliente_resumen.dart'
    as _itdv92bm;
import 'package:aether_client/src/protocol/events/estado_evento.dart'
    as _iz7jucg9;
import 'package:aether_client/src/protocol/events/event_detail.dart'
    as _ipwrled8;
import 'package:aether_client/src/protocol/events/event_summary.dart'
    as _ih14735f;
import 'package:aether_client/src/protocol/events/event_type.dart' as _ijd8uknz;
import 'package:aether_client/src/protocol/events/nuevo_evento.dart'
    as _ivppy0ii;
import 'package:aether_client/src/protocol/greetings/greeting.dart'
    as _imeb8z4j;
import 'package:aether_client/src/protocol/guests/cambio_mapa.dart'
    as _idi6009p;
import 'package:aether_client/src/protocol/guests/elemento_mapa.dart'
    as _i7dbxsfy;
import 'package:aether_client/src/protocol/guests/invitacion.dart' as _i5s3d0o0;
import 'package:aether_client/src/protocol/guests/invitado_info.dart'
    as _iw2u6jcj;
import 'package:aether_client/src/protocol/guests/mesa_evento.dart'
    as _icpx3cfv;
import 'package:aether_client/src/protocol/guests/nuevo_invitado.dart'
    as _i1wxf7fx;
import 'package:aether_client/src/protocol/guests/resultado_checkin.dart'
    as _ijyu0cfg;
import 'package:aether_client/src/protocol/historial/movimiento_historial.dart'
    as _i7xxv0u7;
import 'package:aether_client/src/protocol/inventory/carga_articulo.dart'
    as _i6jhe3v8;
import 'package:aether_client/src/protocol/inventory/disponibilidad_articulo.dart'
    as _ibaykli1;
import 'package:aether_client/src/protocol/inventory/inventory_item.dart'
    as _i9ksm3q3;
import 'package:aether_client/src/protocol/modulos/event_module.dart'
    as _iomqz97e;
import 'package:aether_client/src/protocol/modulos/modulo_portal.dart'
    as _ii15cooo;
import 'package:aether_client/src/protocol/notificaciones/notificacion.dart'
    as _ihsjtg7s;
import 'package:aether_client/src/protocol/pagos/resumen_pagos.dart'
    as _ivh9d8o5;
import 'package:aether_client/src/protocol/portal/portal_cita.dart'
    as _ifj1yi38;
import 'package:aether_client/src/protocol/portal/portal_event.dart'
    as _ij5lvfnk;
import 'package:aether_client/src/protocol/portal/portal_link.dart'
    as _i2fgo7ie;
import 'package:aether_client/src/protocol/programa/program_item.dart'
    as _ic40fkjw;
import 'package:aether_client/src/protocol/quoting/categoria_completa.dart'
    as _iw8e8doo;
import 'package:aether_client/src/protocol/quoting/cotizacion_del_evento.dart'
    as _inl596qi;
import 'package:aether_client/src/protocol/quoting/formulario_completo.dart'
    as _ikqwps2d;
import 'package:aether_client/src/protocol/quoting/pricing_rule.dart'
    as _icrvlqkw;
import 'package:aether_client/src/protocol/quoting/quote_calculation_request.dart'
    as _ig6cuw8e;
import 'package:aether_client/src/protocol/quoting/quote_category.dart'
    as _itkgaduk;
import 'package:aether_client/src/protocol/quoting/quote_detail.dart'
    as _iphg37d0;
import 'package:aether_client/src/protocol/quoting/quote_field.dart'
    as _it2jvazc;
import 'package:aether_client/src/protocol/quoting/quote_form.dart'
    as _ihat2iqi;
import 'package:aether_client/src/protocol/quoting/quote_option.dart'
    as _ixkppfl2;
import 'package:aether_client/src/protocol/quoting/quote_result.dart'
    as _i50v1oq7;
import 'package:aether_client/src/protocol/quoting/quote_result_adjustment.dart'
    as _i9n0droq;
import 'package:aether_client/src/protocol/quoting/seleccion_campo.dart'
    as _i63czlip;
import 'package:aether_client/src/protocol/registro/categoria_publica.dart'
    as _i3j7p347;
import 'package:aether_client/src/protocol/registro/registro_info.dart'
    as _ii5lx59t;
import 'package:aether_client/src/protocol/registro/registro_prospecto.dart'
    as _ipa1d5xx;
import 'package:aether_client/src/protocol/registro/sitio_publico.dart'
    as _i5e8a2mb;
import 'package:aether_client/src/protocol/rentabilidad/costos_evento.dart'
    as _i1uerzec;
import 'package:aether_client/src/protocol/rentabilidad/event_cost.dart'
    as _icbd0v55;
import 'package:aether_client/src/protocol/rentabilidad/rentabilidad_categoria.dart'
    as _i5qax756;
import 'package:aether_client/src/protocol/rentabilidad/rentabilidad_evento.dart'
    as _is6ryc1g;
import 'package:aether_client/src/protocol/tablero/tablero_resumen.dart'
    as _ixkxqf6p;
import 'package:aether_client/src/protocol/tasks/event_task.dart' as _icjhlcs3;
import 'package:aether_client/src/protocol/tenants/ajustes_tenant.dart'
    as _iamme6s3;
import 'package:aether_client/src/protocol/tenants/planeador_resumen.dart'
    as _inb8gz3w;
import 'package:aether_client/src/protocol/tenants/tenant.dart' as _ivairilz;
import 'package:aether_client/src/protocol/users/app_user.dart' as _ixtuw7mm;
import 'package:aether_client/src/protocol/users/permisos_usuario.dart'
    as _i110zp00;
import 'package:aether_client/src/protocol/users/role.dart' as _i1fubttj;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Agenda de citas (CLAUDE.md sección 9). El coordinador solo ve las suyas y
/// las de sus eventos asignados; el admin ve todas.
/// {@category Endpoint}
class EndpointCitas extends _isc.EndpointRef {
  EndpointCitas(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'citas';

  _ida.Future<List<_iey7h4bh.CitaInfo>> listar(
    DateTime desde,
    DateTime hasta,
  ) => caller.callServerEndpoint<List<_iey7h4bh.CitaInfo>>(
    'citas',
    'listar',
    {
      'desde': desde,
      'hasta': hasta,
    },
  );

  _ida.Future<_iizcyipk.Appointment> crear(
    _iqdx59jq.TipoCita type,
    String title,
    DateTime startsAt,
    int durationMinutes,
    String? place,
    _isc.UuidValue? eventId,
    _isc.UuidValue? responsibleUserId,
  ) => caller.callServerEndpoint<_iizcyipk.Appointment>(
    'citas',
    'crear',
    {
      'type': type,
      'title': title,
      'startsAt': startsAt,
      'durationMinutes': durationMinutes,
      'place': place,
      'eventId': eventId,
      'responsibleUserId': responsibleUserId,
    },
  );

  /// Mueve la cita a otra fecha u hora. Vuelve a avisar al cliente y reinicia
  /// su recordatorio.
  _ida.Future<_iizcyipk.Appointment> reagendar(
    _isc.UuidValue appointmentId,
    DateTime startsAt,
    int durationMinutes,
    String? place,
  ) => caller.callServerEndpoint<_iizcyipk.Appointment>(
    'citas',
    'reagendar',
    {
      'appointmentId': appointmentId,
      'startsAt': startsAt,
      'durationMinutes': durationMinutes,
      'place': place,
    },
  );

  /// Vuelve a mandar el WhatsApp de confirmación.
  _ida.Future<_iizcyipk.Appointment> reenviarConfirmacion(
    _isc.UuidValue appointmentId,
  ) => caller.callServerEndpoint<_iizcyipk.Appointment>(
    'citas',
    'reenviarConfirmacion',
    {'appointmentId': appointmentId},
  );

  _ida.Future<_iizcyipk.Appointment> cambiarEstado(
    _isc.UuidValue appointmentId,
    _iwlt3b86.EstadoCita status,
  ) => caller.callServerEndpoint<_iizcyipk.Appointment>(
    'citas',
    'cambiarEstado',
    {
      'appointmentId': appointmentId,
      'status': status,
    },
  );

  _ida.Future<void> eliminar(_isc.UuidValue appointmentId) =>
      caller.callServerEndpoint<void>(
        'citas',
        'eliminar',
        {'appointmentId': appointmentId},
      );
}

/// Días cerrados de la agenda. Solo el planeador (admin) los cierra o abre;
/// el sistema nunca cierra un día por su cuenta.
/// {@category Endpoint}
class EndpointDiasCerrados extends _isc.EndpointRef {
  EndpointDiasCerrados(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'diasCerrados';

  /// Días cerrados entre [desde] y [hasta], ambos inclusive.
  _ida.Future<List<_i7nbl7o3.ClosedDay>> listar(
    DateTime desde,
    DateTime hasta,
  ) => caller.callServerEndpoint<List<_i7nbl7o3.ClosedDay>>(
    'diasCerrados',
    'listar',
    {
      'desde': desde,
      'hasta': hasta,
    },
  );

  /// Cierra el día [fecha] (año/mes/día). Si ya estaba cerrado, actualiza
  /// la nota.
  _ida.Future<_i7nbl7o3.ClosedDay> cerrar(
    DateTime fecha,
    String? nota,
  ) => caller.callServerEndpoint<_i7nbl7o3.ClosedDay>(
    'diasCerrados',
    'cerrar',
    {
      'fecha': fecha,
      'nota': nota,
    },
  );

  /// Vuelve a abrir el día [fecha]. No hace nada si no estaba cerrado.
  _ida.Future<void> abrir(DateTime fecha) => caller.callServerEndpoint<void>(
    'diasCerrados',
    'abrir',
    {'fecha': fecha},
  );
}

/// Avisos que el planeador publica en el portal de un evento (módulo
/// "Avisos", ver CLAUDE.md sección 7). El coordinador solo los de sus eventos.
/// {@category Endpoint}
class EndpointAvisos extends _isc.EndpointRef {
  EndpointAvisos(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'avisos';

  _ida.Future<List<_il1fg716.Announcement>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_il1fg716.Announcement>>(
        'avisos',
        'listar',
        {'eventId': eventId},
      );

  _ida.Future<_il1fg716.Announcement> crear(
    _isc.UuidValue eventId,
    String title,
    String body,
  ) => caller.callServerEndpoint<_il1fg716.Announcement>(
    'avisos',
    'crear',
    {
      'eventId': eventId,
      'title': title,
      'body': body,
    },
  );

  _ida.Future<void> eliminar(_isc.UuidValue announcementId) =>
      caller.callServerEndpoint<void>(
        'avisos',
        'eliminar',
        {'announcementId': announcementId},
      );
}

/// Subida de fotos del catálogo (opciones de cotización). La app pide permiso,
/// sube el archivo directo al almacenamiento público y luego confirma; el
/// servidor nunca recibe la foto dentro de la petición (ver CLAUDE.md
/// sección 2: archivos en almacenamiento con URL).
/// {@category Endpoint}
class EndpointFotos extends _isc.EndpointRef {
  EndpointFotos(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'fotos';

  /// Reserva un lugar para la foto [nombre] de [bytes] bytes, dentro de la
  /// carpeta del tenant. [uso] es "opcion" (catálogo), "logo" (marca) o
  /// "articulo" (inventario). Cada uso pide su permiso.
  _ida.Future<_iitd8g9z.FotoPorSubir> prepararSubida(
    String nombre,
    int bytes,
    String uso,
  ) => caller.callServerEndpoint<_iitd8g9z.FotoPorSubir>(
    'fotos',
    'prepararSubida',
    {
      'nombre': nombre,
      'bytes': bytes,
      'uso': uso,
    },
  );

  /// Confirma que la foto en [path] ya se subió y devuelve su link público.
  _ida.Future<String> confirmarSubida(String path) =>
      caller.callServerEndpoint<String>(
        'fotos',
        'confirmarSubida',
        {'path': path},
      );
}

/// Registro, verificación, login y recuperación de contraseña por correo.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// Login con Google (requiere `googleClientSecret` en passwords.yaml).
/// {@category Endpoint}
class EndpointGoogleIdp extends _iaic.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  /// Validates a Google ID token and either logs in the associated user or
  /// creates a new user account if the Google account ID is not yet known.
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  /// Validates a Google authorization code from the web OAuth2 PKCE flow and
  /// either logs in the associated user or creates a new account.
  ///
  /// This is the web counterpart of [login], which accepts an ID token directly
  /// (used on native platforms via the `google_sign_in` package).
  ///
  /// If a new user is created an associated [UserProfile] is also created.
  @override
  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'loginWithCode',
    {
      'code': code,
      'codeVerifier': codeVerifier,
      'redirectUri': redirectUri,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'hasAccount',
    {},
  );
}

/// Renovación automática del JWT desde el cliente.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Marca del planeador (ver CLAUDE.md sección 10). Solo el admin la edita; el
/// tenant sale siempre de la sesión.
/// {@category Endpoint}
class EndpointMarca extends _isc.EndpointRef {
  EndpointMarca(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'marca';

  _ida.Future<_ig7v4npr.MarcaTenant> obtener() =>
      caller.callServerEndpoint<_ig7v4npr.MarcaTenant>(
        'marca',
        'obtener',
        {},
      );

  /// Nombre, logo y colores para el menú del panel. Lo ve todo el equipo
  /// (también el coordinador); solo el admin la edita.
  _ida.Future<_ig7v4npr.MarcaTenant> paraPanel() =>
      caller.callServerEndpoint<_ig7v4npr.MarcaTenant>(
        'marca',
        'paraPanel',
        {},
      );

  _ida.Future<_ig7v4npr.MarcaTenant> guardar(_ig7v4npr.MarcaTenant marca) =>
      caller.callServerEndpoint<_ig7v4npr.MarcaTenant>(
        'marca',
        'guardar',
        {'marca': marca},
      );
}

/// Propuestas de cambio de cotización, del lado del planeador.
/// {@category Endpoint}
class EndpointCambios extends _isc.EndpointRef {
  EndpointCambios(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cambios';

  _ida.Future<List<_izyhwv98.ExtraEvento>> extras(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_izyhwv98.ExtraEvento>>(
        'cambios',
        'extras',
        {'eventId': eventId},
      );

  _ida.Future<_izyhwv98.ExtraEvento> cambiarExtra(
    _isc.UuidValue eventId,
    _isc.UuidValue id,
    int revision,
    _i06lfpci.EstadoExtra accion,
    String servicio,
    String detalle,
    int? importe, {
    List<String>? fotos,
  }) => caller.callServerEndpoint<_izyhwv98.ExtraEvento>(
    'cambios',
    'cambiarExtra',
    {
      'eventId': eventId,
      'id': id,
      'revision': revision,
      'accion': accion,
      'servicio': servicio,
      'detalle': detalle,
      'importe': importe,
      'fotos': fotos,
    },
  );

  _ida.Future<List<_iw3gl3t4.QuoteChangeRequest>> pendientes(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_iw3gl3t4.QuoteChangeRequest>>(
    'cambios',
    'pendientes',
    {'eventId': eventId},
  );

  /// Crea una nueva versión de la cotización con lo que propuso el cliente y
  /// la envía, congelando precios al momento de aprobar.
  _ida.Future<_iphg37d0.QuoteDetail> aprobar(
    _isc.UuidValue changeId, {
    Map<String, int>? precios,
  }) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'cambios',
    'aprobar',
    {
      'changeId': changeId,
      'precios': precios,
    },
  );

  _ida.Future<void> rechazar(_isc.UuidValue changeId) =>
      caller.callServerEndpoint<void>(
        'cambios',
        'rechazar',
        {'changeId': changeId},
      );
}

/// Clientes del planeador para el panel.
/// {@category Endpoint}
class EndpointClientes extends _isc.EndpointRef {
  EndpointClientes(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'clientes';

  /// Clientes del tenant de la sesión por nombre, con cuántos eventos tienen
  /// y el próximo. [busqueda] filtra por nombre, teléfono o correo. El
  /// coordinador solo ve los clientes de sus eventos asignados.
  _ida.Future<List<_itdv92bm.ClienteResumen>> listar(String? busqueda) =>
      caller.callServerEndpoint<List<_itdv92bm.ClienteResumen>>(
        'clientes',
        'listar',
        {'busqueda': busqueda},
      );

  /// Perfil del cliente: contacto, eventos y citas. El coordinador solo ve
  /// clientes con algún evento asignado a él.
  _ida.Future<_irnp0iap.ClienteDetalle> detalle(_isc.UuidValue clientId) =>
      caller.callServerEndpoint<_irnp0iap.ClienteDetalle>(
        'clientes',
        'detalle',
        {'clientId': clientId},
      );

  /// Edita nombre, teléfono y correo del cliente. Solo el admin.
  _ida.Future<_irnp0iap.ClienteDetalle> actualizar(
    _isc.UuidValue clientId,
    String name,
    String? phone,
    String? email,
  ) => caller.callServerEndpoint<_irnp0iap.ClienteDetalle>(
    'clientes',
    'actualizar',
    {
      'clientId': clientId,
      'name': name,
      'phone': phone,
      'email': email,
    },
  );
}

/// Atajos solo para desarrollo local. Fuera del modo `development` todo
/// aquí se rechaza.
/// {@category Endpoint}
class EndpointDev extends _isc.EndpointRef {
  EndpointDev(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dev';

  /// Inicia sesión como el admin del planeador demo, creándolo si no existe.
  _ida.Future<_iacc.AuthSuccess> entrarComoDemo() =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'dev',
        'entrarComoDemo',
        {},
      );

  /// Inicia sesión como el super admin de Aether (sin tenant), creándolo si
  /// no existe. Para probar el panel de administración.
  _ida.Future<_iacc.AuthSuccess> entrarComoSuperAdmin() =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'dev',
        'entrarComoSuperAdmin',
        {},
      );

  /// Link del portal del primer evento del planeador demo, para probar la
  /// vista del cliente sin pedirle el link a nadie. Cada llamada genera uno
  /// nuevo (el anterior deja de servir).
  _ida.Future<_i2fgo7ie.PortalLink> entrarComoClienteDemo() =>
      caller.callServerEndpoint<_i2fgo7ie.PortalLink>(
        'dev',
        'entrarComoClienteDemo',
        {},
      );
}

/// Eventos del planeador para el panel (ver CLAUDE.md sección 8).
/// {@category Endpoint}
class EndpointEventos extends _isc.EndpointRef {
  EndpointEventos(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'eventos';

  /// Eventos del tenant de la sesión, del más próximo al más lejano. El
  /// coordinador solo ve los que tiene asignados.
  _ida.Future<List<_ih14735f.EventSummary>> listar() =>
      caller.callServerEndpoint<List<_ih14735f.EventSummary>>(
        'eventos',
        'listar',
        {},
      );

  /// Alta manual de un evento (y de su cliente) desde el panel. Solo el admin:
  /// el coordinador opera únicamente eventos ya asignados.
  _ida.Future<_ih14735f.EventSummary> crear(_ivppy0ii.NuevoEvento datos) =>
      caller.callServerEndpoint<_ih14735f.EventSummary>(
        'eventos',
        'crear',
        {'datos': datos},
      );

  /// Datos del expediente de un evento. El coordinador solo abre los suyos.
  _ida.Future<_ipwrled8.EventDetail> detalle(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<_ipwrled8.EventDetail>(
        'eventos',
        'detalle',
        {'eventId': eventId},
      );

  /// Edita los datos del expediente (P5): lugar, invitados, comentarios,
  /// coordinador y nombre o teléfono del cliente. Solo el admin; la fecha se
  /// cambia aparte porque mueve inventario y calendario.
  _ida.Future<_ipwrled8.EventDetail> actualizar(
    _isc.UuidValue eventId,
    String? place,
    int? guests,
    String? notes,
    _isc.UuidValue? coordinatorUserId,
    String clientName,
    String? clientPhone,
  ) => caller.callServerEndpoint<_ipwrled8.EventDetail>(
    'eventos',
    'actualizar',
    {
      'eventId': eventId,
      'place': place,
      'guests': guests,
      'notes': notes,
      'coordinatorUserId': coordinatorUserId,
      'clientName': clientName,
      'clientPhone': clientPhone,
    },
  );

  /// Mueve el evento a otra etapa si el flujo lo permite (ver CLAUDE.md
  /// sección 5). Para marcarlo como Perdido se exige el motivo.
  _ida.Future<_ipwrled8.EventDetail> cambiarEtapa(
    _isc.UuidValue eventId,
    _iz7jucg9.EstadoEvento hacia,
    String? motivo,
  ) => caller.callServerEndpoint<_ipwrled8.EventDetail>(
    'eventos',
    'cambiarEtapa',
    {
      'eventId': eventId,
      'hacia': hacia,
      'motivo': motivo,
    },
  );
}

/// Tipos de evento del planeador. Todo el equipo los lee; solo el admin los
/// agrega, renombra, ordena o desactiva. El tenant sale de la sesión.
/// {@category Endpoint}
class EndpointTiposEvento extends _isc.EndpointRef {
  EndpointTiposEvento(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tiposEvento';

  /// Todos, activos e inactivos, en su orden.
  _ida.Future<List<_ijd8uknz.EventType>> listar() =>
      caller.callServerEndpoint<List<_ijd8uknz.EventType>>(
        'tiposEvento',
        'listar',
        {},
      );

  _ida.Future<_ijd8uknz.EventType> crear(String nombre) =>
      caller.callServerEndpoint<_ijd8uknz.EventType>(
        'tiposEvento',
        'crear',
        {'nombre': nombre},
      );

  _ida.Future<_ijd8uknz.EventType> renombrar(
    _isc.UuidValue id,
    String nombre,
  ) => caller.callServerEndpoint<_ijd8uknz.EventType>(
    'tiposEvento',
    'renombrar',
    {
      'id': id,
      'nombre': nombre,
    },
  );

  _ida.Future<_ijd8uknz.EventType> cambiarColor(
    _isc.UuidValue id,
    String color,
  ) => caller.callServerEndpoint<_ijd8uknz.EventType>(
    'tiposEvento',
    'cambiarColor',
    {
      'id': id,
      'color': color,
    },
  );

  /// Desactivar no borra: los eventos que ya lo usan lo conservan.
  _ida.Future<_ijd8uknz.EventType> cambiarActivo(
    _isc.UuidValue id,
    bool activo,
  ) => caller.callServerEndpoint<_ijd8uknz.EventType>(
    'tiposEvento',
    'cambiarActivo',
    {
      'id': id,
      'activo': activo,
    },
  );

  /// Guarda el orden: [ids] debe traer todos los tipos del planeador.
  _ida.Future<List<_ijd8uknz.EventType>> ordenar(List<_isc.UuidValue> ids) =>
      caller.callServerEndpoint<List<_ijd8uknz.EventType>>(
        'tiposEvento',
        'ordenar',
        {'ids': ids},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_imeb8z4j.Greeting> hello(String name) =>
      caller.callServerEndpoint<_imeb8z4j.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Lista de invitados del evento para el panel.
/// {@category Endpoint}
class EndpointInvitados extends _isc.EndpointRef {
  EndpointInvitados(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'invitados';

  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
        'invitados',
        'listar',
        {'eventId': eventId},
      );

  /// Agrega varios invitados de una vez (uno solo, o una importación CSV).
  /// Si alguno es inválido o repetido no se guarda ninguno.
  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> agregar(
    _isc.UuidValue eventId,
    List<_i1wxf7fx.NuevoInvitado> invitados,
  ) => caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
    'invitados',
    'agregar',
    {
      'eventId': eventId,
      'invitados': invitados,
    },
  );

  /// Encola la invitación por WhatsApp para quienes tienen teléfono, no
  /// pidieron BAJA y aún no la reciben.
  _ida.Future<int> enviarInvitaciones(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<int>(
        'invitados',
        'enviarInvitaciones',
        {'eventId': eventId},
      );

  /// Edita un invitado: nombre, teléfono, lugares y mesa.
  _ida.Future<_iw2u6jcj.InvitadoInfo> actualizar(
    _isc.UuidValue guestId,
    String name,
    String? phone,
    int seats,
    String? tableLabel, [
    String? personalMessage,
  ]) => caller.callServerEndpoint<_iw2u6jcj.InvitadoInfo>(
    'invitados',
    'actualizar',
    {
      'guestId': guestId,
      'name': name,
      'phone': phone,
      'seats': seats,
      'tableLabel': tableLabel,
      'personalMessage': personalMessage,
    },
  );

  /// Recordatorio por WhatsApp a quienes no han respondido.
  _ida.Future<int> recordarPendientes(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<int>(
        'invitados',
        'recordarPendientes',
        {'eventId': eventId},
      );

  _ida.Future<void> eliminar(_isc.UuidValue guestId) =>
      caller.callServerEndpoint<void>(
        'invitados',
        'eliminar',
        {'guestId': guestId},
      );
}

/// Invitación pública: el invitado abre su link, ve el evento y responde.
/// {@category Endpoint}
class EndpointRsvp extends _isc.EndpointRef {
  EndpointRsvp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rsvp';

  _ida.Future<_i5s3d0o0.Invitacion> invitacion(String token) =>
      caller.callServerEndpoint<_i5s3d0o0.Invitacion>(
        'rsvp',
        'invitacion',
        {'token': token},
      );

  /// La página de la invitación avisa que el invitado la abrió (desde el
  /// navegador, no al generar la vista previa de WhatsApp): guarda la primera
  /// y la última vez y cuántas veces.
  _ida.Future<void> marcarAbierta(String token) =>
      caller.callServerEndpoint<void>(
        'rsvp',
        'marcarAbierta',
        {'token': token},
      );

  /// El invitado confirma (`asistira` con [personas] de 1 a sus lugares) o
  /// avisa que no podrá asistir. Escribe el mismo estado que el bot de WhatsApp.
  _ida.Future<_i5s3d0o0.Invitacion> responder(
    String token,
    bool asistira,
    int personas,
  ) => caller.callServerEndpoint<_i5s3d0o0.Invitacion>(
    'rsvp',
    'responder',
    {
      'token': token,
      'asistira': asistira,
      'personas': personas,
    },
  );
}

/// Check-in con QR en la puerta (CLAUDE.md sección 9).
/// {@category Endpoint}
class EndpointCheckin extends _isc.EndpointRef {
  EndpointCheckin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'checkin';

  /// Lista para descargar antes del evento y validar sin señal.
  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> lista(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
        'checkin',
        'lista',
        {'eventId': eventId},
      );

  _ida.Future<_ijyu0cfg.ResultadoCheckin> registrar(
    _isc.UuidValue eventId,
    String token,
    int personas,
  ) => caller.callServerEndpoint<_ijyu0cfg.ResultadoCheckin>(
    'checkin',
    'registrar',
    {
      'eventId': eventId,
      'token': token,
      'personas': personas,
    },
  );
}

/// {@category Endpoint}
class EndpointMesas extends _isc.EndpointRef {
  EndpointMesas(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mesas';

  _ida.Future<List<_icpx3cfv.MesaEvento>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_icpx3cfv.MesaEvento>>(
        'mesas',
        'listar',
        {'eventId': eventId},
      );

  _ida.Future<List<_idi6009p.CambioMapa>> historial(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_idi6009p.CambioMapa>>(
        'mesas',
        'historial',
        {'eventId': eventId},
      );

  _ida.Future<_icpx3cfv.MesaEvento> guardar(
    _isc.UuidValue eventId,
    _isc.UuidValue id,
    String label,
    int capacity,
    double x,
    double y, {
    String? shape,
    double? width,
    double? height,
  }) => caller.callServerEndpoint<_icpx3cfv.MesaEvento>(
    'mesas',
    'guardar',
    {
      'eventId': eventId,
      'id': id,
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
      'width': width,
      'height': height,
    },
  );

  _ida.Future<void> asignar(
    _isc.UuidValue eventId,
    _isc.UuidValue guestId,
    _isc.UuidValue? mesaId,
  ) => caller.callServerEndpoint<void>(
    'mesas',
    'asignar',
    {
      'eventId': eventId,
      'guestId': guestId,
      'mesaId': mesaId,
    },
  );

  _ida.Future<List<_i7dbxsfy.ElementoMapa>> elementos(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_i7dbxsfy.ElementoMapa>>(
        'mesas',
        'elementos',
        {'eventId': eventId},
      );

  _ida.Future<void> guardarElemento(
    _isc.UuidValue eventId,
    _isc.UuidValue id,
    String shape,
    String label,
    double x,
    double y,
    double width,
    double height,
  ) => caller.callServerEndpoint<void>(
    'mesas',
    'guardarElemento',
    {
      'eventId': eventId,
      'id': id,
      'shape': shape,
      'label': label,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
    },
  );

  _ida.Future<void> eliminarElemento(
    _isc.UuidValue eventId,
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<void>(
    'mesas',
    'eliminarElemento',
    {
      'eventId': eventId,
      'id': id,
    },
  );

  _ida.Future<void> eliminar(
    _isc.UuidValue eventId,
    _isc.UuidValue mesaId,
  ) => caller.callServerEndpoint<void>(
    'mesas',
    'eliminar',
    {
      'eventId': eventId,
      'mesaId': mesaId,
    },
  );
}

/// Línea de tiempo de un evento: lo que le pasó a él y a sus cotizaciones,
/// pagos, propuestas e invitados, con quién y cuándo (CLAUDE.md principio 5).
/// Los montos de pagos solo los ve el admin.
/// {@category Endpoint}
class EndpointHistorial extends _isc.EndpointRef {
  EndpointHistorial(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'historial';

  _ida.Future<List<_i7xxv0u7.MovimientoHistorial>> delEvento(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_i7xxv0u7.MovimientoHistorial>>(
    'historial',
    'delEvento',
    {'eventId': eventId},
  );
}

/// Inventario de mobiliario (CLAUDE.md sección 9). Solo el admin.
/// {@category Endpoint}
class EndpointInventario extends _isc.EndpointRef {
  EndpointInventario(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'inventario';

  /// Artículos activos con su disponibilidad en [fecha].
  _ida.Future<List<_ibaykli1.DisponibilidadArticulo>> listar(DateTime fecha) =>
      caller.callServerEndpoint<List<_ibaykli1.DisponibilidadArticulo>>(
        'inventario',
        'listar',
        {'fecha': fecha},
      );

  /// Lo que sale y regresa en un evento: sus reservas con el nombre del
  /// artículo.
  _ida.Future<List<_i6jhe3v8.CargaArticulo>> listaDeCarga(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_i6jhe3v8.CargaArticulo>>(
    'inventario',
    'listaDeCarga',
    {'eventId': eventId},
  );

  /// Registra una renta externa para cubrir un faltante: se suma a los costos
  /// del evento (CLAUDE.md sección 9). [totalCost] va en centavos, sin IVA.
  _ida.Future<_icbd0v55.EventCost> rentarFuera(
    _isc.UuidValue eventId,
    _isc.UuidValue itemId,
    int quantity,
    int totalCost,
    String? vendorName,
  ) => caller.callServerEndpoint<_icbd0v55.EventCost>(
    'inventario',
    'rentarFuera',
    {
      'eventId': eventId,
      'itemId': itemId,
      'quantity': quantity,
      'totalCost': totalCost,
      'vendorName': vendorName,
    },
  );

  /// Crea (sin [itemId]) o edita un artículo.
  _ida.Future<_i9ksm3q3.InventoryItem> guardar(
    _isc.UuidValue? itemId,
    String name,
    String? category,
    int total,
    int cost,
    int inMaintenance,
    bool active, [
    String? photoUrl,
  ]) => caller.callServerEndpoint<_i9ksm3q3.InventoryItem>(
    'inventario',
    'guardar',
    {
      'itemId': itemId,
      'name': name,
      'category': category,
      'total': total,
      'cost': cost,
      'inMaintenance': inMaintenance,
      'active': active,
      'photoUrl': photoUrl,
    },
  );
}

/// Módulos del portal por evento (P10). El coordinador solo toca los suyos.
/// {@category Endpoint}
class EndpointModulos extends _isc.EndpointRef {
  EndpointModulos(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'modulos';

  /// Los seis módulos del evento; los que no tienen fila vienen activos y sin
  /// fecha de cierre.
  _ida.Future<List<_iomqz97e.EventModule>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_iomqz97e.EventModule>>(
        'modulos',
        'listar',
        {'eventId': eventId},
      );

  _ida.Future<List<_iomqz97e.EventModule>> guardar(
    _isc.UuidValue eventId,
    _ii15cooo.ModuloPortal module,
    bool active,
    DateTime? closesAt,
  ) => caller.callServerEndpoint<List<_iomqz97e.EventModule>>(
    'modulos',
    'guardar',
    {
      'eventId': eventId,
      'module': module,
      'active': active,
      'closesAt': closesAt,
    },
  );
}

/// La campana del panel: los avisos de quien hace la petición.
/// {@category Endpoint}
class EndpointNotificaciones extends _isc.EndpointRef {
  EndpointNotificaciones(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notificaciones';

  /// Las más recientes primero.
  _ida.Future<List<_ihsjtg7s.Notificacion>> listar() =>
      caller.callServerEndpoint<List<_ihsjtg7s.Notificacion>>(
        'notificaciones',
        'listar',
        {},
      );

  /// Cuántas no ha leído (el número de la campana).
  _ida.Future<int> noLeidas() => caller.callServerEndpoint<int>(
    'notificaciones',
    'noLeidas',
    {},
  );

  _ida.Future<void> marcarLeida(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'notificaciones',
        'marcarLeida',
        {'id': id},
      );

  _ida.Future<void> marcarTodas() => caller.callServerEndpoint<void>(
    'notificaciones',
    'marcarTodas',
    {},
  );
}

/// Plan de pagos de un evento (P7, ver CLAUDE.md sección 8). Es información
/// financiera: solo el admin la ve y la edita.
/// {@category Endpoint}
class EndpointPagos extends _isc.EndpointRef {
  EndpointPagos(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pagos';

  _ida.Future<_ivh9d8o5.ResumenPagos> resumen(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<_ivh9d8o5.ResumenPagos>(
        'pagos',
        'resumen',
        {'eventId': eventId},
      );

  _ida.Future<_ivh9d8o5.ResumenPagos> agregar(
    _isc.UuidValue eventId,
    String concept,
    int amount,
    DateTime dueDate,
  ) => caller.callServerEndpoint<_ivh9d8o5.ResumenPagos>(
    'pagos',
    'agregar',
    {
      'eventId': eventId,
      'concept': concept,
      'amount': amount,
      'dueDate': dueDate,
    },
  );

  /// Crea el plan de pagos con la plantilla del planeador (P23) sobre el total
  /// de la última cotización aceptada o enviada. Solo si el evento aún no
  /// tiene pagos, para no duplicar.
  _ida.Future<_ivh9d8o5.ResumenPagos> generarPlanBase(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<_ivh9d8o5.ResumenPagos>(
        'pagos',
        'generarPlanBase',
        {'eventId': eventId},
      );

  /// Recordatorio de pago por WhatsApp al cliente. Solo para pagos pendientes.
  _ida.Future<void> enviarRecordatorio(_isc.UuidValue paymentId) =>
      caller.callServerEndpoint<void>(
        'pagos',
        'enviarRecordatorio',
        {'paymentId': paymentId},
      );

  /// Registra que el cliente pagó. Por defecto, hoy.
  _ida.Future<_ivh9d8o5.ResumenPagos> registrarPago(
    _isc.UuidValue paymentId,
    String method,
    DateTime? paidAt,
  ) => caller.callServerEndpoint<_ivh9d8o5.ResumenPagos>(
    'pagos',
    'registrarPago',
    {
      'paymentId': paymentId,
      'method': method,
      'paidAt': paidAt,
    },
  );

  /// Quita un pago que aún no se ha cobrado (un pagado no se borra).
  _ida.Future<_ivh9d8o5.ResumenPagos> eliminar(_isc.UuidValue paymentId) =>
      caller.callServerEndpoint<_ivh9d8o5.ResumenPagos>(
        'pagos',
        'eliminar',
        {'paymentId': paymentId},
      );
}

/// Portal del cliente final: entra con el link que comparte el planeador,
/// sin cuenta ni contraseña (ver CLAUDE.md secciones 1, regla 6, y 13).
/// El tenant y el evento salen del token, nunca de los parámetros. El
/// cliente nunca ve costos.
/// {@category Endpoint}
class EndpointPortal extends _isc.EndpointRef {
  EndpointPortal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'portal';

  /// Su evento, la marca del planeador y la cotización vigente.
  _ida.Future<_ij5lvfnk.PortalEvent> miEvento(String token) =>
      caller.callServerEndpoint<_ij5lvfnk.PortalEvent>(
        'portal',
        'miEvento',
        {'token': token},
      );

  /// El cliente abrió sus avisos: quedan como leídos.
  _ida.Future<void> marcarAvisosLeidos(String token) =>
      caller.callServerEndpoint<void>(
        'portal',
        'marcarAvisosLeidos',
        {'token': token},
      );

  /// El cliente confirma su cita o pide reagendarla. El planeador lo ve en su
  /// agenda y decide.
  _ida.Future<_ifj1yi38.PortalCita> responderCita(
    String token,
    _isc.UuidValue appointmentId,
    bool confirma,
  ) => caller.callServerEndpoint<_ifj1yi38.PortalCita>(
    'portal',
    'responderCita',
    {
      'token': token,
      'appointmentId': appointmentId,
      'confirma': confirma,
    },
  );

  /// El formulario de cotización de su evento, solo con lo activo y sin
  /// costos.
  _ida.Future<_ikqwps2d.FormularioCompleto> formulario(String token) =>
      caller.callServerEndpoint<_ikqwps2d.FormularioCompleto>(
        'portal',
        'formulario',
        {'token': token},
      );

  /// El cliente envía su cotización como propuesta; queda pendiente de que el
  /// planeador la apruebe. Reemplaza a la propuesta pendiente anterior.
  _ida.Future<_isih54d8.PortalCambio> enviarCambio(
    String token,
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_isih54d8.PortalCambio>(
    'portal',
    'enviarCambio',
    {
      'token': token,
      'request': request,
    },
  );

  _ida.Future<_iitd8g9z.FotoPorSubir> prepararFotoInspiracion(
    String token,
    String nombre,
    int bytes,
  ) => caller.callServerEndpoint<_iitd8g9z.FotoPorSubir>(
    'portal',
    'prepararFotoInspiracion',
    {
      'token': token,
      'nombre': nombre,
      'bytes': bytes,
    },
  );

  _ida.Future<String> confirmarFotoInspiracion(
    String token,
    String path,
  ) => caller.callServerEndpoint<String>(
    'portal',
    'confirmarFotoInspiracion',
    {
      'token': token,
      'path': path,
    },
  );

  _ida.Future<_izyhwv98.ExtraEvento> cambiarExtra(
    String token,
    _isc.UuidValue id,
    int revision,
    _i06lfpci.EstadoExtra accion,
    String servicio,
    String detalle,
    int? presupuesto, {
    List<String>? fotos,
  }) => caller.callServerEndpoint<_izyhwv98.ExtraEvento>(
    'portal',
    'cambiarExtra',
    {
      'token': token,
      'id': id,
      'revision': revision,
      'accion': accion,
      'servicio': servicio,
      'detalle': detalle,
      'presupuesto': presupuesto,
      'fotos': fotos,
    },
  );

  /// Precio en vivo mientras el cliente arma su cotización.
  _ida.Future<_i50v1oq7.QuoteResult> calcular(
    String token,
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_i50v1oq7.QuoteResult>(
    'portal',
    'calcular',
    {
      'token': token,
      'request': request,
    },
  );

  /// El cliente acepta la cotización que le enviaron.
  _ida.Future<_iphg37d0.QuoteDetail> aceptar(
    String token,
    _isc.UuidValue quoteId,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'portal',
    'aceptar',
    {
      'token': token,
      'quoteId': quoteId,
    },
  );

  /// El cliente rechaza la cotización que le enviaron.
  _ida.Future<_iphg37d0.QuoteDetail> rechazar(
    String token,
    _isc.UuidValue quoteId,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'portal',
    'rechazar',
    {
      'token': token,
      'quoteId': quoteId,
    },
  );

  /// Los invitados que el cliente cargó, con el link de cada invitación.
  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> invitados(String token) =>
      caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
        'portal',
        'invitados',
        {'token': token},
      );

  /// El cliente carga invitados (uno o una lista importada). Si alguno es
  /// inválido no se guarda ninguno.
  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> agregarInvitados(
    String token,
    List<_i1wxf7fx.NuevoInvitado> nuevos,
  ) => caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
    'portal',
    'agregarInvitados',
    {
      'token': token,
      'nuevos': nuevos,
    },
  );

  _ida.Future<List<_idi6009p.CambioMapa>> historialMesas(String token) =>
      caller.callServerEndpoint<List<_idi6009p.CambioMapa>>(
        'portal',
        'historialMesas',
        {'token': token},
      );

  _ida.Future<List<_icpx3cfv.MesaEvento>> mesas(String token) =>
      caller.callServerEndpoint<List<_icpx3cfv.MesaEvento>>(
        'portal',
        'mesas',
        {'token': token},
      );

  _ida.Future<_icpx3cfv.MesaEvento> guardarMesa(
    String token,
    _isc.UuidValue id,
    String label,
    int capacity,
    double x,
    double y, {
    String? shape,
    double? width,
    double? height,
  }) => caller.callServerEndpoint<_icpx3cfv.MesaEvento>(
    'portal',
    'guardarMesa',
    {
      'token': token,
      'id': id,
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
      'width': width,
      'height': height,
    },
  );

  _ida.Future<void> eliminarMesa(
    String token,
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<void>(
    'portal',
    'eliminarMesa',
    {
      'token': token,
      'id': id,
    },
  );

  _ida.Future<List<_i7dbxsfy.ElementoMapa>> elementosMapa(String token) =>
      caller.callServerEndpoint<List<_i7dbxsfy.ElementoMapa>>(
        'portal',
        'elementosMapa',
        {'token': token},
      );

  _ida.Future<void> guardarElementoMapaPortal(
    String token,
    _isc.UuidValue id,
    String shape,
    String label,
    double x,
    double y,
    double width,
    double height,
  ) => caller.callServerEndpoint<void>(
    'portal',
    'guardarElementoMapaPortal',
    {
      'token': token,
      'id': id,
      'shape': shape,
      'label': label,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
    },
  );

  _ida.Future<void> eliminarElementoMapaPortal(
    String token,
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<void>(
    'portal',
    'eliminarElementoMapaPortal',
    {
      'token': token,
      'id': id,
    },
  );

  _ida.Future<void> asignarMesa(
    String token,
    _isc.UuidValue guestId,
    _isc.UuidValue? mesaId,
  ) => caller.callServerEndpoint<void>(
    'portal',
    'asignarMesa',
    {
      'token': token,
      'guestId': guestId,
      'mesaId': mesaId,
    },
  );

  /// Edita un invitado de su lista (lugares, mesa, teléfono, nombre).
  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> actualizarInvitado(
    String token,
    _isc.UuidValue guestId,
    String name,
    String? phone,
    int seats,
    String? tableLabel, [
    String? personalMessage,
  ]) => caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
    'portal',
    'actualizarInvitado',
    {
      'token': token,
      'guestId': guestId,
      'name': name,
      'phone': phone,
      'seats': seats,
      'tableLabel': tableLabel,
      'personalMessage': personalMessage,
    },
  );

  _ida.Future<List<_iw2u6jcj.InvitadoInfo>> eliminarInvitado(
    String token,
    _isc.UuidValue guestId,
  ) => caller.callServerEndpoint<List<_iw2u6jcj.InvitadoInfo>>(
    'portal',
    'eliminarInvitado',
    {
      'token': token,
      'guestId': guestId,
    },
  );

  /// Personaliza la invitación digital: mensaje, código de vestimenta y mesa
  /// de regalos (links http o https).
  _ida.Future<void> personalizarInvitacion(
    String token,
    String? message,
    String? dressCode,
    List<String> giftLinks,
  ) => caller.callServerEndpoint<void>(
    'portal',
    'personalizarInvitacion',
    {
      'token': token,
      'message': message,
      'dressCode': dressCode,
      'giftLinks': giftLinks,
    },
  );

  /// Manda por WhatsApp la invitación a quienes aún no la reciben.
  _ida.Future<int> enviarInvitaciones(String token) =>
      caller.callServerEndpoint<int>(
        'portal',
        'enviarInvitaciones',
        {'token': token},
      );

  /// Recuerda por WhatsApp a quienes no han respondido.
  _ida.Future<int> recordarPendientes(String token) =>
      caller.callServerEndpoint<int>(
        'portal',
        'recordarPendientes',
        {'token': token},
      );
}

/// Programa del día de un evento (módulo "Programa del día"). El coordinador
/// solo toca el de sus eventos.
/// {@category Endpoint}
class EndpointPrograma extends _isc.EndpointRef {
  EndpointPrograma(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'programa';

  _ida.Future<List<_ic40fkjw.ProgramItem>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_ic40fkjw.ProgramItem>>(
        'programa',
        'listar',
        {'eventId': eventId},
      );

  _ida.Future<List<_ic40fkjw.ProgramItem>> agregar(
    _isc.UuidValue eventId,
    int minuteOfDay,
    String title,
    String? notes,
  ) => caller.callServerEndpoint<List<_ic40fkjw.ProgramItem>>(
    'programa',
    'agregar',
    {
      'eventId': eventId,
      'minuteOfDay': minuteOfDay,
      'title': title,
      'notes': notes,
    },
  );

  _ida.Future<List<_ic40fkjw.ProgramItem>> eliminar(_isc.UuidValue itemId) =>
      caller.callServerEndpoint<List<_ic40fkjw.ProgramItem>>(
        'programa',
        'eliminar',
        {'itemId': itemId},
      );
}

/// Catálogo y plantillas de cotización (P13/P14, ver CLAUDE.md secciones 6 y
/// 8). El catálogo guarda las categorías, campos y productos del planeador una
/// sola vez; cada plantilla (por tipo de evento) elige qué toma de ahí y qué
/// va fijo. Las categorías y productos no se borran: se marcan inactivos,
/// porque pueden estar en cotizaciones ya enviadas (sección 11).
/// {@category Endpoint}
class EndpointFormularios extends _isc.EndpointRef {
  EndpointFormularios(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'formularios';

  _ida.Future<List<_ihat2iqi.QuoteForm>> listar() =>
      caller.callServerEndpoint<List<_ihat2iqi.QuoteForm>>(
        'formularios',
        'listar',
        {},
      );

  _ida.Future<_ikqwps2d.FormularioCompleto> obtener(_isc.UuidValue formId) =>
      caller.callServerEndpoint<_ikqwps2d.FormularioCompleto>(
        'formularios',
        'obtener',
        {'formId': formId},
      );

  /// Todo el catálogo, con lo inactivo, para editarlo.
  _ida.Future<List<_iw8e8doo.CategoriaCompleta>> catalogo() =>
      caller.callServerEndpoint<List<_iw8e8doo.CategoriaCompleta>>(
        'formularios',
        'catalogo',
        {},
      );

  /// Qué toma la plantilla del catálogo y qué va fijo.
  _ida.Future<List<_i63czlip.SeleccionCampo>> seleccion(
    _isc.UuidValue formId,
  ) => caller.callServerEndpoint<List<_i63czlip.SeleccionCampo>>(
    'formularios',
    'seleccion',
    {'formId': formId},
  );

  /// Guarda lo que la plantilla toma del catálogo.
  _ida.Future<_ihat2iqi.QuoteForm> guardarSeleccion(
    _isc.UuidValue formId,
    List<_i63czlip.SeleccionCampo> items,
  ) => caller.callServerEndpoint<_ihat2iqi.QuoteForm>(
    'formularios',
    'guardarSeleccion',
    {
      'formId': formId,
      'items': items,
    },
  );

  _ida.Future<_ihat2iqi.QuoteForm> crear(
    String name,
    List<String> eventTypes,
  ) => caller.callServerEndpoint<_ihat2iqi.QuoteForm>(
    'formularios',
    'crear',
    {
      'name': name,
      'eventTypes': eventTypes,
    },
  );

  /// Cambia nombre, tipos de evento y configuración de invitados.
  _ida.Future<_ihat2iqi.QuoteForm> guardarFormulario(
    _ihat2iqi.QuoteForm datos,
  ) => caller.callServerEndpoint<_ihat2iqi.QuoteForm>(
    'formularios',
    'guardarFormulario',
    {'datos': datos},
  );

  _ida.Future<_itkgaduk.QuoteCategory> guardarCategoria(
    _itkgaduk.QuoteCategory datos,
  ) => caller.callServerEndpoint<_itkgaduk.QuoteCategory>(
    'formularios',
    'guardarCategoria',
    {'datos': datos},
  );

  _ida.Future<_it2jvazc.QuoteField> guardarCampo(_it2jvazc.QuoteField datos) =>
      caller.callServerEndpoint<_it2jvazc.QuoteField>(
        'formularios',
        'guardarCampo',
        {'datos': datos},
      );

  /// Solo se borra un campo sin opciones; con opciones hay que desactivarlas.
  _ida.Future<void> eliminarCampo(_isc.UuidValue fieldId) =>
      caller.callServerEndpoint<void>(
        'formularios',
        'eliminarCampo',
        {'fieldId': fieldId},
      );

  _ida.Future<_ixkppfl2.QuoteOption> guardarOpcion(
    _ixkppfl2.QuoteOption datos,
  ) => caller.callServerEndpoint<_ixkppfl2.QuoteOption>(
    'formularios',
    'guardarOpcion',
    {'datos': datos},
  );
}

/// Cotizaciones desde el panel del planeador. Requiere sesión del equipo; el
/// tenant sale de la sesión. Los coordinadores solo operan sus eventos
/// asignados y no ven costos (ver CLAUDE.md sección 4).
/// {@category Endpoint}
class EndpointQuote extends _isc.EndpointRef {
  EndpointQuote(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quote';

  /// Precio en vivo, sin guardar nada. Con [QuoteCalculationRequest.eventId]
  /// usa lo que el planeador armó para ese evento.
  _ida.Future<_i50v1oq7.QuoteResult> calcular(
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_i50v1oq7.QuoteResult>(
    'quote',
    'calcular',
    {'request': request},
  );

  /// Qué se cotiza en el evento: lo armado para él o su plantilla.
  _ida.Future<_inl596qi.CotizacionDelEvento> armadoDelEvento(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_inl596qi.CotizacionDelEvento>(
    'quote',
    'armadoDelEvento',
    {'eventId': eventId},
  );

  /// Productos activos del catálogo para armar la cotización del evento.
  /// Sin costos; sin precios si el usuario no ve dinero.
  _ida.Future<List<_iw8e8doo.CategoriaCompleta>> catalogoDelEvento(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_iw8e8doo.CategoriaCompleta>>(
    'quote',
    'catalogoDelEvento',
    {'eventId': eventId},
  );

  /// Guarda lo que se cotiza en este evento (productos, fijos y precios
  /// especiales). Las cotizaciones ya enviadas no cambian: aplica a la
  /// siguiente versión y a lo que el cliente arme en su portal.
  _ida.Future<_inl596qi.CotizacionDelEvento> guardarArmadoDelEvento(
    _isc.UuidValue eventId,
    List<_i63czlip.SeleccionCampo> items,
  ) => caller.callServerEndpoint<_inl596qi.CotizacionDelEvento>(
    'quote',
    'guardarArmadoDelEvento',
    {
      'eventId': eventId,
      'items': items,
    },
  );

  /// Rango de invitados de la cotización de este evento (el cliente elige
  /// dentro de él). Manda sobre el de la plantilla.
  _ida.Future<_inl596qi.CotizacionDelEvento> guardarInvitadosDelEvento(
    _isc.UuidValue eventId,
    int minimo,
    int maximo,
  ) => caller.callServerEndpoint<_inl596qi.CotizacionDelEvento>(
    'quote',
    'guardarInvitadosDelEvento',
    {
      'eventId': eventId,
      'minimo': minimo,
      'maximo': maximo,
    },
  );

  /// Plantillas que se pueden importar a un evento (solo nombre y tipos).
  _ida.Future<List<_ihat2iqi.QuoteForm>> plantillasDelEvento(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<List<_ihat2iqi.QuoteForm>>(
    'quote',
    'plantillasDelEvento',
    {'eventId': eventId},
  );

  /// Copia al evento lo que trae una plantilla (productos y fijos) y toma
  /// de ella el rango de invitados. Reemplaza lo armado antes; después se
  /// edita libremente sin tocar la plantilla.
  _ida.Future<_inl596qi.CotizacionDelEvento> importarPlantilla(
    _isc.UuidValue eventId,
    _isc.UuidValue formId,
  ) => caller.callServerEndpoint<_inl596qi.CotizacionDelEvento>(
    'quote',
    'importarPlantilla',
    {
      'eventId': eventId,
      'formId': formId,
    },
  );

  /// Vuelve a usar la plantilla del tipo de evento (descarta lo armado).
  _ida.Future<_inl596qi.CotizacionDelEvento> usarPlantilla(
    _isc.UuidValue eventId,
  ) => caller.callServerEndpoint<_inl596qi.CotizacionDelEvento>(
    'quote',
    'usarPlantilla',
    {'eventId': eventId},
  );

  /// Todas las versiones de cotización del evento, la más reciente primero.
  _ida.Future<List<_iphg37d0.QuoteDetail>> delEvento(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_iphg37d0.QuoteDetail>>(
        'quote',
        'delEvento',
        {'eventId': eventId},
      );

  /// Nueva versión en borrador a partir de la última cotización del evento,
  /// con líneas libres o descuentos del planeador (el motor los suma antes del
  /// IVA). Los ajustes reemplazan a los de la versión anterior. Se envía con
  /// `enviar`, como cualquier borrador.
  _ida.Future<_iphg37d0.QuoteDetail> crearVersionConAjustes(
    _isc.UuidValue eventId,
    List<_i9n0droq.QuoteResultAdjustment> ajustes,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'crearVersionConAjustes',
    {
      'eventId': eventId,
      'ajustes': ajustes,
    },
  );

  /// Guarda una nueva versión en borrador para el evento.
  _ida.Future<_iphg37d0.QuoteDetail> crear(
    _isc.UuidValue eventId,
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'crear',
    {
      'eventId': eventId,
      'request': request,
    },
  );

  /// `borrador → enviada`, congelando precios.
  _ida.Future<_iphg37d0.QuoteDetail> enviar(_isc.UuidValue quoteId) =>
      caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
        'quote',
        'enviar',
        {'quoteId': quoteId},
      );

  /// Avisa al cliente por WhatsApp que su cotización está lista, con un link
  /// nuevo a su portal (el anterior deja de servir). La cotización debe estar
  /// enviada o aceptada y el cliente tener teléfono.
  _ida.Future<void> enviarPorWhatsApp(_isc.UuidValue quoteId) =>
      caller.callServerEndpoint<void>(
        'quote',
        'enviarPorWhatsApp',
        {'quoteId': quoteId},
      );

  /// `enviada → aceptada`, cuando el cliente acepta fuera del portal.
  _ida.Future<_iphg37d0.QuoteDetail> aceptar(_isc.UuidValue quoteId) =>
      caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
        'quote',
        'aceptar',
        {'quoteId': quoteId},
      );

  /// `enviada → rechazada`.
  _ida.Future<_iphg37d0.QuoteDetail> rechazar(_isc.UuidValue quoteId) =>
      caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
        'quote',
        'rechazar',
        {'quoteId': quoteId},
      );

  /// Renueva la vigencia de una cotización vencida o rechazada.
  _ida.Future<_iphg37d0.QuoteDetail> reabrir(_isc.UuidValue quoteId) =>
      caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
        'quote',
        'reabrir',
        {'quoteId': quoteId},
      );
}

/// Reglas de precio del planeador: recargos por día o temporada, descuentos
/// con vigencia y mínimos de compra (CLAUDE.md sección 6). Solo el admin.
/// {@category Endpoint}
class EndpointReglas extends _isc.EndpointRef {
  EndpointReglas(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reglas';

  _ida.Future<List<_icrvlqkw.PricingRule>> listar() =>
      caller.callServerEndpoint<List<_icrvlqkw.PricingRule>>(
        'reglas',
        'listar',
        {},
      );

  /// Crea (sin id) o edita una regla. El tenant sale de la sesión.
  _ida.Future<_icrvlqkw.PricingRule> guardar(_icrvlqkw.PricingRule regla) =>
      caller.callServerEndpoint<_icrvlqkw.PricingRule>(
        'reglas',
        'guardar',
        {'regla': regla},
      );
}

/// Registro público de prospectos (A4 / W4). No exige sesión: el planeador
/// sale del subdominio del link y todo se limita a lo que un prospecto puede
/// hacer (ver CLAUDE.md sección 10).
/// {@category Endpoint}
class EndpointRegistro extends _isc.EndpointRef {
  EndpointRegistro(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'registro';

  /// Marca del planeador para pintar la pantalla de registro.
  _ida.Future<_ii5lx59t.RegistroInfo> marca(String tenant) =>
      caller.callServerEndpoint<_ii5lx59t.RegistroInfo>(
        'registro',
        'marca',
        {'tenant': tenant},
      );

  /// Categorías con sus opciones activas (nombre y fotos) para la página
  /// pública. Nunca expone precios, costos ni opciones inactivas.
  _ida.Future<List<_i3j7p347.CategoriaPublica>> categorias(String tenant) =>
      caller.callServerEndpoint<List<_i3j7p347.CategoriaPublica>>(
        'registro',
        'categorias',
        {'tenant': tenant},
      );

  /// ¿El planeador cerró ese día en su agenda? Solo informa.
  _ida.Future<bool> fechaOcupada(
    String tenant,
    DateTime fecha,
  ) => caller.callServerEndpoint<bool>(
    'registro',
    'fechaOcupada',
    {
      'tenant': tenant,
      'fecha': fecha,
    },
  );

  /// Días ocupados de un rango para el calendario público (W3): solo los que
  /// el planeador cerró a mano en su agenda. Solo fechas: nunca notas ni datos
  /// de los eventos.
  _ida.Future<List<DateTime>> fechasOcupadas(
    String tenant,
    DateTime desde,
    DateTime hasta,
  ) => caller.callServerEndpoint<List<DateTime>>(
    'registro',
    'fechasOcupadas',
    {
      'tenant': tenant,
      'desde': desde,
      'hasta': hasta,
    },
  );

  /// Textos, contacto y preguntas frecuentes de la página web (W1, W5).
  _ida.Future<_i5e8a2mb.SitioPublico> sitio(String tenant) =>
      caller.callServerEndpoint<_i5e8a2mb.SitioPublico>(
        'registro',
        'sitio',
        {'tenant': tenant},
      );

  /// "Mi evento" (W6): si el número es de un cliente con evento vigente, le
  /// manda por WhatsApp un link nuevo a su portal (el anterior deja de
  /// servir). Siempre responde lo mismo para no revelar quién es cliente.
  _ida.Future<void> enviarLinkDelPortal(
    String tenant,
    String phone,
  ) => caller.callServerEndpoint<void>(
    'registro',
    'enviarLinkDelPortal',
    {
      'tenant': tenant,
      'phone': phone,
    },
  );

  /// Crea cliente y evento en Prospecto y devuelve el link de su portal.
  _ida.Future<_i2fgo7ie.PortalLink> registrar(
    String tenant,
    _ipa1d5xx.RegistroProspecto datos,
  ) => caller.callServerEndpoint<_i2fgo7ie.PortalLink>(
    'registro',
    'registrar',
    {
      'tenant': tenant,
      'datos': datos,
    },
  );
}

/// Costos y rentabilidad por evento. Es información financiera: solo el admin
/// (CLAUDE.md secciones 4 y 9).
/// {@category Endpoint}
class EndpointRentabilidad extends _isc.EndpointRef {
  EndpointRentabilidad(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rentabilidad';

  /// Una fila por evento con cotización aceptada, el más reciente primero.
  _ida.Future<List<_is6ryc1g.RentabilidadEvento>> reporte() =>
      caller.callServerEndpoint<List<_is6ryc1g.RentabilidadEvento>>(
        'rentabilidad',
        'reporte',
        {},
      );

  /// Ingreso y costo estimado por categoría, sumando la versión aceptada más
  /// reciente de cada evento. Los costos reales no se reparten por categoría.
  _ida.Future<List<_i5qax756.RentabilidadCategoria>> porCategoria() =>
      caller.callServerEndpoint<List<_i5qax756.RentabilidadCategoria>>(
        'rentabilidad',
        'porCategoria',
        {},
      );

  _ida.Future<_i1uerzec.CostosEvento> costos(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<_i1uerzec.CostosEvento>(
        'rentabilidad',
        'costos',
        {'eventId': eventId},
      );

  _ida.Future<_i1uerzec.CostosEvento> agregarCosto(
    _isc.UuidValue eventId,
    String? vendorName,
    String concept,
    String? category,
    int amount,
  ) => caller.callServerEndpoint<_i1uerzec.CostosEvento>(
    'rentabilidad',
    'agregarCosto',
    {
      'eventId': eventId,
      'vendorName': vendorName,
      'concept': concept,
      'category': category,
      'amount': amount,
    },
  );

  _ida.Future<_i1uerzec.CostosEvento> marcarCostoPagado(
    _isc.UuidValue costId,
    bool paid,
  ) => caller.callServerEndpoint<_i1uerzec.CostosEvento>(
    'rentabilidad',
    'marcarCostoPagado',
    {
      'costId': costId,
      'paid': paid,
    },
  );

  _ida.Future<_i1uerzec.CostosEvento> eliminarCosto(_isc.UuidValue costId) =>
      caller.callServerEndpoint<_i1uerzec.CostosEvento>(
        'rentabilidad',
        'eliminarCosto',
        {'costId': costId},
      );
}

/// Resumen del tablero del planeador.
/// {@category Endpoint}
class EndpointTablero extends _isc.EndpointRef {
  EndpointTablero(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tablero';

  /// Indicadores y próximos eventos del tenant de la sesión. El coordinador
  /// solo cuenta sus eventos asignados y no recibe montos.
  _ida.Future<_ixkxqf6p.TableroResumen> resumen() =>
      caller.callServerEndpoint<_ixkxqf6p.TableroResumen>(
        'tablero',
        'resumen',
        {},
      );
}

/// Checklist de pendientes de un evento (módulo "Checklist", ver CLAUDE.md
/// sección 7). El coordinador solo opera los de sus eventos.
/// {@category Endpoint}
class EndpointTareas extends _isc.EndpointRef {
  EndpointTareas(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tareas';

  _ida.Future<List<_icjhlcs3.EventTask>> listar(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<List<_icjhlcs3.EventTask>>(
        'tareas',
        'listar',
        {'eventId': eventId},
      );

  _ida.Future<_icjhlcs3.EventTask> crear(
    _isc.UuidValue eventId,
    String title,
    DateTime? dueDate,
  ) => caller.callServerEndpoint<_icjhlcs3.EventTask>(
    'tareas',
    'crear',
    {
      'eventId': eventId,
      'title': title,
      'dueDate': dueDate,
    },
  );

  _ida.Future<_icjhlcs3.EventTask> marcar(
    _isc.UuidValue taskId,
    bool done,
  ) => caller.callServerEndpoint<_icjhlcs3.EventTask>(
    'tareas',
    'marcar',
    {
      'taskId': taskId,
      'done': done,
    },
  );

  _ida.Future<void> eliminar(_isc.UuidValue taskId) =>
      caller.callServerEndpoint<void>(
        'tareas',
        'eliminar',
        {'taskId': taskId},
      );
}

/// Ajustes del planeador. Solo el admin; el tenant sale de la sesión.
/// {@category Endpoint}
class EndpointAjustes extends _isc.EndpointRef {
  EndpointAjustes(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ajustes';

  _ida.Future<_iamme6s3.AjustesTenant> obtener() =>
      caller.callServerEndpoint<_iamme6s3.AjustesTenant>(
        'ajustes',
        'obtener',
        {},
      );

  _ida.Future<_iamme6s3.AjustesTenant> guardarTelefono(String? telefono) =>
      caller.callServerEndpoint<_iamme6s3.AjustesTenant>(
        'ajustes',
        'guardarTelefono',
        {'telefono': telefono},
      );

  _ida.Future<_iamme6s3.AjustesTenant> guardar(_iamme6s3.AjustesTenant a) =>
      caller.callServerEndpoint<_iamme6s3.AjustesTenant>(
        'ajustes',
        'guardar',
        {'a': a},
      );
}

/// Alta de planeadores. Solo el super admin de Aether; vive aparte de los
/// endpoints de tenant (ver CLAUDE.md sección 4).
/// {@category Endpoint}
class EndpointTenantAdmin extends _isc.EndpointRef {
  EndpointTenantAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tenantAdmin';

  /// Todos los planeadores, del más nuevo al más antiguo, con cuántos
  /// usuarios y eventos tiene cada uno.
  _ida.Future<List<_inb8gz3w.PlaneadorResumen>> listarPlaneadores() =>
      caller.callServerEndpoint<List<_inb8gz3w.PlaneadorResumen>>(
        'tenantAdmin',
        'listarPlaneadores',
        {},
      );

  /// El equipo de un planeador (activos, invitados y desactivados).
  _ida.Future<List<_ixtuw7mm.AppUser>> usuariosDe(_isc.UuidValue tenantId) =>
      caller.callServerEndpoint<List<_ixtuw7mm.AppUser>>(
        'tenantAdmin',
        'usuariosDe',
        {'tenantId': tenantId},
      );

  /// Invita a alguien al equipo de un planeador (admin o coordinador). Entra
  /// la primera vez con ese correo verificado.
  _ida.Future<_ixtuw7mm.AppUser> invitarUsuario(
    _isc.UuidValue tenantId,
    String email,
    String nombre,
    _i1fubttj.Role rol,
  ) => caller.callServerEndpoint<_ixtuw7mm.AppUser>(
    'tenantAdmin',
    'invitarUsuario',
    {
      'tenantId': tenantId,
      'email': email,
      'nombre': nombre,
      'rol': rol,
    },
  );

  /// Da o quita el acceso a un usuario de un planeador, sin borrar su
  /// historial. Nunca toca a otro super admin.
  _ida.Future<_ixtuw7mm.AppUser> cambiarAcceso(
    _isc.UuidValue appUserId,
    bool activo,
  ) => caller.callServerEndpoint<_ixtuw7mm.AppUser>(
    'tenantAdmin',
    'cambiarAcceso',
    {
      'appUserId': appUserId,
      'activo': activo,
    },
  );

  /// Crea un tenant y la invitación de su primer administrador.
  _ida.Future<_ivairilz.Tenant> crearTenant(
    String nombre,
    String subdominio,
    String emailAdmin,
    String nombreAdmin,
  ) => caller.callServerEndpoint<_ivairilz.Tenant>(
    'tenantAdmin',
    'crearTenant',
    {
      'nombre': nombre,
      'subdominio': subdominio,
      'emailAdmin': emailAdmin,
      'nombreAdmin': nombreAdmin,
    },
  );
}

/// Cuenta propia, invitaciones al equipo y links del portal.
/// {@category Endpoint}
class EndpointEquipo extends _isc.EndpointRef {
  EndpointEquipo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'equipo';

  /// El AppUser de la sesión. La primera llamada tras iniciar sesión vincula
  /// la cuenta con la invitación que tenga el mismo correo.
  _ida.Future<_ixtuw7mm.AppUser> yo() =>
      caller.callServerEndpoint<_ixtuw7mm.AppUser>(
        'equipo',
        'yo',
        {},
      );

  /// Invita a alguien al equipo del tenant. Solo el admin del planeador.
  _ida.Future<_ixtuw7mm.AppUser> invitar(
    String email,
    String nombre,
    _i1fubttj.Role rol,
  ) => caller.callServerEndpoint<_ixtuw7mm.AppUser>(
    'equipo',
    'invitar',
    {
      'email': email,
      'nombre': nombre,
      'rol': rol,
    },
  );

  /// El equipo del tenant (activos e inactivos). Solo el admin.
  _ida.Future<List<_ixtuw7mm.AppUser>> listar() =>
      caller.callServerEndpoint<List<_ixtuw7mm.AppUser>>(
        'equipo',
        'listar',
        {},
      );

  /// Cambia el rol de alguien del equipo (admin o coordinador). Un admin no
  /// puede cambiar su propio rol, para que el tenant nunca se quede sin admin.
  _ida.Future<_ixtuw7mm.AppUser> cambiarRol(
    _isc.UuidValue appUserId,
    _i1fubttj.Role rol,
  ) => caller.callServerEndpoint<_ixtuw7mm.AppUser>(
    'equipo',
    'cambiarRol',
    {
      'appUserId': appUserId,
      'rol': rol,
    },
  );

  /// Devuelve el acceso a alguien que se había desactivado.
  _ida.Future<_ixtuw7mm.AppUser> reactivar(_isc.UuidValue appUserId) =>
      caller.callServerEndpoint<_ixtuw7mm.AppUser>(
        'equipo',
        'reactivar',
        {'appUserId': appUserId},
      );

  /// Quita el acceso a alguien del equipo sin borrar su historial.
  _ida.Future<_ixtuw7mm.AppUser> desactivar(_isc.UuidValue appUserId) =>
      caller.callServerEndpoint<_ixtuw7mm.AppUser>(
        'equipo',
        'desactivar',
        {'appUserId': appUserId},
      );

  /// Lo que puede hacer un usuario (no admin) del equipo: secciones, tipos de
  /// evento, alcance, dinero y acciones. Solo el admin.
  _ida.Future<_ixtuw7mm.AppUser> cambiarPermisos(
    _isc.UuidValue appUserId,
    _i110zp00.PermisosUsuario permisos,
  ) => caller.callServerEndpoint<_ixtuw7mm.AppUser>(
    'equipo',
    'cambiarPermisos',
    {
      'appUserId': appUserId,
      'permisos': permisos,
    },
  );

  /// Genera el link del portal del cliente para compartirlo por WhatsApp.
  /// Generar uno nuevo invalida el anterior.
  _ida.Future<_i2fgo7ie.PortalLink> generarLinkPortal(_isc.UuidValue eventId) =>
      caller.callServerEndpoint<_i2fgo7ie.PortalLink>(
        'equipo',
        'generarLinkPortal',
        {'eventId': eventId},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    citas = EndpointCitas(this);
    diasCerrados = EndpointDiasCerrados(this);
    avisos = EndpointAvisos(this);
    fotos = EndpointFotos(this);
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    marca = EndpointMarca(this);
    cambios = EndpointCambios(this);
    clientes = EndpointClientes(this);
    dev = EndpointDev(this);
    eventos = EndpointEventos(this);
    tiposEvento = EndpointTiposEvento(this);
    greeting = EndpointGreeting(this);
    invitados = EndpointInvitados(this);
    rsvp = EndpointRsvp(this);
    checkin = EndpointCheckin(this);
    mesas = EndpointMesas(this);
    historial = EndpointHistorial(this);
    inventario = EndpointInventario(this);
    modulos = EndpointModulos(this);
    notificaciones = EndpointNotificaciones(this);
    pagos = EndpointPagos(this);
    portal = EndpointPortal(this);
    programa = EndpointPrograma(this);
    formularios = EndpointFormularios(this);
    quote = EndpointQuote(this);
    reglas = EndpointReglas(this);
    registro = EndpointRegistro(this);
    rentabilidad = EndpointRentabilidad(this);
    tablero = EndpointTablero(this);
    tareas = EndpointTareas(this);
    ajustes = EndpointAjustes(this);
    tenantAdmin = EndpointTenantAdmin(this);
    equipo = EndpointEquipo(this);
    modules = Modules(this);
  }

  late final EndpointCitas citas;

  late final EndpointDiasCerrados diasCerrados;

  late final EndpointAvisos avisos;

  late final EndpointFotos fotos;

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointMarca marca;

  late final EndpointCambios cambios;

  late final EndpointClientes clientes;

  late final EndpointDev dev;

  late final EndpointEventos eventos;

  late final EndpointTiposEvento tiposEvento;

  late final EndpointGreeting greeting;

  late final EndpointInvitados invitados;

  late final EndpointRsvp rsvp;

  late final EndpointCheckin checkin;

  late final EndpointMesas mesas;

  late final EndpointHistorial historial;

  late final EndpointInventario inventario;

  late final EndpointModulos modulos;

  late final EndpointNotificaciones notificaciones;

  late final EndpointPagos pagos;

  late final EndpointPortal portal;

  late final EndpointPrograma programa;

  late final EndpointFormularios formularios;

  late final EndpointQuote quote;

  late final EndpointReglas reglas;

  late final EndpointRegistro registro;

  late final EndpointRentabilidad rentabilidad;

  late final EndpointTablero tablero;

  late final EndpointTareas tareas;

  late final EndpointAjustes ajustes;

  late final EndpointTenantAdmin tenantAdmin;

  late final EndpointEquipo equipo;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'citas': citas,
    'diasCerrados': diasCerrados,
    'avisos': avisos,
    'fotos': fotos,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'jwtRefresh': jwtRefresh,
    'marca': marca,
    'cambios': cambios,
    'clientes': clientes,
    'dev': dev,
    'eventos': eventos,
    'tiposEvento': tiposEvento,
    'greeting': greeting,
    'invitados': invitados,
    'rsvp': rsvp,
    'checkin': checkin,
    'mesas': mesas,
    'historial': historial,
    'inventario': inventario,
    'modulos': modulos,
    'notificaciones': notificaciones,
    'pagos': pagos,
    'portal': portal,
    'programa': programa,
    'formularios': formularios,
    'quote': quote,
    'reglas': reglas,
    'registro': registro,
    'rentabilidad': rentabilidad,
    'tablero': tablero,
    'tareas': tareas,
    'ajustes': ajustes,
    'tenantAdmin': tenantAdmin,
    'equipo': equipo,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
