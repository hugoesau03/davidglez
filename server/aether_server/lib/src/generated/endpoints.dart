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
import 'package:aether_server/src/generated/agenda/estado_cita.dart'
    as _in79lzaf;
import 'package:aether_server/src/generated/agenda/tipo_cita.dart' as _i5vtzjqw;
import 'package:aether_server/src/generated/branding/marca_tenant.dart'
    as _is4psour;
import 'package:aether_server/src/generated/events/estado_evento.dart'
    as _id1ioi0p;
import 'package:aether_server/src/generated/events/nuevo_evento.dart'
    as _il48ax7r;
import 'package:aether_server/src/generated/future_calls.dart' as _igph86m4;
import 'package:aether_server/src/generated/guests/nuevo_invitado.dart'
    as _it44btv3;
import 'package:aether_server/src/generated/modulos/modulo_portal.dart'
    as _i0znrgz2;
import 'package:aether_server/src/generated/quoting/pricing_rule.dart'
    as _i6ry6aim;
import 'package:aether_server/src/generated/quoting/quote_calculation_request.dart'
    as _itjv174v;
import 'package:aether_server/src/generated/quoting/quote_category.dart'
    as _i0vjfqts;
import 'package:aether_server/src/generated/quoting/quote_field.dart'
    as _i2are886;
import 'package:aether_server/src/generated/quoting/quote_form.dart'
    as _i3hv0ip0;
import 'package:aether_server/src/generated/quoting/quote_option.dart'
    as _izx40fma;
import 'package:aether_server/src/generated/quoting/quote_result_adjustment.dart'
    as _ik7fwjnb;
import 'package:aether_server/src/generated/registro/registro_prospecto.dart'
    as _igi34755;
import 'package:aether_server/src/generated/tenants/ajustes_tenant.dart'
    as _ismx7nf2;
