/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aether_client/src/protocol/agenda/cita_info.dart' as _iey7h4bh;
import 'package:aether_client/src/protocol/agenda/closed_day.dart' as _i7nbl7o3;
import 'package:aether_client/src/protocol/announcements/announcement.dart'
    as _il1fg716;
import 'package:aether_client/src/protocol/cambios/extra_evento.dart'
    as _izyhwv98;
import 'package:aether_client/src/protocol/cambios/quote_change_request.dart'
    as _iw3gl3t4;
import 'package:aether_client/src/protocol/clients/cliente_resumen.dart'
    as _itdv92bm;
import 'package:aether_client/src/protocol/events/event_summary.dart'
    as _ih14735f;
import 'package:aether_client/src/protocol/events/event_type.dart' as _ijd8uknz;
import 'package:aether_client/src/protocol/guests/cambio_mapa.dart'
    as _idi6009p;
import 'package:aether_client/src/protocol/guests/elemento_mapa.dart'
    as _i7dbxsfy;
import 'package:aether_client/src/protocol/guests/invitado_info.dart'
    as _iw2u6jcj;
import 'package:aether_client/src/protocol/guests/mesa_evento.dart'
    as _icpx3cfv;
import 'package:aether_client/src/protocol/guests/nuevo_invitado.dart'
    as _i1wxf7fx;
import 'package:aether_client/src/protocol/historial/movimiento_historial.dart'
    as _i7xxv0u7;
import 'package:aether_client/src/protocol/inventory/carga_articulo.dart'
    as _i6jhe3v8;
import 'package:aether_client/src/protocol/inventory/disponibilidad_articulo.dart'
    as _ibaykli1;
import 'package:aether_client/src/protocol/modulos/event_module.dart'
    as _iomqz97e;
import 'package:aether_client/src/protocol/notificaciones/notificacion.dart'
    as _ihsjtg7s;
import 'package:aether_client/src/protocol/programa/program_item.dart'
    as _ic40fkjw;
import 'package:aether_client/src/protocol/quoting/categoria_completa.dart'
    as _iw8e8doo;
import 'package:aether_client/src/protocol/quoting/pricing_rule.dart'
    as _icrvlqkw;
import 'package:aether_client/src/protocol/quoting/quote_detail.dart'
    as _iphg37d0;
import 'package:aether_client/src/protocol/quoting/quote_form.dart'
    as _ihat2iqi;
import 'package:aether_client/src/protocol/quoting/quote_result_adjustment.dart'
    as _i9n0droq;
import 'package:aether_client/src/protocol/quoting/seleccion_campo.dart'
    as _i63czlip;
import 'package:aether_client/src/protocol/registro/categoria_publica.dart'
    as _i3j7p347;
import 'package:aether_client/src/protocol/rentabilidad/rentabilidad_categoria.dart'
    as _i5qax756;
import 'package:aether_client/src/protocol/rentabilidad/rentabilidad_evento.dart'
    as _is6ryc1g;
import 'package:aether_client/src/protocol/tasks/event_task.dart' as _icjhlcs3;
import 'package:aether_client/src/protocol/tenants/planeador_resumen.dart'
    as _inb8gz3w;
