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
import 'package:aether_server/src/generated/cambios/estado_extra.dart'
    as _ihx5t4ba;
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
import 'package:aether_server/src/generated/quoting/seleccion_campo.dart'
    as _i0glycqr;
import 'package:aether_server/src/generated/registro/registro_prospecto.dart'
    as _igi34755;
import 'package:aether_server/src/generated/tenants/ajustes_tenant.dart'
    as _ismx7nf2;
import 'package:aether_server/src/generated/users/permisos_usuario.dart'
    as _ipstdisr;
import 'package:aether_server/src/generated/users/role.dart' as _itrtqemb;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../agenda/citas_endpoint.dart' as _iz10jkdg;
import '../agenda/dias_cerrados_endpoint.dart' as _i1c5rb9a;
import '../announcements/avisos_endpoint.dart' as _ijte99fn;
import '../archivos/fotos_endpoint.dart' as _ic8ygc69;
import '../auth/auth_endpoints.dart' as _iv2b7hcx;
import '../branding/marca_endpoint.dart' as _ihdpdos9;
import '../cambios/cambios_endpoint.dart' as _im3fm1ta;
import '../clients/clientes_endpoint.dart' as _i51p46jk;
import '../dev/dev_endpoint.dart' as _ifx9z153;
import '../events/eventos_endpoint.dart' as _i2ft9i3g;
import '../events/tipos_evento_endpoint.dart' as _i8w6ma0n;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../guests/invitados_endpoint.dart' as _iwlefjkk;
import '../guests/mesas_endpoint.dart' as _iag4a80u;
import '../historial/historial_endpoint.dart' as _iqar2xqd;
import '../inventory/inventario_endpoint.dart' as _ifrk7ecz;
import '../modulos/modulos_endpoint.dart' as _iytdy7ca;
import '../notificaciones/notificaciones_endpoint.dart' as _idhgq11h;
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
      'diasCerrados': _i1c5rb9a.DiasCerradosEndpoint()
        ..initialize(
          server,
          'diasCerrados',
          null,
        ),
      'avisos': _ijte99fn.AvisosEndpoint()
        ..initialize(
          server,
          'avisos',
          null,
        ),
      'fotos': _ic8ygc69.FotosEndpoint()
        ..initialize(
          server,
          'fotos',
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
      'tiposEvento': _i8w6ma0n.TiposEventoEndpoint()
        ..initialize(
          server,
          'tiposEvento',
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
      'mesas': _iag4a80u.MesasEndpoint()
        ..initialize(
          server,
          'mesas',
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
      'notificaciones': _idhgq11h.NotificacionesEndpoint()
        ..initialize(
          server,
          'notificaciones',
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
    connectors['diasCerrados'] = _is.EndpointConnector(
      name: 'diasCerrados',
      endpoint: endpoints['diasCerrados']!,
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
              ) async =>
                  (endpoints['diasCerrados'] as _i1c5rb9a.DiasCerradosEndpoint)
                      .listar(
                        session,
                        params['desde'],
                        params['hasta'],
                      ),
        ),
        'cerrar': _is.MethodConnector(
          name: 'cerrar',
          params: {
            'fecha': _is.ParameterDescription(
              name: 'fecha',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'nota': _is.ParameterDescription(
              name: 'nota',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['diasCerrados'] as _i1c5rb9a.DiasCerradosEndpoint)
                      .cerrar(
                        session,
                        params['fecha'],
                        params['nota'],
                      ),
        ),
        'abrir': _is.MethodConnector(
          name: 'abrir',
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
                  (endpoints['diasCerrados'] as _i1c5rb9a.DiasCerradosEndpoint)
                      .abrir(
                        session,
                        params['fecha'],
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
    connectors['fotos'] = _is.EndpointConnector(
      name: 'fotos',
      endpoint: endpoints['fotos']!,
      methodConnectors: {
        'prepararSubida': _is.MethodConnector(
          name: 'prepararSubida',
          params: {
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'uso': _is.ParameterDescription(
              name: 'uso',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fotos'] as _ic8ygc69.FotosEndpoint)
                  .prepararSubida(
                    session,
                    params['nombre'],
                    params['bytes'],
                    params['uso'],
                  ),
        ),
        'confirmarSubida': _is.MethodConnector(
          name: 'confirmarSubida',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['fotos'] as _ic8ygc69.FotosEndpoint)
                  .confirmarSubida(
                    session,
                    params['path'],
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
        'paraPanel': _is.MethodConnector(
          name: 'paraPanel',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['marca'] as _ihdpdos9.MarcaEndpoint)
                  .paraPanel(session),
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
        'extras': _is.MethodConnector(
          name: 'extras',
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
                  (endpoints['cambios'] as _im3fm1ta.CambiosEndpoint).extras(
                    session,
                    params['eventId'],
                  ),
        ),
        'cambiarExtra': _is.MethodConnector(
          name: 'cambiarExtra',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accion': _is.ParameterDescription(
              name: 'accion',
              type: _is.getType<_ihx5t4ba.EstadoExtra>(),
              nullable: false,
            ),
            'servicio': _is.ParameterDescription(
              name: 'servicio',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'detalle': _is.ParameterDescription(
              name: 'detalle',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'importe': _is.ParameterDescription(
              name: 'importe',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'fotos': _is.ParameterDescription(
              name: 'fotos',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cambios'] as _im3fm1ta.CambiosEndpoint)
                  .cambiarExtra(
                    session,
                    params['eventId'],
                    params['id'],
                    params['revision'],
                    params['accion'],
                    params['servicio'],
                    params['detalle'],
                    params['importe'],
                    fotos: params['fotos'],
                  ),
        ),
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
            'precios': _is.ParameterDescription(
              name: 'precios',
              type: _is.getType<Map<String, int>?>(),
              nullable: true,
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
                    precios: params['precios'],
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
        'detalle': _is.MethodConnector(
          name: 'detalle',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['clientes'] as _i51p46jk.ClientesEndpoint).detalle(
                    session,
                    params['clientId'],
                  ),
        ),
        'actualizar': _is.MethodConnector(
          name: 'actualizar',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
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
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['clientes'] as _i51p46jk.ClientesEndpoint)
                  .actualizar(
                    session,
                    params['clientId'],
                    params['name'],
                    params['phone'],
                    params['email'],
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
        'entrarComoSuperAdmin': _is.MethodConnector(
          name: 'entrarComoSuperAdmin',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dev'] as _ifx9z153.DevEndpoint)
                  .entrarComoSuperAdmin(session),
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
    connectors['tiposEvento'] = _is.EndpointConnector(
      name: 'tiposEvento',
      endpoint: endpoints['tiposEvento']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .listar(session),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .crear(
                        session,
                        params['nombre'],
                      ),
        ),
        'renombrar': _is.MethodConnector(
          name: 'renombrar',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .renombrar(
                        session,
                        params['id'],
                        params['nombre'],
                      ),
        ),
        'cambiarColor': _is.MethodConnector(
          name: 'cambiarColor',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'color': _is.ParameterDescription(
              name: 'color',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .cambiarColor(
                        session,
                        params['id'],
                        params['color'],
                      ),
        ),
        'cambiarActivo': _is.MethodConnector(
          name: 'cambiarActivo',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'activo': _is.ParameterDescription(
              name: 'activo',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .cambiarActivo(
                        session,
                        params['id'],
                        params['activo'],
                      ),
        ),
        'ordenar': _is.MethodConnector(
          name: 'ordenar',
          params: {
            'ids': _is.ParameterDescription(
              name: 'ids',
              type: _is.getType<List<_is.UuidValue>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tiposEvento'] as _i8w6ma0n.TiposEventoEndpoint)
                      .ordenar(
                        session,
                        params['ids'],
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
            'personalMessage': _is.ParameterDescription(
              name: 'personalMessage',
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
                    params['personalMessage'],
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
        'marcarAbierta': _is.MethodConnector(
          name: 'marcarAbierta',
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
                  (endpoints['rsvp'] as _iwlefjkk.RsvpEndpoint).marcarAbierta(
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
    connectors['mesas'] = _is.EndpointConnector(
      name: 'mesas',
      endpoint: endpoints['mesas']!,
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
              ) async => (endpoints['mesas'] as _iag4a80u.MesasEndpoint).listar(
                session,
                params['eventId'],
              ),
        ),
        'historial': _is.MethodConnector(
          name: 'historial',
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
                  (endpoints['mesas'] as _iag4a80u.MesasEndpoint).historial(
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
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'x': _is.ParameterDescription(
              name: 'x',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'y': _is.ParameterDescription(
              name: 'y',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'shape': _is.ParameterDescription(
              name: 'shape',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'width': _is.ParameterDescription(
              name: 'width',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'height': _is.ParameterDescription(
              name: 'height',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mesas'] as _iag4a80u.MesasEndpoint).guardar(
                    session,
                    params['eventId'],
                    params['id'],
                    params['label'],
                    params['capacity'],
                    params['x'],
                    params['y'],
                    shape: params['shape'],
                    width: params['width'],
                    height: params['height'],
                  ),
        ),
        'asignar': _is.MethodConnector(
          name: 'asignar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'guestId': _is.ParameterDescription(
              name: 'guestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'mesaId': _is.ParameterDescription(
              name: 'mesaId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mesas'] as _iag4a80u.MesasEndpoint).asignar(
                    session,
                    params['eventId'],
                    params['guestId'],
                    params['mesaId'],
                  ),
        ),
        'elementos': _is.MethodConnector(
          name: 'elementos',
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
                  (endpoints['mesas'] as _iag4a80u.MesasEndpoint).elementos(
                    session,
                    params['eventId'],
                  ),
        ),
        'guardarElemento': _is.MethodConnector(
          name: 'guardarElemento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'shape': _is.ParameterDescription(
              name: 'shape',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'x': _is.ParameterDescription(
              name: 'x',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'y': _is.ParameterDescription(
              name: 'y',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'width': _is.ParameterDescription(
              name: 'width',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'height': _is.ParameterDescription(
              name: 'height',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mesas'] as _iag4a80u.MesasEndpoint)
                  .guardarElemento(
                    session,
                    params['eventId'],
                    params['id'],
                    params['shape'],
                    params['label'],
                    params['x'],
                    params['y'],
                    params['width'],
                    params['height'],
                  ),
        ),
        'eliminarElemento': _is.MethodConnector(
          name: 'eliminarElemento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['mesas'] as _iag4a80u.MesasEndpoint)
                  .eliminarElemento(
                    session,
                    params['eventId'],
                    params['id'],
                  ),
        ),
        'eliminar': _is.MethodConnector(
          name: 'eliminar',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'mesaId': _is.ParameterDescription(
              name: 'mesaId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mesas'] as _iag4a80u.MesasEndpoint).eliminar(
                    session,
                    params['eventId'],
                    params['mesaId'],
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
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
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
                      .guardar(
                        session,
                        params['itemId'],
                        params['name'],
                        params['category'],
                        params['total'],
                        params['cost'],
                        params['inMaintenance'],
                        params['active'],
                        params['photoUrl'],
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
    connectors['notificaciones'] = _is.EndpointConnector(
      name: 'notificaciones',
      endpoint: endpoints['notificaciones']!,
      methodConnectors: {
        'listar': _is.MethodConnector(
          name: 'listar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notificaciones']
                          as _idhgq11h.NotificacionesEndpoint)
                      .listar(session),
        ),
        'noLeidas': _is.MethodConnector(
          name: 'noLeidas',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notificaciones']
                          as _idhgq11h.NotificacionesEndpoint)
                      .noLeidas(session),
        ),
        'marcarLeida': _is.MethodConnector(
          name: 'marcarLeida',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notificaciones']
                          as _idhgq11h.NotificacionesEndpoint)
                      .marcarLeida(
                        session,
                        params['id'],
                      ),
        ),
        'marcarTodas': _is.MethodConnector(
          name: 'marcarTodas',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notificaciones']
                          as _idhgq11h.NotificacionesEndpoint)
                      .marcarTodas(session),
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
        'prepararFotoInspiracion': _is.MethodConnector(
          name: 'prepararFotoInspiracion',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nombre': _is.ParameterDescription(
              name: 'nombre',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .prepararFotoInspiracion(
                    session,
                    params['token'],
                    params['nombre'],
                    params['bytes'],
                  ),
        ),
        'confirmarFotoInspiracion': _is.MethodConnector(
          name: 'confirmarFotoInspiracion',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .confirmarFotoInspiracion(
                    session,
                    params['token'],
                    params['path'],
                  ),
        ),
        'cambiarExtra': _is.MethodConnector(
          name: 'cambiarExtra',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accion': _is.ParameterDescription(
              name: 'accion',
              type: _is.getType<_ihx5t4ba.EstadoExtra>(),
              nullable: false,
            ),
            'servicio': _is.ParameterDescription(
              name: 'servicio',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'detalle': _is.ParameterDescription(
              name: 'detalle',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'presupuesto': _is.ParameterDescription(
              name: 'presupuesto',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'fotos': _is.ParameterDescription(
              name: 'fotos',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .cambiarExtra(
                    session,
                    params['token'],
                    params['id'],
                    params['revision'],
                    params['accion'],
                    params['servicio'],
                    params['detalle'],
                    params['presupuesto'],
                    fotos: params['fotos'],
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
        'historialMesas': _is.MethodConnector(
          name: 'historialMesas',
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
                  .historialMesas(
                    session,
                    params['token'],
                  ),
        ),
        'mesas': _is.MethodConnector(
          name: 'mesas',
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
                  (endpoints['portal'] as _iten501y.PortalEndpoint).mesas(
                    session,
                    params['token'],
                  ),
        ),
        'guardarMesa': _is.MethodConnector(
          name: 'guardarMesa',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'capacity': _is.ParameterDescription(
              name: 'capacity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'x': _is.ParameterDescription(
              name: 'x',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'y': _is.ParameterDescription(
              name: 'y',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'shape': _is.ParameterDescription(
              name: 'shape',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'width': _is.ParameterDescription(
              name: 'width',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'height': _is.ParameterDescription(
              name: 'height',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).guardarMesa(
                    session,
                    params['token'],
                    params['id'],
                    params['label'],
                    params['capacity'],
                    params['x'],
                    params['y'],
                    shape: params['shape'],
                    width: params['width'],
                    height: params['height'],
                  ),
        ),
        'eliminarMesa': _is.MethodConnector(
          name: 'eliminarMesa',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .eliminarMesa(
                    session,
                    params['token'],
                    params['id'],
                  ),
        ),
        'elementosMapa': _is.MethodConnector(
          name: 'elementosMapa',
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
                  .elementosMapa(
                    session,
                    params['token'],
                  ),
        ),
        'guardarElementoMapaPortal': _is.MethodConnector(
          name: 'guardarElementoMapaPortal',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'shape': _is.ParameterDescription(
              name: 'shape',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'x': _is.ParameterDescription(
              name: 'x',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'y': _is.ParameterDescription(
              name: 'y',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'width': _is.ParameterDescription(
              name: 'width',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'height': _is.ParameterDescription(
              name: 'height',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .guardarElementoMapaPortal(
                    session,
                    params['token'],
                    params['id'],
                    params['shape'],
                    params['label'],
                    params['x'],
                    params['y'],
                    params['width'],
                    params['height'],
                  ),
        ),
        'eliminarElementoMapaPortal': _is.MethodConnector(
          name: 'eliminarElementoMapaPortal',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['portal'] as _iten501y.PortalEndpoint)
                  .eliminarElementoMapaPortal(
                    session,
                    params['token'],
                    params['id'],
                  ),
        ),
        'asignarMesa': _is.MethodConnector(
          name: 'asignarMesa',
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
            'mesaId': _is.ParameterDescription(
              name: 'mesaId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['portal'] as _iten501y.PortalEndpoint).asignarMesa(
                    session,
                    params['token'],
                    params['guestId'],
                    params['mesaId'],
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
            'personalMessage': _is.ParameterDescription(
              name: 'personalMessage',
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
                    params['personalMessage'],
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
        'catalogo': _is.MethodConnector(
          name: 'catalogo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .catalogo(session),
        ),
        'seleccion': _is.MethodConnector(
          name: 'seleccion',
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
                      .seleccion(
                        session,
                        params['formId'],
                      ),
        ),
        'guardarSeleccion': _is.MethodConnector(
          name: 'guardarSeleccion',
          params: {
            'formId': _is.ParameterDescription(
              name: 'formId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'items': _is.ParameterDescription(
              name: 'items',
              type: _is.getType<List<_i0glycqr.SeleccionCampo>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['formularios'] as _ijd8igof.FormulariosEndpoint)
                      .guardarSeleccion(
                        session,
                        params['formId'],
                        params['items'],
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
        'armadoDelEvento': _is.MethodConnector(
          name: 'armadoDelEvento',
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
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .armadoDelEvento(
                    session,
                    params['eventId'],
                  ),
        ),
        'catalogoDelEvento': _is.MethodConnector(
          name: 'catalogoDelEvento',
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
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .catalogoDelEvento(
                    session,
                    params['eventId'],
                  ),
        ),
        'guardarArmadoDelEvento': _is.MethodConnector(
          name: 'guardarArmadoDelEvento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'items': _is.ParameterDescription(
              name: 'items',
              type: _is.getType<List<_i0glycqr.SeleccionCampo>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .guardarArmadoDelEvento(
                    session,
                    params['eventId'],
                    params['items'],
                  ),
        ),
        'guardarInvitadosDelEvento': _is.MethodConnector(
          name: 'guardarInvitadosDelEvento',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'minimo': _is.ParameterDescription(
              name: 'minimo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'maximo': _is.ParameterDescription(
              name: 'maximo',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .guardarInvitadosDelEvento(
                    session,
                    params['eventId'],
                    params['minimo'],
                    params['maximo'],
                  ),
        ),
        'plantillasDelEvento': _is.MethodConnector(
          name: 'plantillasDelEvento',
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
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .plantillasDelEvento(
                    session,
                    params['eventId'],
                  ),
        ),
        'importarPlantilla': _is.MethodConnector(
          name: 'importarPlantilla',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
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
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint)
                  .importarPlantilla(
                    session,
                    params['eventId'],
                    params['formId'],
                  ),
        ),
        'usarPlantilla': _is.MethodConnector(
          name: 'usarPlantilla',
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
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).usarPlantilla(
                    session,
                    params['eventId'],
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
        'reabrir': _is.MethodConnector(
          name: 'reabrir',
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
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).reabrir(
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
        'guardarTelefono': _is.MethodConnector(
          name: 'guardarTelefono',
          params: {
            'telefono': _is.ParameterDescription(
              name: 'telefono',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ajustes'] as _i0hene3j.AjustesEndpoint)
                  .guardarTelefono(
                    session,
                    params['telefono'],
                  ),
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
        'listarPlaneadores': _is.MethodConnector(
          name: 'listarPlaneadores',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tenantAdmin'] as _i5h0u35m.TenantAdminEndpoint)
                      .listarPlaneadores(session),
        ),
        'usuariosDe': _is.MethodConnector(
          name: 'usuariosDe',
          params: {
            'tenantId': _is.ParameterDescription(
              name: 'tenantId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tenantAdmin'] as _i5h0u35m.TenantAdminEndpoint)
                      .usuariosDe(
                        session,
                        params['tenantId'],
                      ),
        ),
        'invitarUsuario': _is.MethodConnector(
          name: 'invitarUsuario',
          params: {
            'tenantId': _is.ParameterDescription(
              name: 'tenantId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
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
                  (endpoints['tenantAdmin'] as _i5h0u35m.TenantAdminEndpoint)
                      .invitarUsuario(
                        session,
                        params['tenantId'],
                        params['email'],
                        params['nombre'],
                        params['rol'],
                      ),
        ),
        'cambiarAcceso': _is.MethodConnector(
          name: 'cambiarAcceso',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'activo': _is.ParameterDescription(
              name: 'activo',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tenantAdmin'] as _i5h0u35m.TenantAdminEndpoint)
                      .cambiarAcceso(
                        session,
                        params['appUserId'],
                        params['activo'],
                      ),
        ),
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
        'cambiarPermisos': _is.MethodConnector(
          name: 'cambiarPermisos',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'permisos': _is.ParameterDescription(
              name: 'permisos',
              type: _is.getType<_ipstdisr.PermisosUsuario>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['equipo'] as _iuli17l9.EquipoEndpoint)
                  .cambiarPermisos(
                    session,
                    params['appUserId'],
                    params['permisos'],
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