import 'package:aether_server/src/generated/users/role.dart' as _itrtqemb;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../agenda/citas_endpoint.dart' as _iz10jkdg;
import '../announcements/avisos_endpoint.dart' as _ijte99fn;
import '../auth/auth_endpoints.dart' as _iv2b7hcx;
import '../branding/marca_endpoint.dart' as _ihdpdos9;
import '../cambios/cambios_endpoint.dart' as _im3fm1ta;
import '../clients/clientes_endpoint.dart' as _i51p46jk;
import '../dev/dev_endpoint.dart' as _ifx9z153;
import '../events/eventos_endpoint.dart' as _i2ft9i3g;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../guests/invitados_endpoint.dart' as _iwlefjkk;
import '../historial/historial_endpoint.dart' as _iqar2xqd;
import '../inventory/inventario_endpoint.dart' as _ifrk7ecz;
import '../modulos/modulos_endpoint.dart' as _iytdy7ca;
import '../pagos/pagos_endpoint.dart' as _iydou7lv;
import '../portal/portal_endpoint.dart' as _iten501y;
import '../programa/programa_endpoint.dart' as _izih3kk2;
import '../quoting/formularios_endpoint.dart' as _ijd8igof;
import '../quoting/quote_endpoint.dart' as _iekrs4o0;
import '../quoting/reglas_endpoint.dart' as _iaqmea7d;
import '../registro/registro_endpoint.dart' as _it88tjyb;
import '../rentabilidad/rentabilidad_endpoint.dart' as _itajiy33;
import '../tablero/tablero_endpoint.dart' as _isvp2l6f;
import '../tasks/tareas_endpoint.dart' as _i17jotd2;
import '../tenants/ajustes_endpoint.dart' as _i0hene3j;
import '../tenants/tenant_admin_endpoint.dart' as _i5h0u35m;
import '../users/equipo_endpoint.dart' as _iuli17l9;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'citas': _iz10jkdg.CitasEndpoint()
        ..initialize(
          server,
          'citas',
          null,
        ),
      'avisos': _ijte99fn.AvisosEndpoint()
        ..initialize(
          server,
          'avisos',
          null,
        ),
      'emailIdp': _iv2b7hcx.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _iv2b7hcx.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'jwtRefresh': _iv2b7hcx.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'marca': _ihdpdos9.MarcaEndpoint()
        ..initialize(
          server,
          'marca',
          null,
        ),
      'cambios': _im3fm1ta.CambiosEndpoint()
        ..initialize(
          server,
          'cambios',
          null,
        ),
      'clientes': _i51p46jk.ClientesEndpoint()
        ..initialize(
          server,
          'clientes',
          null,
        ),
      'dev': _ifx9z153.DevEndpoint()
        ..initialize(
          server,
          'dev',
          null,
        ),
      'eventos': _i2ft9i3g.EventosEndpoint()
        ..initialize(
          server,
          'eventos',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'invitados': _iwlefjkk.InvitadosEndpoint()
        ..initialize(
          server,
          'invitados',
          null,
        ),
      'rsvp': _iwlefjkk.RsvpEndpoint()
        ..initialize(
          server,
          'rsvp',
          null,
        ),
      'checkin': _iwlefjkk.CheckinEndpoint()
        ..initialize(
          server,
          'checkin',
          null,
        ),
      'historial': _iqar2xqd.HistorialEndpoint()
        ..initialize(
          server,
          'historial',
          null,
        ),
      'inventario': _ifrk7ecz.InventarioEndpoint()
        ..initialize(
          server,
          'inventario',
          null,
        ),
      'modulos': _iytdy7ca.ModulosEndpoint()
        ..initialize(
          server,
          'modulos',
          null,
        ),
      'pagos': _iydou7lv.PagosEndpoint()
        ..initialize(
          server,
          'pagos',
          null,
        ),
      'portal': _iten501y.PortalEndpoint()
        ..initialize(
          server,
          'portal',
          null,
        ),
      'programa': _izih3kk2.ProgramaEndpoint()
        ..initialize(
          server,
          'programa',
          null,
        ),
      'formularios': _ijd8igof.FormulariosEndpoint()
        ..initialize(
          server,
          'formularios',
          null,
        ),
      'quote': _iekrs4o0.QuoteEndpoint()
        ..initialize(
          server,
          'quote',
          null,
        ),
      'reglas': _iaqmea7d.ReglasEndpoint()
        ..initialize(
          server,
          'reglas',
          null,
        ),
      'registro': _it88tjyb.RegistroEndpoint()
        ..initialize(
          server,
          'registro',
          null,
        ),
      'rentabilidad': _itajiy33.RentabilidadEndpoint()
        ..initialize(
          server,
          'rentabilidad',
          null,
        ),
      'tablero': _isvp2l6f.TableroEndpoint()
        ..initialize(
          server,
          'tablero',
          null,
        ),
      'tareas': _i17jotd2.TareasEndpoint()
        ..initialize(
          server,
          'tareas',
          null,
        ),
      'ajustes': _i0hene3j.AjustesEndpoint()
        ..initialize(
          server,
          'ajustes',
          null,
        ),
      'tenantAdmin': _i5h0u35m.TenantAdminEndpoint()
        ..initialize(
          server,
          'tenantAdmin',
          null,
        ),
      'equipo': _iuli17l9.EquipoEndpoint()
        ..initialize(
          server,
          'equipo',
          null,
        ),
    };
    connectors['citas'] = _is.EndpointConnector(
      name: 'citas',
      endpoint: endpoints['citas']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'desde': _is.ParameterDescription(
              name: 'desde',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'hasta': _is.ParameterDescription(
              name: 'hasta',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['citas'] as _iz10jkdg.CitasEndpoint).listar(
                session,
                params['desde'],
                params['hasta'],
              ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_i5vtzjqw.TipoCita>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'startsAt': _is.ParameterDescription(
              name: 'startsAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'durationMinutes': _is.ParameterDescription(
              name: 'durationMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'place': _is.ParameterDescription(
              name: 'place',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'responsibleUserId': _is.ParameterDescription(
              name: 'responsibleUserId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['citas'] as _iz10jkdg.CitasEndpoint).crear(
                session,
                params['type'],
                params['title'],
                params['startsAt'],
                params['durationMinutes'],
                params['place'],
                params['eventId'],
                params['responsibleUserId'],
              ),
        ),
        'reagendar': _is.MethodConnector(
          name: 'reagendar',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'startsAt': _is.ParameterDescription(
              name: 'startsAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'durationMinutes': _is.ParameterDescription(
              name: 'durationMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'place': _is.ParameterDescription(
              name: 'place',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['citas'] as _iz10jkdg.CitasEndpoint).reagendar(
                    session,
                    params['appointmentId'],
                    params['startsAt'],
                    params['durationMinutes'],
                    params['place'],
                  ),
        ),
        'reenviarConfirmacion': _is.MethodConnector(
          name: 'reenviarConfirmacion',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['citas'] as _iz10jkdg.CitasEndpoint)
                  .reenviarConfirmacion(
                    session,
                    params['appointmentId'],
                  ),
        ),
        'cambiarEstado': _is.MethodConnector(
          name: 'cambiarEstado',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_in79lzaf.EstadoCita>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['citas'] as _iz10jkdg.CitasEndpoint).cambiarEstado(
                    session,
                    params['appointmentId'],
                    params['status'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['citas'] as _iz10jkdg.CitasEndpoint).eliminar(
                    session,
                    params['appointmentId'],
                  ),
        ),
      },
    );
    connectors['avisos'] = _is.EndpointConnector(
      name: 'avisos',
      endpoint: endpoints['avisos']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['avisos'] as _ijte99fn.AvisosEndpoint).listar(
                    session,
                    params['eventId'],
                  ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['avisos'] as _ijte99fn.AvisosEndpoint).crear(
                    session,
                    params['eventId'],
                    params['title'],
                    params['body'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'announcementId': _is.ParameterDescription(
              name: 'announcementId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['avisos'] as _ijte99fn.AvisosEndpoint).eliminar(
                    session,
                    params['announcementId'],
                  ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iv2b7hcx.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['googleIdp'] = _is.EndpointConnector(
      name: 'googleIdp',
      endpoint: endpoints['googleIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'idToken': _is.ParameterDescription(
              name: 'idToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accessToken': _is.ParameterDescription(
              name: 'accessToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['googleIdp'] as _iv2b7hcx.GoogleIdpEndpoint).login(
                    session,
                    idToken: params['idToken'],
                    accessToken: params['accessToken'],
                  ),
        ),
        'loginWithCode': _is.MethodConnector(
          name: 'loginWithCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'codeVerifier': _is.ParameterDescription(
              name: 'codeVerifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'redirectUri': _is.ParameterDescription(
              name: 'redirectUri',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _iv2b7hcx.GoogleIdpEndpoint)
                  .loginWithCode(
                    session,
                    code: params['code'],
                    codeVerifier: params['codeVerifier'],
                    redirectUri: params['redirectUri'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['googleIdp'] as _iv2b7hcx.GoogleIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _iv2b7hcx.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['marca'] = _is.EndpointConnector(
      name: 'marca',
      endpoint: endpoints['marca']!,
      methodConnectors: {
        'obtener': _is.MethodConnector(
          name: 'obtener',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['marca'] as _ihdpdos9.MarcaEndpoint)
                  .obtener(session),
        ),
        'guardar': _is.MethodConnector(
          name: 'guardar',
          params: {
            'marca': _is.ParameterDescription(
              name: 'marca',
              type: _is.getType<_is4psour.MarcaTenant>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marca'] as _ihdpdos9.MarcaEndpoint).guardar(
                    session,
                    params['marca'],
                  ),
        ),
      },
    );
    connectors['cambios'] = _is.EndpointConnector(
      name: 'cambios',
      endpoint: endpoints['cambios']!,
      methodConnectors: {
        'pendientes': _is.MethodConnector(
          name: 'pendientes',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cambios'] as _im3fm1ta.CambiosEndpoint)
                  .pendientes(
                    session,
                    params['eventId'],
                  ),
        ),
        'aprobar': _is.MethodConnector(
          name: 'aprobar',
          params: {
            'changeId': _is.ParameterDescription(
              name: 'changeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cambios'] as _im3fm1ta.CambiosEndpoint).aprobar(
                    session,
                    params['changeId'],
                  ),
        ),
        'rechazar': _is.MethodConnector(
          name: 'rechazar',
          params: {
            'changeId': _is.ParameterDescription(
              name: 'changeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cambios'] as _im3fm1ta.CambiosEndpoint).rechazar(
                    session,
                    params['changeId'],
                  ),
        ),
      },
    );
    connectors['clientes'] = _is.EndpointConnector(
      name: 'clientes',
      endpoint: endpoints['clientes']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'busqueda': _is.ParameterDescription(
              name: 'busqueda',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['clientes'] as _i51p46jk.ClientesEndpoint).listar(
                    session,
                    params['busqueda'],
                  ),
        ),
      },
    );
    connectors['dev'] = _is.EndpointConnector(
      name: 'dev',
      endpoint: endpoints['dev']!,
      methodConnectors: {
        'entrarComoDemo': _is.MethodConnector(
          name: 'entrarComoDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dev'] as _ifx9z153.DevEndpoint)
                  .entrarComoDemo(session),
        ),
        'entrarComoClienteDemo': _is.MethodConnector(
          name: 'entrarComoClienteDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dev'] as _ifx9z153.DevEndpoint)
                  .entrarComoClienteDemo(session),
        ),
      },
    );
    connectors['eventos'] = _is.EndpointConnector(
      name: 'eventos',
      endpoint: endpoints['eventos']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eventos'] as _i2ft9i3g.EventosEndpoint)
                  .listar(session),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_il48ax7r.NuevoEvento>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['eventos'] as _i2ft9i3g.EventosEndpoint).crear(
                    session,
                    params['datos'],
                  ),
        ),
        'detalle': _is.MethodConnector(
          name: 'detalle',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['eventos'] as _i2ft9i3g.EventosEndpoint).detalle(
                    session,
                    params['eventId'],
                  ),
        ),
        'actualizar': _is.MethodConnector(
          name: 'actualizar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'place': _is.ParameterDescription(
              name: 'place',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'guests': _is.ParameterDescription(
              name: 'guests',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'coordinatorUserId': _is.ParameterDescription(
              name: 'coordinatorUserId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'clientName': _is.ParameterDescription(
              name: 'clientName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'clientPhone': _is.ParameterDescription(
              name: 'clientPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eventos'] as _i2ft9i3g.EventosEndpoint)
                  .actualizar(
                    session,
                    params['eventId'],
                    params['place'],
                    params['guests'],
                    params['notes'],
                    params['coordinatorUserId'],
                    params['clientName'],
                    params['clientPhone'],
                  ),
        ),
        'cambiarEtapa': _is.MethodConnector(
          name: 'cambiarEtapa',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'hacia': _is.ParameterDescription(
              name: 'hacia',
              type: _is.getType<_id1ioi0p.EstadoEvento>(),
              nullable: false,
            ),
            'motivo': _is.ParameterDescription(
              name: 'motivo',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['eventos'] as _i2ft9i3g.EventosEndpoint)
                  .cambiarEtapa(
                    session,
                    params['eventId'],
                    params['hacia'],
                    params['motivo'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['invitados'] = _is.EndpointConnector(
      name: 'invitados',
      endpoint: endpoints['invitados']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .listar(
                    session,
                    params['eventId'],
                  ),
        ),
        'agregar': _is.MethodConnector(
          name: 'agregar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'invitados': _is.ParameterDescription(
              name: 'invitados',
              type: _is.getType<List<_it44btv3.NuevoInvitado>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .agregar(
                    session,
                    params['eventId'],
                    params['invitados'],
                  ),
        ),
        'enviarInvitaciones': _is.MethodConnector(
          name: 'enviarInvitaciones',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .enviarInvitaciones(
                    session,
                    params['eventId'],
                  ),
        ),
        'actualizar': _is.MethodConnector(
          name: 'actualizar',
          params: {
            'guestId': _is.ParameterDescription(
              name: 'guestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'seats': _is.ParameterDescription(
              name: 'seats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tableLabel': _is.ParameterDescription(
              name: 'tableLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .actualizar(
                    session,
                    params['guestId'],
                    params['name'],
                    params['phone'],
                    params['seats'],
                    params['tableLabel'],
                  ),
        ),
        'recordarPendientes': _is.MethodConnector(
          name: 'recordarPendientes',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .recordarPendientes(
                    session,
                    params['eventId'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'guestId': _is.ParameterDescription(
              name: 'guestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitados'] as _iwlefjkk.InvitadosEndpoint)
                  .eliminar(
                    session,
                    params['guestId'],
                  ),
        ),
      },
    );
    connectors['rsvp'] = _is.EndpointConnector(
      name: 'rsvp',
      endpoint: endpoints['rsvp']!,
      methodConnectors: {
        'invitacion': _is.MethodConnector(
          name: 'invitacion',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rsvp'] as _iwlefjkk.RsvpEndpoint).invitacion(
                    session,
                    params['token'],
                  ),
        ),
        'responder': _is.MethodConnector(
          name: 'responder',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'asistira': _is.ParameterDescription(
              name: 'asistira',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'personas': _is.ParameterDescription(
              name: 'personas',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rsvp'] as _iwlefjkk.RsvpEndpoint).responder(
                    session,
                    params['token'],
                    params['asistira'],
                    params['personas'],
                  ),
        ),
      },
    );
    connectors['checkin'] = _is.EndpointConnector(
      name: 'checkin',
      endpoint: endpoints['checkin']!,
      methodConnectors: {
        'lista': _is.MethodConnector(
          name: 'lista',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['checkin'] as _iwlefjkk.CheckinEndpoint).lista(
                    session,
                    params['eventId'],
                  ),
        ),
        'registrar': _is.MethodConnector(
          name: 'registrar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'personas': _is.ParameterDescription(
              name: 'personas',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['checkin'] as _iwlefjkk.CheckinEndpoint).registrar(
                    session,
                    params['eventId'],
                    params['token'],
                    params['personas'],
                  ),
        ),
      },
    );
    connectors['historial'] = _is.EndpointConnector(
      name: 'historial',
      endpoint: endpoints['historial']!,
      methodConnectors: {
        'delEvento': _is.MethodConnector(
          name: 'delEvento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['historial'] as _iqar2xqd.HistorialEndpoint)
                  .delEvento(
                    session,
                    params['eventId'],
                  ),
        ),
      },
    );
    connectors['inventario'] = _is.EndpointConnector(
      name: 'inventario',
      endpoint: endpoints['inventario']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'fecha': _is.ParameterDescription(
              name: 'fecha',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inventario'] as _ifrk7ecz.InventarioEndpoint)
                      .listar(
                        session,
                        params['fecha'],
                      ),
        ),
        'listaDeCarga': _is.MethodConnector(
          name: 'listaDeCarga',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inventario'] as _ifrk7ecz.InventarioEndpoint)
                      .listaDeCarga(
                        session,
                        params['eventId'],
                      ),
        ),
        'rentarFuera': _is.MethodConnector(
          name: 'rentarFuera',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'itemId': _is.ParameterDescription(
              name: 'itemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'totalCost': _is.ParameterDescription(
              name: 'totalCost',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vendorName': _is.ParameterDescription(
              name: 'vendorName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inventario'] as _ifrk7ecz.InventarioEndpoint)
                      .rentarFuera(
                        session,
                        params['eventId'],
                        params['itemId'],
                        params['quantity'],
                        params['totalCost'],
                        params['vendorName'],
                      ),
        ),
        'guardar': _is.MethodConnector(
          name: 'guardar',
          params: {
            'itemId': _is.ParameterDescription(
              name: 'itemId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'total': _is.ParameterDescription(
              name: 'total',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cost': _is.ParameterDescription(
              name: 'cost',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'inMaintenance': _is.ParameterDescription(
              name: 'inMaintenance',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'active': _is.ParameterDescription(
              name: 'active',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inventario'] as _ifrk7ecz.InventarioEndpoint)
                      .guardar(
                        session,
                        params['itemId'],
                        params['name'],
                        params['category'],
                        params['total'],
                        params['cost'],
                        params['inMaintenance'],
                        params['active'],
                      ),
        ),
      },
    );
    connectors['modulos'] = _is.EndpointConnector(
      name: 'modulos',
      endpoint: endpoints['modulos']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['modulos'] as _iytdy7ca.ModulosEndpoint).listar(
                    session,
                    params['eventId'],
                  ),
        ),
        'guardar': _is.MethodConnector(
          name: 'guardar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'module': _is.ParameterDescription(
              name: 'module',
              type: _is.getType<_i0znrgz2.ModuloPortal>(),
              nullable: false,
            ),
            'active': _is.ParameterDescription(
              name: 'active',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'closesAt': _is.ParameterDescription(
              name: 'closesAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['modulos'] as _iytdy7ca.ModulosEndpoint).guardar(
                    session,
                    params['eventId'],
                    params['module'],
                    params['active'],
                    params['closesAt'],
                  ),
        ),
      },
    );
    connectors['pagos'] = _is.EndpointConnector(
      name: 'pagos',
      endpoint: endpoints['pagos']!,
      methodConnectors: {
        'resumen': _is.MethodConnector(
          name: 'resumen',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pagos'] as _iydou7lv.PagosEndpoint).resumen(
                    session,
                    params['eventId'],
                  ),
        ),
        'agregar': _is.MethodConnector(
          name: 'agregar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'concept': _is.ParameterDescription(
              name: 'concept',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'dueDate': _is.ParameterDescription(
              name: 'dueDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pagos'] as _iydou7lv.PagosEndpoint).agregar(
                    session,
                    params['eventId'],
                    params['concept'],
                    params['amount'],
                    params['dueDate'],
                  ),
        ),
        'generarPlanBase': _is.MethodConnector(
          name: 'generarPlanBase',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pagos'] as _iydou7lv.PagosEndpoint)
                  .generarPlanBase(
                    session,
                    params['eventId'],
                  ),
        ),
        'enviarRecordatorio': _is.MethodConnector(
          name: 'enviarRecordatorio',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pagos'] as _iydou7lv.PagosEndpoint)
                  .enviarRecordatorio(
                    session,
                    params['paymentId'],
                  ),
        ),
        'registrarPago': _is.MethodConnector(
          name: 'registrarPago',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'method': _is.ParameterDescription(
              name: 'method',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'paidAt': _is.ParameterDescription(
              name: 'paidAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pagos'] as _iydou7lv.PagosEndpoint).registrarPago(
                    session,
                    params['paymentId'],
                    params['method'],
                    params['paidAt'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'paymentId': _is.ParameterDescription(
              name: 'paymentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['pagos'] as _iydou7lv.PagosEndpoint).eliminar(
                    session,
                    params['paymentId'],
                  ),
        ),
      },
    );
    connectors['portal'] = _is.EndpointConnector(
      name: 'portal',
      endpoint: endpoints['portal']!,
      methodConnectors: {
        'miEvento': _is.MethodConnector(
          name: 'miEvento',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).miEvento(
                    session,
                    params['token'],
                  ),
        ),
        'marcarAvisosLeidos': _is.MethodConnector(
          name: 'marcarAvisosLeidos',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .marcarAvisosLeidos(
                    session,
                    params['token'],
                  ),
        ),
        'responderCita': _is.MethodConnector(
          name: 'responderCita',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'appointmentId': _is.ParameterDescription(
              name: 'appointmentId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'confirma': _is.ParameterDescription(
              name: 'confirma',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .responderCita(
                    session,
                    params['token'],
                    params['appointmentId'],
                    params['confirma'],
                  ),
        ),
        'formulario': _is.MethodConnector(
          name: 'formulario',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).formulario(
                    session,
                    params['token'],
                  ),
        ),
        'enviarCambio': _is.MethodConnector(
          name: 'enviarCambio',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .enviarCambio(
                    session,
                    params['token'],
                    params['request'],
                  ),
        ),
        'calcular': _is.MethodConnector(
          name: 'calcular',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).calcular(
                    session,
                    params['token'],
                    params['request'],
                  ),
        ),
        'aceptar': _is.MethodConnector(
          name: 'aceptar',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).aceptar(
                    session,
                    params['token'],
                    params['quoteId'],
                  ),
        ),
        'rechazar': _is.MethodConnector(
          name: 'rechazar',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).rechazar(
                    session,
                    params['token'],
                    params['quoteId'],
                  ),
        ),
        'invitados': _is.MethodConnector(
          name: 'invitados',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).invitados(
                    session,
                    params['token'],
                  ),
        ),
        'agregarInvitados': _is.MethodConnector(
          name: 'agregarInvitados',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nuevos': _is.ParameterDescription(
              name: 'nuevos',
              type: _is.getType<List<_it44btv3.NuevoInvitado>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .agregarInvitados(
                    session,
                    params['token'],
                    params['nuevos'],
                  ),
        ),
        'actualizarInvitado': _is.MethodConnector(
          name: 'actualizarInvitado',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'guestId': _is.ParameterDescription(
              name: 'guestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'seats': _is.ParameterDescription(
              name: 'seats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tableLabel': _is.ParameterDescription(
              name: 'tableLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .actualizarInvitado(
                    session,
                    params['token'],
                    params['guestId'],
                    params['name'],
                    params['phone'],
                    params['seats'],
                    params['tableLabel'],
                  ),
        ),
        'eliminarInvitado': _is.MethodConnector(
          name: 'eliminarInvitado',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'guestId': _is.ParameterDescription(
              name: 'guestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .eliminarInvitado(
                    session,
                    params['token'],
                    params['guestId'],
                  ),
        ),
        'personalizarInvitacion': _is.MethodConnector(
          name: 'personalizarInvitacion',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'dressCode': _is.ParameterDescription(
              name: 'dressCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'giftLinks': _is.ParameterDescription(
              name: 'giftLinks',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .personalizarInvitacion(
                    session,
                    params['token'],
                    params['message'],
                    params['dressCode'],
                    params['giftLinks'],
                  ),
        ),
        'enviarInvitaciones': _is.MethodConnector(
          name: 'enviarInvitaciones',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .enviarInvitaciones(
                    session,
                    params['token'],
                  ),
        ),
        'recordarPendientes': _is.MethodConnector(
          name: 'recordarPendientes',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .recordarPendientes(
                    session,
                    params['token'],
                  ),
        ),
      },
    );
    connectors['programa'] = _is.EndpointConnector(
      name: 'programa',
      endpoint: endpoints['programa']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['programa'] as _izih3kk2.ProgramaEndpoint).listar(
                    session,
                    params['eventId'],
                  ),
        ),
        'agregar': _is.MethodConnector(
          name: 'agregar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'minuteOfDay': _is.ParameterDescription(
              name: 'minuteOfDay',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['programa'] as _izih3kk2.ProgramaEndpoint).agregar(
                    session,
                    params['eventId'],
                    params['minuteOfDay'],
                    params['title'],
                    params['notes'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'itemId': _is.ParameterDescription(
              name: 'itemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['programa'] as _izih3kk2.ProgramaEndpoint)
                  .eliminar(
                    session,
                    params['itemId'],
                  ),
        ),
      },
    );
    connectors['formularios'] = _is.EndpointConnector(
      name: 'formularios',
      endpoint: endpoints['formularios']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .listar(session),
        ),
        'obtener': _is.MethodConnector(
          name: 'obtener',
          params: {
            'formId': _is.ParameterDescription(
              name: 'formId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .obtener(
                        session,
                        params['formId'],
                      ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventTypes': _is.ParameterDescription(
              name: 'eventTypes',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .crear(
                        session,
                        params['name'],
                        params['eventTypes'],
                      ),
        ),
        'guardarFormulario': _is.MethodConnector(
          name: 'guardarFormulario',
          params: {
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_i3hv0ip0.QuoteForm>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .guardarFormulario(
                        session,
                        params['datos'],
                      ),
        ),
        'guardarCategoria': _is.MethodConnector(
          name: 'guardarCategoria',
          params: {
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_i0vjfqts.QuoteCategory>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .guardarCategoria(
                        session,
                        params['datos'],
                      ),
        ),
        'guardarCampo': _is.MethodConnector(
          name: 'guardarCampo',
          params: {
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_i2are886.QuoteField>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .guardarCampo(
                        session,
                        params['datos'],
                      ),
        ),
        'eliminarCampo': _is.MethodConnector(
          name: 'eliminarCampo',
          params: {
            'fieldId': _is.ParameterDescription(
              name: 'fieldId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .eliminarCampo(
                        session,
                        params['fieldId'],
                      ),
        ),
        'guardarOpcion': _is.MethodConnector(
          name: 'guardarOpcion',
          params: {
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_izx40fma.QuoteOption>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .guardarOpcion(
                        session,
                        params['datos'],
                      ),
        ),
      },
    );
    connectors['quote'] = _is.EndpointConnector(
      name: 'quote',
      endpoint: endpoints['quote']!,
      methodConnectors: {
        'calcular': _is.MethodConnector(
          name: 'calcular',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).calcular(
                    session,
                    params['request'],
                  ),
        ),
        'delEvento': _is.MethodConnector(
          name: 'delEvento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).delEvento(
                    session,
                    params['eventId'],
                  ),
        ),
        'crearVersionConAjustes': _is.MethodConnector(
          name: 'crearVersionConAjustes',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'ajustes': _is.ParameterDescription(
              name: 'ajustes',
              type: _is.getType<List<_ik7fwjnb.QuoteResultAdjustment>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .crearVersionConAjustes(
                    session,
                    params['eventId'],
                    params['ajustes'],
                  ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).crear(
                session,
                params['eventId'],
                params['request'],
              ),
        ),
        'enviar': _is.MethodConnector(
          name: 'enviar',
          params: {
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).enviar(
                session,
                params['quoteId'],
              ),
        ),
        'enviarPorWhatsApp': _is.MethodConnector(
          name: 'enviarPorWhatsApp',
          params: {
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .enviarPorWhatsApp(
                    session,
                    params['quoteId'],
                  ),
        ),
        'aceptar': _is.MethodConnector(
          name: 'aceptar',
          params: {
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).aceptar(
                    session,
                    params['quoteId'],
                  ),
        ),
        'rechazar': _is.MethodConnector(
          name: 'rechazar',
          params: {
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).rechazar(
                    session,
                    params['quoteId'],
                  ),
        ),
      },
    );
    connectors['reglas'] = _is.EndpointConnector(
      name: 'reglas',
      endpoint: endpoints['reglas']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reglas'] as _iaqmea7d.ReglasEndpoint)
                  .listar(session),
        ),
        'guardar': _is.MethodConnector(
          name: 'guardar',
          params: {
            'regla': _is.ParameterDescription(
              name: 'regla',
              type: _is.getType<_i6ry6aim.PricingRule>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reglas'] as _iaqmea7d.ReglasEndpoint).guardar(
                    session,
                    params['regla'],
                  ),
        ),
      },
    );
    connectors['registro'] = _is.EndpointConnector(
      name: 'registro',
      endpoint: endpoints['registro']!,
      methodConnectors: {
        'marca': _is.MethodConnector(
          name: 'marca',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registro'] as _it88tjyb.RegistroEndpoint).marca(
                    session,
                    params['tenant'],
                  ),
        ),
        'categorias': _is.MethodConnector(
          name: 'categorias',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['registro'] as _it88tjyb.RegistroEndpoint)
                  .categorias(
                    session,
                    params['tenant'],
                  ),
        ),
        'fechaOcupada': _is.MethodConnector(
          name: 'fechaOcupada',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fecha': _is.ParameterDescription(
              name: 'fecha',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['registro'] as _it88tjyb.RegistroEndpoint)
                  .fechaOcupada(
                    session,
                    params['tenant'],
                    params['fecha'],
                  ),
        ),
        'fechasOcupadas': _is.MethodConnector(
          name: 'fechasOcupadas',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'desde': _is.ParameterDescription(
              name: 'desde',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'hasta': _is.ParameterDescription(
              name: 'hasta',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['registro'] as _it88tjyb.RegistroEndpoint)
                  .fechasOcupadas(
                    session,
                    params['tenant'],
                    params['desde'],
                    params['hasta'],
                  ),
        ),
        'sitio': _is.MethodConnector(
          name: 'sitio',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['registro'] as _it88tjyb.RegistroEndpoint).sitio(
                    session,
                    params['tenant'],
                  ),
        ),
        'enviarLinkDelPortal': _is.MethodConnector(
          name: 'enviarLinkDelPortal',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['registro'] as _it88tjyb.RegistroEndpoint)
                  .enviarLinkDelPortal(
                    session,
                    params['tenant'],
                    params['phone'],
                  ),
        ),
        'registrar': _is.MethodConnector(
          name: 'registrar',
          params: {
            'tenant': _is.ParameterDescription(
              name: 'tenant',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'datos': _is.ParameterDescription(
              name: 'datos',
              type: _is.getType<_igi34755.RegistroProspecto>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['registro'] as _it88tjyb.RegistroEndpoint)
                  .registrar(
                    session,
                    params['tenant'],
                    params['datos'],
                  ),
        ),
      },
    );
    connectors['rentabilidad'] = _is.EndpointConnector(
      name: 'rentabilidad',
      endpoint: endpoints['rentabilidad']!,
      methodConnectors: {
        'reporte': _is.MethodConnector(
          name: 'reporte',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .reporte(session),
        ),
        'porCategoria': _is.MethodConnector(
          name: 'porCategoria',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .porCategoria(session),
        ),
        'costos': _is.MethodConnector(
          name: 'costos',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .costos(
                        session,
                        params['eventId'],
                      ),
        ),
        'agregarCosto': _is.MethodConnector(
          name: 'agregarCosto',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'vendorName': _is.ParameterDescription(
              name: 'vendorName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'concept': _is.ParameterDescription(
              name: 'concept',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .agregarCosto(
                        session,
                        params['eventId'],
                        params['vendorName'],
                        params['concept'],
                        params['category'],
                        params['amount'],
                      ),
        ),
        'marcarCostoPagado': _is.MethodConnector(
          name: 'marcarCostoPagado',
          params: {
            'costId': _is.ParameterDescription(
              name: 'costId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'paid': _is.ParameterDescription(
              name: 'paid',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .marcarCostoPagado(
                        session,
                        params['costId'],
                        params['paid'],
                      ),
        ),
        'eliminarCosto': _is.MethodConnector(
          name: 'eliminarCosto',
          params: {
            'costId': _is.ParameterDescription(
              name: 'costId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rentabilidad'] as _itajiy33.RentabilidadEndpoint)
                      .eliminarCosto(
                        session,
                        params['costId'],
                      ),
        ),
      },
    );
    connectors['tablero'] = _is.EndpointConnector(
      name: 'tablero',
      endpoint: endpoints['tablero']!,
      methodConnectors: {
        'resumen': _is.MethodConnector(
          name: 'resumen',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tablero'] as _isvp2l6f.TableroEndpoint)
                  .resumen(session),
        ),
      },
    );
    connectors['tareas'] = _is.EndpointConnector(
      name: 'tareas',
      endpoint: endpoints['tareas']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tareas'] as _i17jotd2.TareasEndpoint).listar(
                    session,
                    params['eventId'],
                  ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dueDate': _is.ParameterDescription(
              name: 'dueDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tareas'] as _i17jotd2.TareasEndpoint).crear(
                    session,
                    params['eventId'],
                    params['title'],
                    params['dueDate'],
                  ),
        ),
        'marcar': _is.MethodConnector(
          name: 'marcar',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tareas'] as _i17jotd2.TareasEndpoint).marcar(
                    session,
                    params['taskId'],
                    params['done'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tareas'] as _i17jotd2.TareasEndpoint).eliminar(
                    session,
                    params['taskId'],
                  ),
        ),
      },
    );
    connectors['ajustes'] = _is.EndpointConnector(
      name: 'ajustes',
      endpoint: endpoints['ajustes']!,
      methodConnectors: {
        'obtener': _is.MethodConnector(
          name: 'obtener',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ajustes'] as _i0hene3j.AjustesEndpoint)
                  .obtener(session),
        ),
        'guardar': _is.MethodConnector(
          name: 'guardar',
          params: {
            'a': _is.ParameterDescription(
              name: 'a',
              type: _is.getType<_ismx7nf2.AjustesTenant>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ajustes'] as _i0hene3j.AjustesEndpoint).guardar(
                    session,
                    params['a'],
                  ),
        ),
      },
    );
    connectors['tenantAdmin'] = _is.EndpointConnector(
      name: 'tenantAdmin',
      endpoint: endpoints['tenantAdmin']!,
      methodConnectors: {
        'crearTenant': _is.MethodConnector(
          name: 'crearTenant',
          params: {
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subdominio': _is.ParameterDescription(
              name: 'subdominio',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'emailAdmin': _is.ParameterDescription(
              name: 'emailAdmin',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nombreAdmin': _is.ParameterDescription(
              name: 'nombreAdmin',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tenantAdmin'] as _i5h0u35m.TenantAdminEndpoint)
                      .crearTenant(
                        session,
                        params['nombre'],
                        params['subdominio'],
                        params['emailAdmin'],
                        params['nombreAdmin'],
                      ),
        ),
      },
    );
    connectors['equipo'] = _is.EndpointConnector(
      name: 'equipo',
      endpoint: endpoints['equipo']!,
      methodConnectors: {
        'yo': _is.MethodConnector(
          name: 'yo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['equipo'] as _iuli17l9.EquipoEndpoint).yo(session),
        ),
        'invitar': _is.MethodConnector(
          name: 'invitar',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rol': _is.ParameterDescription(
              name: 'rol',
              type: _is.getType<_itrtqemb.Role>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['equipo'] as _iuli17l9.EquipoEndpoint).invitar(
                    session,
                    params['email'],
                    params['nombre'],
                    params['rol'],
                  ),
        ),
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['equipo'] as _iuli17l9.EquipoEndpoint)
                  .listar(session),
        ),
        'cambiarRol': _is.MethodConnector(
          name: 'cambiarRol',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'rol': _is.ParameterDescription(
              name: 'rol',
              type: _is.getType<_itrtqemb.Role>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['equipo'] as _iuli17l9.EquipoEndpoint).cambiarRol(
                    session,
                    params['appUserId'],
                    params['rol'],
                  ),
        ),
        'reactivar': _is.MethodConnector(
          name: 'reactivar',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['equipo'] as _iuli17l9.EquipoEndpoint).reactivar(
                    session,
                    params['appUserId'],
                  ),
        ),
        'desactivar': _is.MethodConnector(
          name: 'desactivar',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['equipo'] as _iuli17l9.EquipoEndpoint).desactivar(
                    session,
                    params['appUserId'],
                  ),
        ),
        'generarLinkPortal': _is.MethodConnector(
          name: 'generarLinkPortal',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['equipo'] as _iuli17l9.EquipoEndpoint)
                  .generarLinkPortal(
                    session,
                    params['eventId'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeEndpoints(server);
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _igph86m4.FutureCalls();
  }
}