import 'package:aether_client/src/protocol/users/app_user.dart' as _ixtuw7mm;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'agenda/appointment.dart' as _ijfqxsd8;
import 'agenda/cita_info.dart' as _itjjiqwa;
import 'agenda/closed_day.dart' as _ifq9xnpy;
import 'agenda/confirmacion_cita.dart' as _iimxu4rq;
import 'agenda/estado_cita.dart' as _ic5d8yma;
import 'agenda/tipo_cita.dart' as _i92wt79w;
import 'announcements/announcement.dart' as _inas0diz;
import 'announcements/portal_aviso.dart' as _ihg11vp8;
import 'archivos/foto_por_subir.dart' as _iicnzyhk;
import 'audit/audit_log.dart' as _irpmza1e;
import 'branding/marca_tenant.dart' as _indhdyzv;
import 'cambios/estado_cambio.dart' as _iz4pjrdb;
import 'cambios/estado_extra.dart' as _intanm33;
import 'cambios/extra_evento.dart' as _idtk9yjt;
import 'cambios/portal_cambio.dart' as _ibi39pti;
import 'cambios/quote_change_request.dart' as _igs70vd3;
import 'clients/cliente_detalle.dart' as _i7alzqbf;
import 'clients/cliente_resumen.dart' as _ifjmp15z;
import 'clients/event_client.dart' as _iq85vlc4;
import 'common/aether_exception.dart' as _ivercdij;
import 'events/estado_evento.dart' as _ics8ijw6;
import 'events/event.dart' as _iq09ghc5;
import 'events/event_detail.dart' as _indy3di7;
import 'events/event_summary.dart' as _i41vm8xm;
import 'events/event_type.dart' as _iqh42odg;
import 'events/nuevo_evento.dart' as _ibq7acxb;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'guests/cambio_mapa.dart' as _ivx5ebpd;
import 'guests/elemento_mapa.dart' as _i3s4ob97;
import 'guests/estado_rsvp.dart' as _ime5cv55;
import 'guests/guest.dart' as _inxh79pp;
import 'guests/guest_checkin.dart' as _ikmfi55a;
import 'guests/invitacion.dart' as _i3ym8aza;
import 'guests/invitado_info.dart' as _ikyfrqoi;
import 'guests/mesa_evento.dart' as _izto0zyp;
import 'guests/nuevo_invitado.dart' as _is7s3ymu;
import 'guests/resultado_checkin.dart' as _ipxz3fnn;
import 'historial/movimiento_historial.dart' as _itydsmhs;
import 'inventory/carga_articulo.dart' as _ii0xy7s7;
import 'inventory/disponibilidad_articulo.dart' as _i936df2q;
import 'inventory/inventory_item.dart' as _iiy2iszd;
import 'inventory/inventory_reservation.dart' as _imhf6f1m;
import 'modulos/event_module.dart' as _i4rxixl0;
import 'modulos/modulo_portal.dart' as _iu631wkh;
import 'modulos/portal_modulo.dart' as _i1cpljdb;
import 'notificaciones/notificacion.dart' as _ihhspwg9;
import 'pagos/estado_pago.dart' as _ieh7k6ww;
import 'pagos/event_payment.dart' as _iekxjly3;
import 'pagos/portal_pago.dart' as _iaq5my6s;
import 'pagos/resumen_pagos.dart' as _imo4jhrw;
import 'portal/portal_cita.dart' as _iom3rwv9;
import 'portal/portal_event.dart' as _iky0dzqh;
import 'portal/portal_link.dart' as _ipilyohc;
import 'programa/portal_programa.dart' as _i6bn16bk;
import 'programa/program_item.dart' as _inl9f9x4;
import 'quoting/campo_completo.dart' as _iaukd4dh;
import 'quoting/categoria_completa.dart' as _idg6cbvu;
import 'quoting/cotizacion_del_evento.dart' as _i3ol8swc;
import 'quoting/estado_cotizacion.dart' as _ivyaz6rr;
import 'quoting/formulario_completo.dart' as _inil32ic;
import 'quoting/pricing_rule.dart' as _i8bif7g3;
import 'quoting/quote.dart' as _iait4rch;
import 'quoting/quote_calculation_request.dart' as _ik8s2m73;
import 'quoting/quote_category.dart' as _i57el1nf;
import 'quoting/quote_detail.dart' as _id8x30rh;
import 'quoting/quote_field.dart' as _ixwwd44w;
import 'quoting/quote_form.dart' as _iqn0gqap;
import 'quoting/quote_line.dart' as _izgkc3y5;
import 'quoting/quote_option.dart' as _ikdmxwmj;
import 'quoting/quote_result.dart' as _itvy3a0h;
import 'quoting/quote_result_adjustment.dart' as _iw6fjhvf;
import 'quoting/quote_result_group.dart' as _ijxh9enp;
import 'quoting/quote_result_line.dart' as _ig7idhnw;
import 'quoting/rol_campo.dart' as _i3xhhcnk;
import 'quoting/seleccion_campo.dart' as _i0c8axp1;
import 'quoting/tipo_campo.dart' as _i16okwy3;
import 'quoting/tipo_pricing_rule.dart' as _ibknuez2;
import 'quoting/unidad_cobro.dart' as _irft92tb;
import 'registro/categoria_publica.dart' as _iiyflkww;
import 'registro/opcion_publica.dart' as _iqbj11m2;
import 'registro/registro_info.dart' as _ixbsb5ow;
import 'registro/registro_prospecto.dart' as _itzvd3du;
import 'registro/sitio_publico.dart' as _iyrb2u8u;
import 'registro/tipo_evento_publico.dart' as _iv5q0x8t;
import 'rentabilidad/costos_evento.dart' as _im77vymh;
import 'rentabilidad/event_cost.dart' as _ih0olfkz;
import 'rentabilidad/rentabilidad_categoria.dart' as _isrrizqd;
import 'rentabilidad/rentabilidad_evento.dart' as _i3k4bv3q;
import 'tablero/proximo_evento.dart' as _indk6jky;
import 'tablero/tablero_resumen.dart' as _id9l33lp;
import 'tasks/event_task.dart' as _imswjo5r;
import 'tasks/portal_tarea.dart' as _iqyf0d7h;
import 'tenants/ajustes_tenant.dart' as _ixa2j5f1;
import 'tenants/faq_item.dart' as _ip9d2j10;
import 'tenants/foto_galeria.dart' as _iz8on7vb;
import 'tenants/paso_sitio.dart' as _i6phs3wa;
import 'tenants/planeador_resumen.dart' as _iyfvcdpf;
import 'tenants/resena_sitio.dart' as _iyr3mkbb;
import 'tenants/tenant.dart' as _ioi3f3z7;
import 'users/app_user.dart' as _iczy18ft;
import 'users/permisos_usuario.dart' as _ife0g4h7;
import 'users/role.dart' as _ii2q487v;
import 'whatsapp/estado_mensaje.dart' as _ielje5t8;
import 'whatsapp/whatsapp_message.dart' as _ia7484zq;
export 'agenda/appointment.dart';
export 'agenda/cita_info.dart';
export 'agenda/closed_day.dart';
export 'agenda/confirmacion_cita.dart';
export 'agenda/estado_cita.dart';
export 'agenda/tipo_cita.dart';
export 'announcements/announcement.dart';
export 'announcements/portal_aviso.dart';
export 'archivos/foto_por_subir.dart';
export 'audit/audit_log.dart';
export 'branding/marca_tenant.dart';
export 'cambios/estado_cambio.dart';
export 'cambios/estado_extra.dart';
export 'cambios/extra_evento.dart';
export 'cambios/portal_cambio.dart';
export 'cambios/quote_change_request.dart';
export 'clients/cliente_detalle.dart';
export 'clients/cliente_resumen.dart';
export 'clients/event_client.dart';
export 'common/aether_exception.dart';
export 'events/estado_evento.dart';
export 'events/event.dart';
export 'events/event_detail.dart';
export 'events/event_summary.dart';
export 'events/event_type.dart';
export 'events/nuevo_evento.dart';
export 'greetings/greeting.dart';
export 'guests/cambio_mapa.dart';
export 'guests/elemento_mapa.dart';
export 'guests/estado_rsvp.dart';
export 'guests/guest.dart';
export 'guests/guest_checkin.dart';
export 'guests/invitacion.dart';
export 'guests/invitado_info.dart';
export 'guests/mesa_evento.dart';
export 'guests/nuevo_invitado.dart';
export 'guests/resultado_checkin.dart';
export 'historial/movimiento_historial.dart';
export 'inventory/carga_articulo.dart';
export 'inventory/disponibilidad_articulo.dart';
export 'inventory/inventory_item.dart';
export 'inventory/inventory_reservation.dart';
export 'modulos/event_module.dart';
export 'modulos/modulo_portal.dart';
export 'modulos/portal_modulo.dart';
export 'notificaciones/notificacion.dart';
export 'pagos/estado_pago.dart';
export 'pagos/event_payment.dart';
export 'pagos/portal_pago.dart';
export 'pagos/resumen_pagos.dart';
export 'portal/portal_cita.dart';
export 'portal/portal_event.dart';
export 'portal/portal_link.dart';
export 'programa/portal_programa.dart';
export 'programa/program_item.dart';
export 'quoting/campo_completo.dart';
export 'quoting/categoria_completa.dart';
export 'quoting/cotizacion_del_evento.dart';
export 'quoting/estado_cotizacion.dart';
export 'quoting/formulario_completo.dart';
export 'quoting/pricing_rule.dart';
export 'quoting/quote.dart';
export 'quoting/quote_calculation_request.dart';
export 'quoting/quote_category.dart';
export 'quoting/quote_detail.dart';
export 'quoting/quote_field.dart';
export 'quoting/quote_form.dart';
export 'quoting/quote_line.dart';
export 'quoting/quote_option.dart';
export 'quoting/quote_result.dart';
export 'quoting/quote_result_adjustment.dart';
export 'quoting/quote_result_group.dart';
export 'quoting/quote_result_line.dart';
export 'quoting/rol_campo.dart';
export 'quoting/seleccion_campo.dart';
export 'quoting/tipo_campo.dart';
export 'quoting/tipo_pricing_rule.dart';
export 'quoting/unidad_cobro.dart';
export 'registro/categoria_publica.dart';
export 'registro/opcion_publica.dart';
export 'registro/registro_info.dart';
export 'registro/registro_prospecto.dart';
export 'registro/sitio_publico.dart';
export 'registro/tipo_evento_publico.dart';
export 'rentabilidad/costos_evento.dart';
export 'rentabilidad/event_cost.dart';
export 'rentabilidad/rentabilidad_categoria.dart';
export 'rentabilidad/rentabilidad_evento.dart';
export 'tablero/proximo_evento.dart';
export 'tablero/tablero_resumen.dart';
export 'tasks/event_task.dart';
export 'tasks/portal_tarea.dart';
export 'tenants/ajustes_tenant.dart';
export 'tenants/faq_item.dart';
export 'tenants/foto_galeria.dart';
export 'tenants/paso_sitio.dart';
export 'tenants/planeador_resumen.dart';
export 'tenants/resena_sitio.dart';
export 'tenants/tenant.dart';
export 'users/app_user.dart';
export 'users/permisos_usuario.dart';
export 'users/role.dart';
export 'whatsapp/estado_mensaje.dart';
export 'whatsapp/whatsapp_message.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ijfqxsd8.Appointment) {
      return _ijfqxsd8.Appointment.fromJson(data) as T;
    }
    if (t == _itjjiqwa.CitaInfo) {
      return _itjjiqwa.CitaInfo.fromJson(data) as T;
    }
    if (t == _ifq9xnpy.ClosedDay) {
      return _ifq9xnpy.ClosedDay.fromJson(data) as T;
    }
    if (t == _iimxu4rq.ConfirmacionCita) {
      return _iimxu4rq.ConfirmacionCita.fromJson(data) as T;
    }
    if (t == _ic5d8yma.EstadoCita) {
      return _ic5d8yma.EstadoCita.fromJson(data) as T;
    }
    if (t == _i92wt79w.TipoCita) {
      return _i92wt79w.TipoCita.fromJson(data) as T;
    }
    if (t == _inas0diz.Announcement) {
      return _inas0diz.Announcement.fromJson(data) as T;
    }
    if (t == _ihg11vp8.PortalAviso) {
      return _ihg11vp8.PortalAviso.fromJson(data) as T;
    }
    if (t == _iicnzyhk.FotoPorSubir) {
      return _iicnzyhk.FotoPorSubir.fromJson(data) as T;
    }
    if (t == _irpmza1e.AuditLog) {
      return _irpmza1e.AuditLog.fromJson(data) as T;
    }
    if (t == _indhdyzv.MarcaTenant) {
      return _indhdyzv.MarcaTenant.fromJson(data) as T;
    }
    if (t == _iz4pjrdb.EstadoCambio) {
      return _iz4pjrdb.EstadoCambio.fromJson(data) as T;
    }
    if (t == _intanm33.EstadoExtra) {
      return _intanm33.EstadoExtra.fromJson(data) as T;
    }
    if (t == _idtk9yjt.ExtraEvento) {
      return _idtk9yjt.ExtraEvento.fromJson(data) as T;
    }
    if (t == _ibi39pti.PortalCambio) {
      return _ibi39pti.PortalCambio.fromJson(data) as T;
    }
    if (t == _igs70vd3.QuoteChangeRequest) {
      return _igs70vd3.QuoteChangeRequest.fromJson(data) as T;
    }
    if (t == _i7alzqbf.ClienteDetalle) {
      return _i7alzqbf.ClienteDetalle.fromJson(data) as T;
    }
    if (t == _ifjmp15z.ClienteResumen) {
      return _ifjmp15z.ClienteResumen.fromJson(data) as T;
    }
    if (t == _iq85vlc4.EventClient) {
      return _iq85vlc4.EventClient.fromJson(data) as T;
    }
    if (t == _ivercdij.AetherException) {
      return _ivercdij.AetherException.fromJson(data) as T;
    }
    if (t == _ics8ijw6.EstadoEvento) {
      return _ics8ijw6.EstadoEvento.fromJson(data) as T;
    }
    if (t == _iq09ghc5.Event) {
      return _iq09ghc5.Event.fromJson(data) as T;
    }
    if (t == _indy3di7.EventDetail) {
      return _indy3di7.EventDetail.fromJson(data) as T;
    }
    if (t == _i41vm8xm.EventSummary) {
      return _i41vm8xm.EventSummary.fromJson(data) as T;
    }
    if (t == _iqh42odg.EventType) {
      return _iqh42odg.EventType.fromJson(data) as T;
    }
    if (t == _ibq7acxb.NuevoEvento) {
      return _ibq7acxb.NuevoEvento.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ivx5ebpd.CambioMapa) {
      return _ivx5ebpd.CambioMapa.fromJson(data) as T;
    }
    if (t == _i3s4ob97.ElementoMapa) {
      return _i3s4ob97.ElementoMapa.fromJson(data) as T;
    }
    if (t == _ime5cv55.EstadoRsvp) {
      return _ime5cv55.EstadoRsvp.fromJson(data) as T;
    }
    if (t == _inxh79pp.Guest) {
      return _inxh79pp.Guest.fromJson(data) as T;
    }
    if (t == _ikmfi55a.GuestCheckin) {
      return _ikmfi55a.GuestCheckin.fromJson(data) as T;
    }
    if (t == _i3ym8aza.Invitacion) {
      return _i3ym8aza.Invitacion.fromJson(data) as T;
    }
    if (t == _ikyfrqoi.InvitadoInfo) {
      return _ikyfrqoi.InvitadoInfo.fromJson(data) as T;
    }
    if (t == _izto0zyp.MesaEvento) {
      return _izto0zyp.MesaEvento.fromJson(data) as T;
    }
    if (t == _is7s3ymu.NuevoInvitado) {
      return _is7s3ymu.NuevoInvitado.fromJson(data) as T;
    }
    if (t == _ipxz3fnn.ResultadoCheckin) {
      return _ipxz3fnn.ResultadoCheckin.fromJson(data) as T;
    }
    if (t == _itydsmhs.MovimientoHistorial) {
      return _itydsmhs.MovimientoHistorial.fromJson(data) as T;
    }
    if (t == _ii0xy7s7.CargaArticulo) {
      return _ii0xy7s7.CargaArticulo.fromJson(data) as T;
    }
    if (t == _i936df2q.DisponibilidadArticulo) {
      return _i936df2q.DisponibilidadArticulo.fromJson(data) as T;
    }
    if (t == _iiy2iszd.InventoryItem) {
      return _iiy2iszd.InventoryItem.fromJson(data) as T;
    }
    if (t == _imhf6f1m.InventoryReservation) {
      return _imhf6f1m.InventoryReservation.fromJson(data) as T;
    }
    if (t == _i4rxixl0.EventModule) {
      return _i4rxixl0.EventModule.fromJson(data) as T;
    }
    if (t == _iu631wkh.ModuloPortal) {
      return _iu631wkh.ModuloPortal.fromJson(data) as T;
    }
    if (t == _i1cpljdb.PortalModulo) {
      return _i1cpljdb.PortalModulo.fromJson(data) as T;
    }
    if (t == _ihhspwg9.Notificacion) {
      return _ihhspwg9.Notificacion.fromJson(data) as T;
    }
    if (t == _ieh7k6ww.EstadoPago) {
      return _ieh7k6ww.EstadoPago.fromJson(data) as T;
    }
    if (t == _iekxjly3.EventPayment) {
      return _iekxjly3.EventPayment.fromJson(data) as T;
    }
    if (t == _iaq5my6s.PortalPago) {
      return _iaq5my6s.PortalPago.fromJson(data) as T;
    }
    if (t == _imo4jhrw.ResumenPagos) {
      return _imo4jhrw.ResumenPagos.fromJson(data) as T;
    }
    if (t == _iom3rwv9.PortalCita) {
      return _iom3rwv9.PortalCita.fromJson(data) as T;
    }
    if (t == _iky0dzqh.PortalEvent) {
      return _iky0dzqh.PortalEvent.fromJson(data) as T;
    }
    if (t == _ipilyohc.PortalLink) {
      return _ipilyohc.PortalLink.fromJson(data) as T;
    }
    if (t == _i6bn16bk.PortalPrograma) {
      return _i6bn16bk.PortalPrograma.fromJson(data) as T;
    }
    if (t == _inl9f9x4.ProgramItem) {
      return _inl9f9x4.ProgramItem.fromJson(data) as T;
    }
    if (t == _iaukd4dh.CampoCompleto) {
      return _iaukd4dh.CampoCompleto.fromJson(data) as T;
    }
    if (t == _idg6cbvu.CategoriaCompleta) {
      return _idg6cbvu.CategoriaCompleta.fromJson(data) as T;
    }
    if (t == _i3ol8swc.CotizacionDelEvento) {
      return _i3ol8swc.CotizacionDelEvento.fromJson(data) as T;
    }
    if (t == _ivyaz6rr.EstadoCotizacion) {
      return _ivyaz6rr.EstadoCotizacion.fromJson(data) as T;
    }
    if (t == _inil32ic.FormularioCompleto) {
      return _inil32ic.FormularioCompleto.fromJson(data) as T;
    }
    if (t == _i8bif7g3.PricingRule) {
      return _i8bif7g3.PricingRule.fromJson(data) as T;
    }
    if (t == _iait4rch.Quote) {
      return _iait4rch.Quote.fromJson(data) as T;
    }
    if (t == _ik8s2m73.QuoteCalculationRequest) {
      return _ik8s2m73.QuoteCalculationRequest.fromJson(data) as T;
    }
    if (t == _i57el1nf.QuoteCategory) {
      return _i57el1nf.QuoteCategory.fromJson(data) as T;
    }
    if (t == _id8x30rh.QuoteDetail) {
      return _id8x30rh.QuoteDetail.fromJson(data) as T;
    }
    if (t == _ixwwd44w.QuoteField) {
      return _ixwwd44w.QuoteField.fromJson(data) as T;
    }
    if (t == _iqn0gqap.QuoteForm) {
      return _iqn0gqap.QuoteForm.fromJson(data) as T;
    }
    if (t == _izgkc3y5.QuoteLine) {
      return _izgkc3y5.QuoteLine.fromJson(data) as T;
    }
    if (t == _ikdmxwmj.QuoteOption) {
      return _ikdmxwmj.QuoteOption.fromJson(data) as T;
    }
    if (t == _itvy3a0h.QuoteResult) {
      return _itvy3a0h.QuoteResult.fromJson(data) as T;
    }
    if (t == _iw6fjhvf.QuoteResultAdjustment) {
      return _iw6fjhvf.QuoteResultAdjustment.fromJson(data) as T;
    }
    if (t == _ijxh9enp.QuoteResultGroup) {
      return _ijxh9enp.QuoteResultGroup.fromJson(data) as T;
    }
    if (t == _ig7idhnw.QuoteResultLine) {
      return _ig7idhnw.QuoteResultLine.fromJson(data) as T;
    }
    if (t == _i3xhhcnk.RolCampo) {
      return _i3xhhcnk.RolCampo.fromJson(data) as T;
    }
    if (t == _i0c8axp1.SeleccionCampo) {
      return _i0c8axp1.SeleccionCampo.fromJson(data) as T;
    }
    if (t == _i16okwy3.TipoCampo) {
      return _i16okwy3.TipoCampo.fromJson(data) as T;
    }
    if (t == _ibknuez2.TipoPricingRule) {
      return _ibknuez2.TipoPricingRule.fromJson(data) as T;
    }
    if (t == _irft92tb.UnidadCobro) {
      return _irft92tb.UnidadCobro.fromJson(data) as T;
    }
    if (t == _iiyflkww.CategoriaPublica) {
      return _iiyflkww.CategoriaPublica.fromJson(data) as T;
    }
    if (t == _iqbj11m2.OpcionPublica) {
      return _iqbj11m2.OpcionPublica.fromJson(data) as T;
    }
    if (t == _ixbsb5ow.RegistroInfo) {
      return _ixbsb5ow.RegistroInfo.fromJson(data) as T;
    }
    if (t == _itzvd3du.RegistroProspecto) {
      return _itzvd3du.RegistroProspecto.fromJson(data) as T;
    }
    if (t == _iyrb2u8u.SitioPublico) {
      return _iyrb2u8u.SitioPublico.fromJson(data) as T;
    }
    if (t == _iv5q0x8t.TipoEventoPublico) {
      return _iv5q0x8t.TipoEventoPublico.fromJson(data) as T;
    }
    if (t == _im77vymh.CostosEvento) {
      return _im77vymh.CostosEvento.fromJson(data) as T;
    }
    if (t == _ih0olfkz.EventCost) {
      return _ih0olfkz.EventCost.fromJson(data) as T;
    }
    if (t == _isrrizqd.RentabilidadCategoria) {
      return _isrrizqd.RentabilidadCategoria.fromJson(data) as T;
    }
    if (t == _i3k4bv3q.RentabilidadEvento) {
      return _i3k4bv3q.RentabilidadEvento.fromJson(data) as T;
    }
    if (t == _indk6jky.ProximoEvento) {
      return _indk6jky.ProximoEvento.fromJson(data) as T;
    }
    if (t == _id9l33lp.TableroResumen) {
      return _id9l33lp.TableroResumen.fromJson(data) as T;
    }
    if (t == _imswjo5r.EventTask) {
      return _imswjo5r.EventTask.fromJson(data) as T;
    }
    if (t == _iqyf0d7h.PortalTarea) {
      return _iqyf0d7h.PortalTarea.fromJson(data) as T;
    }
    if (t == _ixa2j5f1.AjustesTenant) {
      return _ixa2j5f1.AjustesTenant.fromJson(data) as T;
    }
    if (t == _ip9d2j10.FaqItem) {
      return _ip9d2j10.FaqItem.fromJson(data) as T;
    }
    if (t == _iz8on7vb.FotoGaleria) {
      return _iz8on7vb.FotoGaleria.fromJson(data) as T;
    }
    if (t == _i6phs3wa.PasoSitio) {
      return _i6phs3wa.PasoSitio.fromJson(data) as T;
    }
    if (t == _iyfvcdpf.PlaneadorResumen) {
      return _iyfvcdpf.PlaneadorResumen.fromJson(data) as T;
    }
    if (t == _iyr3mkbb.ResenaSitio) {
      return _iyr3mkbb.ResenaSitio.fromJson(data) as T;
    }
    if (t == _ioi3f3z7.Tenant) {
      return _ioi3f3z7.Tenant.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _ife0g4h7.PermisosUsuario) {
      return _ife0g4h7.PermisosUsuario.fromJson(data) as T;
    }
    if (t == _ii2q487v.Role) {
      return _ii2q487v.Role.fromJson(data) as T;
    }
    if (t == _ielje5t8.EstadoMensaje) {
      return _ielje5t8.EstadoMensaje.fromJson(data) as T;
    }
    if (t == _ia7484zq.WhatsappMessage) {
      return _ia7484zq.WhatsappMessage.fromJson(data) as T;
    }
    if (t == _isc.getType<_ijfqxsd8.Appointment?>()) {
      return (data != null ? _ijfqxsd8.Appointment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itjjiqwa.CitaInfo?>()) {
      return (data != null ? _itjjiqwa.CitaInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifq9xnpy.ClosedDay?>()) {
      return (data != null ? _ifq9xnpy.ClosedDay.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iimxu4rq.ConfirmacionCita?>()) {
      return (data != null ? _iimxu4rq.ConfirmacionCita.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic5d8yma.EstadoCita?>()) {
      return (data != null ? _ic5d8yma.EstadoCita.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i92wt79w.TipoCita?>()) {
      return (data != null ? _i92wt79w.TipoCita.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inas0diz.Announcement?>()) {
      return (data != null ? _inas0diz.Announcement.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihg11vp8.PortalAviso?>()) {
      return (data != null ? _ihg11vp8.PortalAviso.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iicnzyhk.FotoPorSubir?>()) {
      return (data != null ? _iicnzyhk.FotoPorSubir.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irpmza1e.AuditLog?>()) {
      return (data != null ? _irpmza1e.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_indhdyzv.MarcaTenant?>()) {
      return (data != null ? _indhdyzv.MarcaTenant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iz4pjrdb.EstadoCambio?>()) {
      return (data != null ? _iz4pjrdb.EstadoCambio.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_intanm33.EstadoExtra?>()) {
      return (data != null ? _intanm33.EstadoExtra.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idtk9yjt.ExtraEvento?>()) {
      return (data != null ? _idtk9yjt.ExtraEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibi39pti.PortalCambio?>()) {
      return (data != null ? _ibi39pti.PortalCambio.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igs70vd3.QuoteChangeRequest?>()) {
      return (data != null ? _igs70vd3.QuoteChangeRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7alzqbf.ClienteDetalle?>()) {
      return (data != null ? _i7alzqbf.ClienteDetalle.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifjmp15z.ClienteResumen?>()) {
      return (data != null ? _ifjmp15z.ClienteResumen.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq85vlc4.EventClient?>()) {
      return (data != null ? _iq85vlc4.EventClient.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivercdij.AetherException?>()) {
      return (data != null ? _ivercdij.AetherException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ics8ijw6.EstadoEvento?>()) {
      return (data != null ? _ics8ijw6.EstadoEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq09ghc5.Event?>()) {
      return (data != null ? _iq09ghc5.Event.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_indy3di7.EventDetail?>()) {
      return (data != null ? _indy3di7.EventDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i41vm8xm.EventSummary?>()) {
      return (data != null ? _i41vm8xm.EventSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqh42odg.EventType?>()) {
      return (data != null ? _iqh42odg.EventType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibq7acxb.NuevoEvento?>()) {
      return (data != null ? _ibq7acxb.NuevoEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivx5ebpd.CambioMapa?>()) {
      return (data != null ? _ivx5ebpd.CambioMapa.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3s4ob97.ElementoMapa?>()) {
      return (data != null ? _i3s4ob97.ElementoMapa.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ime5cv55.EstadoRsvp?>()) {
      return (data != null ? _ime5cv55.EstadoRsvp.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inxh79pp.Guest?>()) {
      return (data != null ? _inxh79pp.Guest.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikmfi55a.GuestCheckin?>()) {
      return (data != null ? _ikmfi55a.GuestCheckin.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3ym8aza.Invitacion?>()) {
      return (data != null ? _i3ym8aza.Invitacion.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikyfrqoi.InvitadoInfo?>()) {
      return (data != null ? _ikyfrqoi.InvitadoInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izto0zyp.MesaEvento?>()) {
      return (data != null ? _izto0zyp.MesaEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is7s3ymu.NuevoInvitado?>()) {
      return (data != null ? _is7s3ymu.NuevoInvitado.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipxz3fnn.ResultadoCheckin?>()) {
      return (data != null ? _ipxz3fnn.ResultadoCheckin.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itydsmhs.MovimientoHistorial?>()) {
      return (data != null
              ? _itydsmhs.MovimientoHistorial.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii0xy7s7.CargaArticulo?>()) {
      return (data != null ? _ii0xy7s7.CargaArticulo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i936df2q.DisponibilidadArticulo?>()) {
      return (data != null
              ? _i936df2q.DisponibilidadArticulo.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiy2iszd.InventoryItem?>()) {
      return (data != null ? _iiy2iszd.InventoryItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imhf6f1m.InventoryReservation?>()) {
      return (data != null
              ? _imhf6f1m.InventoryReservation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4rxixl0.EventModule?>()) {
      return (data != null ? _i4rxixl0.EventModule.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu631wkh.ModuloPortal?>()) {
      return (data != null ? _iu631wkh.ModuloPortal.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1cpljdb.PortalModulo?>()) {
      return (data != null ? _i1cpljdb.PortalModulo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihhspwg9.Notificacion?>()) {
      return (data != null ? _ihhspwg9.Notificacion.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieh7k6ww.EstadoPago?>()) {
      return (data != null ? _ieh7k6ww.EstadoPago.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iekxjly3.EventPayment?>()) {
      return (data != null ? _iekxjly3.EventPayment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaq5my6s.PortalPago?>()) {
      return (data != null ? _iaq5my6s.PortalPago.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imo4jhrw.ResumenPagos?>()) {
      return (data != null ? _imo4jhrw.ResumenPagos.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iom3rwv9.PortalCita?>()) {
      return (data != null ? _iom3rwv9.PortalCita.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iky0dzqh.PortalEvent?>()) {
      return (data != null ? _iky0dzqh.PortalEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipilyohc.PortalLink?>()) {
      return (data != null ? _ipilyohc.PortalLink.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6bn16bk.PortalPrograma?>()) {
      return (data != null ? _i6bn16bk.PortalPrograma.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inl9f9x4.ProgramItem?>()) {
      return (data != null ? _inl9f9x4.ProgramItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaukd4dh.CampoCompleto?>()) {
      return (data != null ? _iaukd4dh.CampoCompleto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idg6cbvu.CategoriaCompleta?>()) {
      return (data != null ? _idg6cbvu.CategoriaCompleta.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3ol8swc.CotizacionDelEvento?>()) {
      return (data != null
              ? _i3ol8swc.CotizacionDelEvento.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivyaz6rr.EstadoCotizacion?>()) {
      return (data != null ? _ivyaz6rr.EstadoCotizacion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inil32ic.FormularioCompleto?>()) {
      return (data != null ? _inil32ic.FormularioCompleto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8bif7g3.PricingRule?>()) {
      return (data != null ? _i8bif7g3.PricingRule.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iait4rch.Quote?>()) {
      return (data != null ? _iait4rch.Quote.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ik8s2m73.QuoteCalculationRequest?>()) {
      return (data != null
              ? _ik8s2m73.QuoteCalculationRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i57el1nf.QuoteCategory?>()) {
      return (data != null ? _i57el1nf.QuoteCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id8x30rh.QuoteDetail?>()) {
      return (data != null ? _id8x30rh.QuoteDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixwwd44w.QuoteField?>()) {
      return (data != null ? _ixwwd44w.QuoteField.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqn0gqap.QuoteForm?>()) {
      return (data != null ? _iqn0gqap.QuoteForm.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izgkc3y5.QuoteLine?>()) {
      return (data != null ? _izgkc3y5.QuoteLine.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikdmxwmj.QuoteOption?>()) {
      return (data != null ? _ikdmxwmj.QuoteOption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itvy3a0h.QuoteResult?>()) {
      return (data != null ? _itvy3a0h.QuoteResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw6fjhvf.QuoteResultAdjustment?>()) {
      return (data != null
              ? _iw6fjhvf.QuoteResultAdjustment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijxh9enp.QuoteResultGroup?>()) {
      return (data != null ? _ijxh9enp.QuoteResultGroup.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig7idhnw.QuoteResultLine?>()) {
      return (data != null ? _ig7idhnw.QuoteResultLine.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3xhhcnk.RolCampo?>()) {
      return (data != null ? _i3xhhcnk.RolCampo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0c8axp1.SeleccionCampo?>()) {
      return (data != null ? _i0c8axp1.SeleccionCampo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i16okwy3.TipoCampo?>()) {
      return (data != null ? _i16okwy3.TipoCampo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibknuez2.TipoPricingRule?>()) {
      return (data != null ? _ibknuez2.TipoPricingRule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irft92tb.UnidadCobro?>()) {
      return (data != null ? _irft92tb.UnidadCobro.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiyflkww.CategoriaPublica?>()) {
      return (data != null ? _iiyflkww.CategoriaPublica.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqbj11m2.OpcionPublica?>()) {
      return (data != null ? _iqbj11m2.OpcionPublica.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixbsb5ow.RegistroInfo?>()) {
      return (data != null ? _ixbsb5ow.RegistroInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itzvd3du.RegistroProspecto?>()) {
      return (data != null ? _itzvd3du.RegistroProspecto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyrb2u8u.SitioPublico?>()) {
      return (data != null ? _iyrb2u8u.SitioPublico.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv5q0x8t.TipoEventoPublico?>()) {
      return (data != null ? _iv5q0x8t.TipoEventoPublico.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im77vymh.CostosEvento?>()) {
      return (data != null ? _im77vymh.CostosEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih0olfkz.EventCost?>()) {
      return (data != null ? _ih0olfkz.EventCost.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isrrizqd.RentabilidadCategoria?>()) {
      return (data != null
              ? _isrrizqd.RentabilidadCategoria.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3k4bv3q.RentabilidadEvento?>()) {
      return (data != null ? _i3k4bv3q.RentabilidadEvento.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_indk6jky.ProximoEvento?>()) {
      return (data != null ? _indk6jky.ProximoEvento.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id9l33lp.TableroResumen?>()) {
      return (data != null ? _id9l33lp.TableroResumen.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imswjo5r.EventTask?>()) {
      return (data != null ? _imswjo5r.EventTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqyf0d7h.PortalTarea?>()) {
      return (data != null ? _iqyf0d7h.PortalTarea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixa2j5f1.AjustesTenant?>()) {
      return (data != null ? _ixa2j5f1.AjustesTenant.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip9d2j10.FaqItem?>()) {
      return (data != null ? _ip9d2j10.FaqItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iz8on7vb.FotoGaleria?>()) {
      return (data != null ? _iz8on7vb.FotoGaleria.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6phs3wa.PasoSitio?>()) {
      return (data != null ? _i6phs3wa.PasoSitio.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyfvcdpf.PlaneadorResumen?>()) {
      return (data != null ? _iyfvcdpf.PlaneadorResumen.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyr3mkbb.ResenaSitio?>()) {
      return (data != null ? _iyr3mkbb.ResenaSitio.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ioi3f3z7.Tenant?>()) {
      return (data != null ? _ioi3f3z7.Tenant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ife0g4h7.PermisosUsuario?>()) {
      return (data != null ? _ife0g4h7.PermisosUsuario.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii2q487v.Role?>()) {
      return (data != null ? _ii2q487v.Role.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ielje5t8.EstadoMensaje?>()) {
      return (data != null ? _ielje5t8.EstadoMensaje.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ia7484zq.WhatsappMessage?>()) {
      return (data != null ? _ia7484zq.WhatsappMessage.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == _isc.getType<List<_isc.UuidValue>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_isc.UuidValue>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_i41vm8xm.EventSummary>) {
      return (data as List)
              .map((e) => deserialize<_i41vm8xm.EventSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ijfqxsd8.Appointment>) {
      return (data as List)
              .map((e) => deserialize<_ijfqxsd8.Appointment>(e))
              .toList()
          as T;
    }
    if (t == List<_i0c8axp1.SeleccionCampo>) {
      return (data as List)
              .map((e) => deserialize<_i0c8axp1.SeleccionCampo>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i0c8axp1.SeleccionCampo>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i0c8axp1.SeleccionCampo>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i6bn16bk.PortalPrograma>) {
      return (data as List)
              .map((e) => deserialize<_i6bn16bk.PortalPrograma>(e))
              .toList()
          as T;
    }
    if (t == List<_iekxjly3.EventPayment>) {
      return (data as List)
              .map((e) => deserialize<_iekxjly3.EventPayment>(e))
              .toList()
          as T;
    }
    if (t == List<_idtk9yjt.ExtraEvento>) {
      return (data as List)
              .map((e) => deserialize<_idtk9yjt.ExtraEvento>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_idtk9yjt.ExtraEvento>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_idtk9yjt.ExtraEvento>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ihg11vp8.PortalAviso>) {
      return (data as List)
              .map((e) => deserialize<_ihg11vp8.PortalAviso>(e))
              .toList()
          as T;
    }
    if (t == List<_iqyf0d7h.PortalTarea>) {
      return (data as List)
              .map((e) => deserialize<_iqyf0d7h.PortalTarea>(e))
              .toList()
          as T;
    }
    if (t == List<_iaq5my6s.PortalPago>) {
      return (data as List)
              .map((e) => deserialize<_iaq5my6s.PortalPago>(e))
              .toList()
          as T;
    }
    if (t == List<_i1cpljdb.PortalModulo>) {
      return (data as List)
              .map((e) => deserialize<_i1cpljdb.PortalModulo>(e))
              .toList()
          as T;
    }
    if (t == List<_iom3rwv9.PortalCita>) {
      return (data as List)
              .map((e) => deserialize<_iom3rwv9.PortalCita>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iom3rwv9.PortalCita>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iom3rwv9.PortalCita>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ikdmxwmj.QuoteOption>) {
      return (data as List)
              .map((e) => deserialize<_ikdmxwmj.QuoteOption>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, int>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<int>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_iaukd4dh.CampoCompleto>) {
      return (data as List)
              .map((e) => deserialize<_iaukd4dh.CampoCompleto>(e))
              .toList()
          as T;
    }
    if (t == List<_idg6cbvu.CategoriaCompleta>) {
      return (data as List)
              .map((e) => deserialize<_idg6cbvu.CategoriaCompleta>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _isc.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == Map<String, _isc.UuidValue>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<_isc.UuidValue>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, List<_isc.UuidValue>>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<List<_isc.UuidValue>>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, Map<String, int>>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<Map<String, int>>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, List<String>>) {
      return (data as Map).map(
            (k, v) =>
                MapEntry(deserialize<String>(k), deserialize<List<String>>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, List<String>>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) => MapEntry(
                    deserialize<String>(k),
                    deserialize<List<String>>(v),
                  ),
                )
              : null)
          as T;
    }
    if (t == List<_iw6fjhvf.QuoteResultAdjustment>) {
      return (data as List)
              .map((e) => deserialize<_iw6fjhvf.QuoteResultAdjustment>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iw6fjhvf.QuoteResultAdjustment>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iw6fjhvf.QuoteResultAdjustment>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_izgkc3y5.QuoteLine>) {
      return (data as List)
              .map((e) => deserialize<_izgkc3y5.QuoteLine>(e))
              .toList()
          as T;
    }
    if (t == List<_ig7idhnw.QuoteResultLine>) {
      return (data as List)
              .map((e) => deserialize<_ig7idhnw.QuoteResultLine>(e))
              .toList()
          as T;
    }
    if (t == List<_ijxh9enp.QuoteResultGroup>) {
      return (data as List)
              .map((e) => deserialize<_ijxh9enp.QuoteResultGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_iqbj11m2.OpcionPublica>) {
      return (data as List)
              .map((e) => deserialize<_iqbj11m2.OpcionPublica>(e))
              .toList()
          as T;
    }
    if (t == List<_iv5q0x8t.TipoEventoPublico>) {
      return (data as List)
              .map((e) => deserialize<_iv5q0x8t.TipoEventoPublico>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iv5q0x8t.TipoEventoPublico>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iv5q0x8t.TipoEventoPublico>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ip9d2j10.FaqItem>) {
      return (data as List)
              .map((e) => deserialize<_ip9d2j10.FaqItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iyr3mkbb.ResenaSitio>) {
      return (data as List)
              .map((e) => deserialize<_iyr3mkbb.ResenaSitio>(e))
              .toList()
          as T;
    }
    if (t == List<_iz8on7vb.FotoGaleria>) {
      return (data as List)
              .map((e) => deserialize<_iz8on7vb.FotoGaleria>(e))
              .toList()
          as T;
    }
    if (t == List<_i6phs3wa.PasoSitio>) {
      return (data as List)
              .map((e) => deserialize<_i6phs3wa.PasoSitio>(e))
              .toList()
          as T;
    }
    if (t == List<_ih0olfkz.EventCost>) {
      return (data as List)
              .map((e) => deserialize<_ih0olfkz.EventCost>(e))
              .toList()
          as T;
    }
    if (t == List<_indk6jky.ProximoEvento>) {
      return (data as List)
              .map((e) => deserialize<_indk6jky.ProximoEvento>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iyr3mkbb.ResenaSitio>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iyr3mkbb.ResenaSitio>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == _isc.getType<List<_iz8on7vb.FotoGaleria>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iz8on7vb.FotoGaleria>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == _isc.getType<List<_i6phs3wa.PasoSitio>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i6phs3wa.PasoSitio>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == _isc.getType<List<_ip9d2j10.FaqItem>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ip9d2j10.FaqItem>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iey7h4bh.CitaInfo>) {
      return (data as List)
              .map((e) => deserialize<_iey7h4bh.CitaInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i7nbl7o3.ClosedDay>) {
      return (data as List)
              .map((e) => deserialize<_i7nbl7o3.ClosedDay>(e))
              .toList()
          as T;
    }
    if (t == List<_il1fg716.Announcement>) {
      return (data as List)
              .map((e) => deserialize<_il1fg716.Announcement>(e))
              .toList()
          as T;
    }
    if (t == List<_izyhwv98.ExtraEvento>) {
      return (data as List)
              .map((e) => deserialize<_izyhwv98.ExtraEvento>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iw3gl3t4.QuoteChangeRequest>) {
      return (data as List)
              .map((e) => deserialize<_iw3gl3t4.QuoteChangeRequest>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, int>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<int>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_itdv92bm.ClienteResumen>) {
      return (data as List)
              .map((e) => deserialize<_itdv92bm.ClienteResumen>(e))
              .toList()
          as T;
    }
    if (t == List<_ih14735f.EventSummary>) {
      return (data as List)
              .map((e) => deserialize<_ih14735f.EventSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ijd8uknz.EventType>) {
      return (data as List)
              .map((e) => deserialize<_ijd8uknz.EventType>(e))
              .toList()
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_iw2u6jcj.InvitadoInfo>) {
      return (data as List)
              .map((e) => deserialize<_iw2u6jcj.InvitadoInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i1wxf7fx.NuevoInvitado>) {
      return (data as List)
              .map((e) => deserialize<_i1wxf7fx.NuevoInvitado>(e))
              .toList()
          as T;
    }
    if (t == List<_icpx3cfv.MesaEvento>) {
      return (data as List)
              .map((e) => deserialize<_icpx3cfv.MesaEvento>(e))
              .toList()
          as T;
    }
    if (t == List<_idi6009p.CambioMapa>) {
      return (data as List)
              .map((e) => deserialize<_idi6009p.CambioMapa>(e))
              .toList()
          as T;
    }
    if (t == List<_i7dbxsfy.ElementoMapa>) {
      return (data as List)
              .map((e) => deserialize<_i7dbxsfy.ElementoMapa>(e))
              .toList()
          as T;
    }
    if (t == List<_i7xxv0u7.MovimientoHistorial>) {
      return (data as List)
              .map((e) => deserialize<_i7xxv0u7.MovimientoHistorial>(e))
              .toList()
          as T;
    }
    if (t == List<_ibaykli1.DisponibilidadArticulo>) {
      return (data as List)
              .map((e) => deserialize<_ibaykli1.DisponibilidadArticulo>(e))
              .toList()
          as T;
    }
    if (t == List<_i6jhe3v8.CargaArticulo>) {
      return (data as List)
              .map((e) => deserialize<_i6jhe3v8.CargaArticulo>(e))
              .toList()
          as T;
    }
    if (t == List<_iomqz97e.EventModule>) {
      return (data as List)
              .map((e) => deserialize<_iomqz97e.EventModule>(e))
              .toList()
          as T;
    }
    if (t == List<_ihsjtg7s.Notificacion>) {
      return (data as List)
              .map((e) => deserialize<_ihsjtg7s.Notificacion>(e))
              .toList()
          as T;
    }
    if (t == List<_ic40fkjw.ProgramItem>) {
      return (data as List)
              .map((e) => deserialize<_ic40fkjw.ProgramItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ihat2iqi.QuoteForm>) {
      return (data as List)
              .map((e) => deserialize<_ihat2iqi.QuoteForm>(e))
              .toList()
          as T;
    }
    if (t == List<_iw8e8doo.CategoriaCompleta>) {
      return (data as List)
              .map((e) => deserialize<_iw8e8doo.CategoriaCompleta>(e))
              .toList()
          as T;
    }
    if (t == List<_i63czlip.SeleccionCampo>) {
      return (data as List)
              .map((e) => deserialize<_i63czlip.SeleccionCampo>(e))
              .toList()
          as T;
    }
    if (t == List<_iphg37d0.QuoteDetail>) {
      return (data as List)
              .map((e) => deserialize<_iphg37d0.QuoteDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i9n0droq.QuoteResultAdjustment>) {
      return (data as List)
              .map((e) => deserialize<_i9n0droq.QuoteResultAdjustment>(e))
              .toList()
          as T;
    }
    if (t == List<_icrvlqkw.PricingRule>) {
      return (data as List)
              .map((e) => deserialize<_icrvlqkw.PricingRule>(e))
              .toList()
          as T;
    }
    if (t == List<_i3j7p347.CategoriaPublica>) {
      return (data as List)
              .map((e) => deserialize<_i3j7p347.CategoriaPublica>(e))
              .toList()
          as T;
    }
    if (t == List<DateTime>) {
      return (data as List).map((e) => deserialize<DateTime>(e)).toList() as T;
    }
    if (t == List<_is6ryc1g.RentabilidadEvento>) {
      return (data as List)
              .map((e) => deserialize<_is6ryc1g.RentabilidadEvento>(e))
              .toList()
          as T;
    }
    if (t == List<_i5qax756.RentabilidadCategoria>) {
      return (data as List)
              .map((e) => deserialize<_i5qax756.RentabilidadCategoria>(e))
              .toList()
          as T;
    }
    if (t == List<_icjhlcs3.EventTask>) {
      return (data as List)
              .map((e) => deserialize<_icjhlcs3.EventTask>(e))
              .toList()
          as T;
    }
    if (t == List<_inb8gz3w.PlaneadorResumen>) {
      return (data as List)
              .map((e) => deserialize<_inb8gz3w.PlaneadorResumen>(e))
              .toList()
          as T;
    }
    if (t == List<_ixtuw7mm.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_ixtuw7mm.AppUser>(e))
              .toList()
          as T;
    }
    try {
      return _iaic.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacc.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ijfqxsd8.Appointment => 'Appointment',
      _itjjiqwa.CitaInfo => 'CitaInfo',
      _ifq9xnpy.ClosedDay => 'ClosedDay',
      _iimxu4rq.ConfirmacionCita => 'ConfirmacionCita',
      _ic5d8yma.EstadoCita => 'EstadoCita',
      _i92wt79w.TipoCita => 'TipoCita',
      _inas0diz.Announcement => 'Announcement',
      _ihg11vp8.PortalAviso => 'PortalAviso',
      _iicnzyhk.FotoPorSubir => 'FotoPorSubir',
      _irpmza1e.AuditLog => 'AuditLog',
      _indhdyzv.MarcaTenant => 'MarcaTenant',
      _iz4pjrdb.EstadoCambio => 'EstadoCambio',
      _intanm33.EstadoExtra => 'EstadoExtra',
      _idtk9yjt.ExtraEvento => 'ExtraEvento',
      _ibi39pti.PortalCambio => 'PortalCambio',
      _igs70vd3.QuoteChangeRequest => 'QuoteChangeRequest',
      _i7alzqbf.ClienteDetalle => 'ClienteDetalle',
      _ifjmp15z.ClienteResumen => 'ClienteResumen',
      _iq85vlc4.EventClient => 'EventClient',
      _ivercdij.AetherException => 'AetherException',
      _ics8ijw6.EstadoEvento => 'EstadoEvento',
      _iq09ghc5.Event => 'Event',
      _indy3di7.EventDetail => 'EventDetail',
      _i41vm8xm.EventSummary => 'EventSummary',
      _iqh42odg.EventType => 'EventType',
      _ibq7acxb.NuevoEvento => 'NuevoEvento',
      _izw8z7ou.Greeting => 'Greeting',
      _ivx5ebpd.CambioMapa => 'CambioMapa',
      _i3s4ob97.ElementoMapa => 'ElementoMapa',
      _ime5cv55.EstadoRsvp => 'EstadoRsvp',
      _inxh79pp.Guest => 'Guest',
      _ikmfi55a.GuestCheckin => 'GuestCheckin',
      _i3ym8aza.Invitacion => 'Invitacion',
      _ikyfrqoi.InvitadoInfo => 'InvitadoInfo',
      _izto0zyp.MesaEvento => 'MesaEvento',
      _is7s3ymu.NuevoInvitado => 'NuevoInvitado',
      _ipxz3fnn.ResultadoCheckin => 'ResultadoCheckin',
      _itydsmhs.MovimientoHistorial => 'MovimientoHistorial',
      _ii0xy7s7.CargaArticulo => 'CargaArticulo',
      _i936df2q.DisponibilidadArticulo => 'DisponibilidadArticulo',
      _iiy2iszd.InventoryItem => 'InventoryItem',
      _imhf6f1m.InventoryReservation => 'InventoryReservation',
      _i4rxixl0.EventModule => 'EventModule',
      _iu631wkh.ModuloPortal => 'ModuloPortal',
      _i1cpljdb.PortalModulo => 'PortalModulo',
      _ihhspwg9.Notificacion => 'Notificacion',
      _ieh7k6ww.EstadoPago => 'EstadoPago',
      _iekxjly3.EventPayment => 'EventPayment',
      _iaq5my6s.PortalPago => 'PortalPago',
      _imo4jhrw.ResumenPagos => 'ResumenPagos',
      _iom3rwv9.PortalCita => 'PortalCita',
      _iky0dzqh.PortalEvent => 'PortalEvent',
      _ipilyohc.PortalLink => 'PortalLink',
      _i6bn16bk.PortalPrograma => 'PortalPrograma',
      _inl9f9x4.ProgramItem => 'ProgramItem',
      _iaukd4dh.CampoCompleto => 'CampoCompleto',
      _idg6cbvu.CategoriaCompleta => 'CategoriaCompleta',
      _i3ol8swc.CotizacionDelEvento => 'CotizacionDelEvento',
      _ivyaz6rr.EstadoCotizacion => 'EstadoCotizacion',
      _inil32ic.FormularioCompleto => 'FormularioCompleto',
      _i8bif7g3.PricingRule => 'PricingRule',
      _iait4rch.Quote => 'Quote',
      _ik8s2m73.QuoteCalculationRequest => 'QuoteCalculationRequest',
      _i57el1nf.QuoteCategory => 'QuoteCategory',
      _id8x30rh.QuoteDetail => 'QuoteDetail',
      _ixwwd44w.QuoteField => 'QuoteField',
      _iqn0gqap.QuoteForm => 'QuoteForm',
      _izgkc3y5.QuoteLine => 'QuoteLine',
      _ikdmxwmj.QuoteOption => 'QuoteOption',
      _itvy3a0h.QuoteResult => 'QuoteResult',
      _iw6fjhvf.QuoteResultAdjustment => 'QuoteResultAdjustment',
      _ijxh9enp.QuoteResultGroup => 'QuoteResultGroup',
      _ig7idhnw.QuoteResultLine => 'QuoteResultLine',
      _i3xhhcnk.RolCampo => 'RolCampo',
      _i0c8axp1.SeleccionCampo => 'SeleccionCampo',
      _i16okwy3.TipoCampo => 'TipoCampo',
      _ibknuez2.TipoPricingRule => 'TipoPricingRule',
      _irft92tb.UnidadCobro => 'UnidadCobro',
      _iiyflkww.CategoriaPublica => 'CategoriaPublica',
      _iqbj11m2.OpcionPublica => 'OpcionPublica',
      _ixbsb5ow.RegistroInfo => 'RegistroInfo',
      _itzvd3du.RegistroProspecto => 'RegistroProspecto',
      _iyrb2u8u.SitioPublico => 'SitioPublico',
      _iv5q0x8t.TipoEventoPublico => 'TipoEventoPublico',
      _im77vymh.CostosEvento => 'CostosEvento',
      _ih0olfkz.EventCost => 'EventCost',
      _isrrizqd.RentabilidadCategoria => 'RentabilidadCategoria',
      _i3k4bv3q.RentabilidadEvento => 'RentabilidadEvento',
      _indk6jky.ProximoEvento => 'ProximoEvento',
      _id9l33lp.TableroResumen => 'TableroResumen',
      _imswjo5r.EventTask => 'EventTask',
      _iqyf0d7h.PortalTarea => 'PortalTarea',
      _ixa2j5f1.AjustesTenant => 'AjustesTenant',
      _ip9d2j10.FaqItem => 'FaqItem',
      _iz8on7vb.FotoGaleria => 'FotoGaleria',
      _i6phs3wa.PasoSitio => 'PasoSitio',
      _iyfvcdpf.PlaneadorResumen => 'PlaneadorResumen',
      _iyr3mkbb.ResenaSitio => 'ResenaSitio',
      _ioi3f3z7.Tenant => 'Tenant',
      _iczy18ft.AppUser => 'AppUser',
      _ife0g4h7.PermisosUsuario => 'PermisosUsuario',
      _ii2q487v.Role => 'Role',
      _ielje5t8.EstadoMensaje => 'EstadoMensaje',
      _ia7484zq.WhatsappMessage => 'WhatsappMessage',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('aether.', '');
    }

    switch (data) {
      case _ijfqxsd8.Appointment():
        return 'Appointment';
      case _itjjiqwa.CitaInfo():
        return 'CitaInfo';
      case _ifq9xnpy.ClosedDay():
        return 'ClosedDay';
      case _iimxu4rq.ConfirmacionCita():
        return 'ConfirmacionCita';
      case _ic5d8yma.EstadoCita():
        return 'EstadoCita';
      case _i92wt79w.TipoCita():
        return 'TipoCita';
      case _inas0diz.Announcement():
        return 'Announcement';
      case _ihg11vp8.PortalAviso():
        return 'PortalAviso';
      case _iicnzyhk.FotoPorSubir():
        return 'FotoPorSubir';
      case _irpmza1e.AuditLog():
        return 'AuditLog';
      case _indhdyzv.MarcaTenant():
        return 'MarcaTenant';
      case _iz4pjrdb.EstadoCambio():
        return 'EstadoCambio';
      case _intanm33.EstadoExtra():
        return 'EstadoExtra';
      case _idtk9yjt.ExtraEvento():
        return 'ExtraEvento';
      case _ibi39pti.PortalCambio():
        return 'PortalCambio';
      case _igs70vd3.QuoteChangeRequest():
        return 'QuoteChangeRequest';
      case _i7alzqbf.ClienteDetalle():
        return 'ClienteDetalle';
      case _ifjmp15z.ClienteResumen():
        return 'ClienteResumen';
      case _iq85vlc4.EventClient():
        return 'EventClient';
      case _ivercdij.AetherException():
        return 'AetherException';
      case _ics8ijw6.EstadoEvento():
        return 'EstadoEvento';
      case _iq09ghc5.Event():
        return 'Event';
      case _indy3di7.EventDetail():
        return 'EventDetail';
      case _i41vm8xm.EventSummary():
        return 'EventSummary';
      case _iqh42odg.EventType():
        return 'EventType';
      case _ibq7acxb.NuevoEvento():
        return 'NuevoEvento';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ivx5ebpd.CambioMapa():
        return 'CambioMapa';
      case _i3s4ob97.ElementoMapa():
        return 'ElementoMapa';
      case _ime5cv55.EstadoRsvp():
        return 'EstadoRsvp';
      case _inxh79pp.Guest():
        return 'Guest';
      case _ikmfi55a.GuestCheckin():
        return 'GuestCheckin';
      case _i3ym8aza.Invitacion():
        return 'Invitacion';
      case _ikyfrqoi.InvitadoInfo():
        return 'InvitadoInfo';
      case _izto0zyp.MesaEvento():
        return 'MesaEvento';
      case _is7s3ymu.NuevoInvitado():
        return 'NuevoInvitado';
      case _ipxz3fnn.ResultadoCheckin():
        return 'ResultadoCheckin';
      case _itydsmhs.MovimientoHistorial():
        return 'MovimientoHistorial';
      case _ii0xy7s7.CargaArticulo():
        return 'CargaArticulo';
      case _i936df2q.DisponibilidadArticulo():
        return 'DisponibilidadArticulo';
      case _iiy2iszd.InventoryItem():
        return 'InventoryItem';
      case _imhf6f1m.InventoryReservation():
        return 'InventoryReservation';
      case _i4rxixl0.EventModule():
        return 'EventModule';
      case _iu631wkh.ModuloPortal():
        return 'ModuloPortal';
      case _i1cpljdb.PortalModulo():
        return 'PortalModulo';
      case _ihhspwg9.Notificacion():
        return 'Notificacion';
      case _ieh7k6ww.EstadoPago():
        return 'EstadoPago';
      case _iekxjly3.EventPayment():
        return 'EventPayment';
      case _iaq5my6s.PortalPago():
        return 'PortalPago';
      case _imo4jhrw.ResumenPagos():
        return 'ResumenPagos';
      case _iom3rwv9.PortalCita():
        return 'PortalCita';
      case _iky0dzqh.PortalEvent():
        return 'PortalEvent';
      case _ipilyohc.PortalLink():
        return 'PortalLink';
      case _i6bn16bk.PortalPrograma():
        return 'PortalPrograma';
      case _inl9f9x4.ProgramItem():
        return 'ProgramItem';
      case _iaukd4dh.CampoCompleto():
        return 'CampoCompleto';
      case _idg6cbvu.CategoriaCompleta():
        return 'CategoriaCompleta';
      case _i3ol8swc.CotizacionDelEvento():
        return 'CotizacionDelEvento';
      case _ivyaz6rr.EstadoCotizacion():
        return 'EstadoCotizacion';
      case _inil32ic.FormularioCompleto():
        return 'FormularioCompleto';
      case _i8bif7g3.PricingRule():
        return 'PricingRule';
      case _iait4rch.Quote():
        return 'Quote';
      case _ik8s2m73.QuoteCalculationRequest():
        return 'QuoteCalculationRequest';
      case _i57el1nf.QuoteCategory():
        return 'QuoteCategory';
      case _id8x30rh.QuoteDetail():
        return 'QuoteDetail';
      case _ixwwd44w.QuoteField():
        return 'QuoteField';
      case _iqn0gqap.QuoteForm():
        return 'QuoteForm';
      case _izgkc3y5.QuoteLine():
        return 'QuoteLine';
      case _ikdmxwmj.QuoteOption():
        return 'QuoteOption';
      case _itvy3a0h.QuoteResult():
        return 'QuoteResult';
      case _iw6fjhvf.QuoteResultAdjustment():
        return 'QuoteResultAdjustment';
      case _ijxh9enp.QuoteResultGroup():
        return 'QuoteResultGroup';
      case _ig7idhnw.QuoteResultLine():
        return 'QuoteResultLine';
      case _i3xhhcnk.RolCampo():
        return 'RolCampo';
      case _i0c8axp1.SeleccionCampo():
        return 'SeleccionCampo';
      case _i16okwy3.TipoCampo():
        return 'TipoCampo';
      case _ibknuez2.TipoPricingRule():
        return 'TipoPricingRule';
      case _irft92tb.UnidadCobro():
        return 'UnidadCobro';
      case _iiyflkww.CategoriaPublica():
        return 'CategoriaPublica';
      case _iqbj11m2.OpcionPublica():
        return 'OpcionPublica';
      case _ixbsb5ow.RegistroInfo():
        return 'RegistroInfo';
      case _itzvd3du.RegistroProspecto():
        return 'RegistroProspecto';
      case _iyrb2u8u.SitioPublico():
        return 'SitioPublico';
      case _iv5q0x8t.TipoEventoPublico():
        return 'TipoEventoPublico';
      case _im77vymh.CostosEvento():
        return 'CostosEvento';
      case _ih0olfkz.EventCost():
        return 'EventCost';
      case _isrrizqd.RentabilidadCategoria():
        return 'RentabilidadCategoria';
      case _i3k4bv3q.RentabilidadEvento():
        return 'RentabilidadEvento';
      case _indk6jky.ProximoEvento():
        return 'ProximoEvento';
      case _id9l33lp.TableroResumen():
        return 'TableroResumen';
      case _imswjo5r.EventTask():
        return 'EventTask';
      case _iqyf0d7h.PortalTarea():
        return 'PortalTarea';
      case _ixa2j5f1.AjustesTenant():
        return 'AjustesTenant';
      case _ip9d2j10.FaqItem():
        return 'FaqItem';
      case _iz8on7vb.FotoGaleria():
        return 'FotoGaleria';
      case _i6phs3wa.PasoSitio():
        return 'PasoSitio';
      case _iyfvcdpf.PlaneadorResumen():
        return 'PlaneadorResumen';
      case _iyr3mkbb.ResenaSitio():
        return 'ResenaSitio';
      case _ioi3f3z7.Tenant():
        return 'Tenant';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _ife0g4h7.PermisosUsuario():
        return 'PermisosUsuario';
      case _ii2q487v.Role():
        return 'Role';
      case _ielje5t8.EstadoMensaje():
        return 'EstadoMensaje';
      case _ia7484zq.WhatsappMessage():
        return 'WhatsappMessage';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Appointment') {
      return deserialize<_ijfqxsd8.Appointment>(data['data']);
    }
    if (dataClassName == 'CitaInfo') {
      return deserialize<_itjjiqwa.CitaInfo>(data['data']);
    }
    if (dataClassName == 'ClosedDay') {
      return deserialize<_ifq9xnpy.ClosedDay>(data['data']);
    }
    if (dataClassName == 'ConfirmacionCita') {
      return deserialize<_iimxu4rq.ConfirmacionCita>(data['data']);
    }
    if (dataClassName == 'EstadoCita') {
      return deserialize<_ic5d8yma.EstadoCita>(data['data']);
    }
    if (dataClassName == 'TipoCita') {
      return deserialize<_i92wt79w.TipoCita>(data['data']);
    }
    if (dataClassName == 'Announcement') {
      return deserialize<_inas0diz.Announcement>(data['data']);
    }
    if (dataClassName == 'PortalAviso') {
      return deserialize<_ihg11vp8.PortalAviso>(data['data']);
    }
    if (dataClassName == 'FotoPorSubir') {
      return deserialize<_iicnzyhk.FotoPorSubir>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_irpmza1e.AuditLog>(data['data']);
    }
    if (dataClassName == 'MarcaTenant') {
      return deserialize<_indhdyzv.MarcaTenant>(data['data']);
    }
    if (dataClassName == 'EstadoCambio') {
      return deserialize<_iz4pjrdb.EstadoCambio>(data['data']);
    }
    if (dataClassName == 'EstadoExtra') {
      return deserialize<_intanm33.EstadoExtra>(data['data']);
    }
    if (dataClassName == 'ExtraEvento') {
      return deserialize<_idtk9yjt.ExtraEvento>(data['data']);
    }
    if (dataClassName == 'PortalCambio') {
      return deserialize<_ibi39pti.PortalCambio>(data['data']);
    }
    if (dataClassName == 'QuoteChangeRequest') {
      return deserialize<_igs70vd3.QuoteChangeRequest>(data['data']);
    }
    if (dataClassName == 'ClienteDetalle') {
      return deserialize<_i7alzqbf.ClienteDetalle>(data['data']);
    }
    if (dataClassName == 'ClienteResumen') {
      return deserialize<_ifjmp15z.ClienteResumen>(data['data']);
    }
    if (dataClassName == 'EventClient') {
      return deserialize<_iq85vlc4.EventClient>(data['data']);
    }
    if (dataClassName == 'AetherException') {
      return deserialize<_ivercdij.AetherException>(data['data']);
    }
    if (dataClassName == 'EstadoEvento') {
      return deserialize<_ics8ijw6.EstadoEvento>(data['data']);
    }
    if (dataClassName == 'Event') {
      return deserialize<_iq09ghc5.Event>(data['data']);
    }
    if (dataClassName == 'EventDetail') {
      return deserialize<_indy3di7.EventDetail>(data['data']);
    }
    if (dataClassName == 'EventSummary') {
      return deserialize<_i41vm8xm.EventSummary>(data['data']);
    }
    if (dataClassName == 'EventType') {
      return deserialize<_iqh42odg.EventType>(data['data']);
    }
    if (dataClassName == 'NuevoEvento') {
      return deserialize<_ibq7acxb.NuevoEvento>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'CambioMapa') {
      return deserialize<_ivx5ebpd.CambioMapa>(data['data']);
    }
    if (dataClassName == 'ElementoMapa') {
      return deserialize<_i3s4ob97.ElementoMapa>(data['data']);
    }
    if (dataClassName == 'EstadoRsvp') {
      return deserialize<_ime5cv55.EstadoRsvp>(data['data']);
    }
    if (dataClassName == 'Guest') {
      return deserialize<_inxh79pp.Guest>(data['data']);
    }
    if (dataClassName == 'GuestCheckin') {
      return deserialize<_ikmfi55a.GuestCheckin>(data['data']);
    }
    if (dataClassName == 'Invitacion') {
      return deserialize<_i3ym8aza.Invitacion>(data['data']);
    }
    if (dataClassName == 'InvitadoInfo') {
      return deserialize<_ikyfrqoi.InvitadoInfo>(data['data']);
    }
    if (dataClassName == 'MesaEvento') {
      return deserialize<_izto0zyp.MesaEvento>(data['data']);
    }
    if (dataClassName == 'NuevoInvitado') {
      return deserialize<_is7s3ymu.NuevoInvitado>(data['data']);
    }
    if (dataClassName == 'ResultadoCheckin') {
      return deserialize<_ipxz3fnn.ResultadoCheckin>(data['data']);
    }
    if (dataClassName == 'MovimientoHistorial') {
      return deserialize<_itydsmhs.MovimientoHistorial>(data['data']);
    }
    if (dataClassName == 'CargaArticulo') {
      return deserialize<_ii0xy7s7.CargaArticulo>(data['data']);
    }
    if (dataClassName == 'DisponibilidadArticulo') {
      return deserialize<_i936df2q.DisponibilidadArticulo>(data['data']);
    }
    if (dataClassName == 'InventoryItem') {
      return deserialize<_iiy2iszd.InventoryItem>(data['data']);
    }
    if (dataClassName == 'InventoryReservation') {
      return deserialize<_imhf6f1m.InventoryReservation>(data['data']);
    }
    if (dataClassName == 'EventModule') {
      return deserialize<_i4rxixl0.EventModule>(data['data']);
    }
    if (dataClassName == 'ModuloPortal') {
      return deserialize<_iu631wkh.ModuloPortal>(data['data']);
    }
    if (dataClassName == 'PortalModulo') {
      return deserialize<_i1cpljdb.PortalModulo>(data['data']);
    }
    if (dataClassName == 'Notificacion') {
      return deserialize<_ihhspwg9.Notificacion>(data['data']);
    }
    if (dataClassName == 'EstadoPago') {
      return deserialize<_ieh7k6ww.EstadoPago>(data['data']);
    }
    if (dataClassName == 'EventPayment') {
      return deserialize<_iekxjly3.EventPayment>(data['data']);
    }
    if (dataClassName == 'PortalPago') {
      return deserialize<_iaq5my6s.PortalPago>(data['data']);
    }
    if (dataClassName == 'ResumenPagos') {
      return deserialize<_imo4jhrw.ResumenPagos>(data['data']);
    }
    if (dataClassName == 'PortalCita') {
      return deserialize<_iom3rwv9.PortalCita>(data['data']);
    }
    if (dataClassName == 'PortalEvent') {
      return deserialize<_iky0dzqh.PortalEvent>(data['data']);
    }
    if (dataClassName == 'PortalLink') {
      return deserialize<_ipilyohc.PortalLink>(data['data']);
    }
    if (dataClassName == 'PortalPrograma') {
      return deserialize<_i6bn16bk.PortalPrograma>(data['data']);
    }
    if (dataClassName == 'ProgramItem') {
      return deserialize<_inl9f9x4.ProgramItem>(data['data']);
    }
    if (dataClassName == 'CampoCompleto') {
      return deserialize<_iaukd4dh.CampoCompleto>(data['data']);
    }
    if (dataClassName == 'CategoriaCompleta') {
      return deserialize<_idg6cbvu.CategoriaCompleta>(data['data']);
    }
    if (dataClassName == 'CotizacionDelEvento') {
      return deserialize<_i3ol8swc.CotizacionDelEvento>(data['data']);
    }
    if (dataClassName == 'EstadoCotizacion') {
      return deserialize<_ivyaz6rr.EstadoCotizacion>(data['data']);
    }
    if (dataClassName == 'FormularioCompleto') {
      return deserialize<_inil32ic.FormularioCompleto>(data['data']);
    }
    if (dataClassName == 'PricingRule') {
      return deserialize<_i8bif7g3.PricingRule>(data['data']);
    }
    if (dataClassName == 'Quote') {
      return deserialize<_iait4rch.Quote>(data['data']);
    }
    if (dataClassName == 'QuoteCalculationRequest') {
      return deserialize<_ik8s2m73.QuoteCalculationRequest>(data['data']);
    }
    if (dataClassName == 'QuoteCategory') {
      return deserialize<_i57el1nf.QuoteCategory>(data['data']);
    }
    if (dataClassName == 'QuoteDetail') {
      return deserialize<_id8x30rh.QuoteDetail>(data['data']);
    }
    if (dataClassName == 'QuoteField') {
      return deserialize<_ixwwd44w.QuoteField>(data['data']);
    }
    if (dataClassName == 'QuoteForm') {
      return deserialize<_iqn0gqap.QuoteForm>(data['data']);
    }
    if (dataClassName == 'QuoteLine') {
      return deserialize<_izgkc3y5.QuoteLine>(data['data']);
    }
    if (dataClassName == 'QuoteOption') {
      return deserialize<_ikdmxwmj.QuoteOption>(data['data']);
    }
    if (dataClassName == 'QuoteResult') {
      return deserialize<_itvy3a0h.QuoteResult>(data['data']);
    }
    if (dataClassName == 'QuoteResultAdjustment') {
      return deserialize<_iw6fjhvf.QuoteResultAdjustment>(data['data']);
    }
    if (dataClassName == 'QuoteResultGroup') {
      return deserialize<_ijxh9enp.QuoteResultGroup>(data['data']);
    }
    if (dataClassName == 'QuoteResultLine') {
      return deserialize<_ig7idhnw.QuoteResultLine>(data['data']);
    }
    if (dataClassName == 'RolCampo') {
      return deserialize<_i3xhhcnk.RolCampo>(data['data']);
    }
    if (dataClassName == 'SeleccionCampo') {
      return deserialize<_i0c8axp1.SeleccionCampo>(data['data']);
    }
    if (dataClassName == 'TipoCampo') {
      return deserialize<_i16okwy3.TipoCampo>(data['data']);
    }
    if (dataClassName == 'TipoPricingRule') {
      return deserialize<_ibknuez2.TipoPricingRule>(data['data']);
    }
    if (dataClassName == 'UnidadCobro') {
      return deserialize<_irft92tb.UnidadCobro>(data['data']);
    }
    if (dataClassName == 'CategoriaPublica') {
      return deserialize<_iiyflkww.CategoriaPublica>(data['data']);
    }
    if (dataClassName == 'OpcionPublica') {
      return deserialize<_iqbj11m2.OpcionPublica>(data['data']);
    }
    if (dataClassName == 'RegistroInfo') {
      return deserialize<_ixbsb5ow.RegistroInfo>(data['data']);
    }
    if (dataClassName == 'RegistroProspecto') {
      return deserialize<_itzvd3du.RegistroProspecto>(data['data']);
    }
    if (dataClassName == 'SitioPublico') {
      return deserialize<_iyrb2u8u.SitioPublico>(data['data']);
    }
    if (dataClassName == 'TipoEventoPublico') {
      return deserialize<_iv5q0x8t.TipoEventoPublico>(data['data']);
    }
    if (dataClassName == 'CostosEvento') {
      return deserialize<_im77vymh.CostosEvento>(data['data']);
    }
    if (dataClassName == 'EventCost') {
      return deserialize<_ih0olfkz.EventCost>(data['data']);
    }
    if (dataClassName == 'RentabilidadCategoria') {
      return deserialize<_isrrizqd.RentabilidadCategoria>(data['data']);
    }
    if (dataClassName == 'RentabilidadEvento') {
      return deserialize<_i3k4bv3q.RentabilidadEvento>(data['data']);
    }
    if (dataClassName == 'ProximoEvento') {
      return deserialize<_indk6jky.ProximoEvento>(data['data']);
    }
    if (dataClassName == 'TableroResumen') {
      return deserialize<_id9l33lp.TableroResumen>(data['data']);
    }
    if (dataClassName == 'EventTask') {
      return deserialize<_imswjo5r.EventTask>(data['data']);
    }
    if (dataClassName == 'PortalTarea') {
      return deserialize<_iqyf0d7h.PortalTarea>(data['data']);
    }
    if (dataClassName == 'AjustesTenant') {
      return deserialize<_ixa2j5f1.AjustesTenant>(data['data']);
    }
    if (dataClassName == 'FaqItem') {
      return deserialize<_ip9d2j10.FaqItem>(data['data']);
    }
    if (dataClassName == 'FotoGaleria') {
      return deserialize<_iz8on7vb.FotoGaleria>(data['data']);
    }
    if (dataClassName == 'PasoSitio') {
      return deserialize<_i6phs3wa.PasoSitio>(data['data']);
    }
    if (dataClassName == 'PlaneadorResumen') {
      return deserialize<_iyfvcdpf.PlaneadorResumen>(data['data']);
    }
    if (dataClassName == 'ResenaSitio') {
      return deserialize<_iyr3mkbb.ResenaSitio>(data['data']);
    }
    if (dataClassName == 'Tenant') {
      return deserialize<_ioi3f3z7.Tenant>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'PermisosUsuario') {
      return deserialize<_ife0g4h7.PermisosUsuario>(data['data']);
    }
    if (dataClassName == 'Role') {
      return deserialize<_ii2q487v.Role>(data['data']);
    }
    if (dataClassName == 'EstadoMensaje') {
      return deserialize<_ielje5t8.EstadoMensaje>(data['data']);
    }
    if (dataClassName == 'WhatsappMessage') {
      return deserialize<_ia7484zq.WhatsappMessage>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iaic.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacc.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('aether', this);
    _iacc.Protocol().registerHostProtocol('aether', this);
  }

  @override
  String getModuleName() => 'aether';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
