import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';
import '../guests/invitados_endpoint.dart' show infoDeInvitados;
import '../guests/invitados_servicio.dart';
import '../modulos/modulos.dart';
import '../programa/programa_endpoint.dart' show ordenarPrograma;
import '../quoting/cotizaciones.dart';
import '../cambios/cambios_endpoint.dart';
import '../pagos/pagos_endpoint.dart';
import '../quoting/formulario_arbol.dart';
import '../tasks/tareas_endpoint.dart';
import 'portal_tokens.dart';

/// Portal del cliente final: entra con el link que comparte el planeador,
/// sin cuenta ni contraseña (ver CLAUDE.md secciones 1, regla 6, y 13).
/// El tenant y el evento salen del token, nunca de los parámetros. El
/// cliente nunca ve costos.
class PortalEndpoint extends Endpoint {
  static const _cotizaciones = Cotizaciones();

  /// Su evento, la marca del planeador y la cotización vigente.
  Future<PortalEvent> miEvento(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    final tenant = (await Tenant.db.findById(session, evento.tenantId))!;
    final modulos = await cargarModulos(session, evento);
    final avisos = modulos.activo(ModuloPortal.avisos)
        ? await Announcement.db.find(
            session,
            where: (t) =>
                t.eventId.equals(evento.id!) &
                t.tenantId.equals(evento.tenantId),
            orderByList: (t) => [t.createdAt.desc()],
          )
        : <Announcement>[];
    final pagos = modulos.activo(ModuloPortal.pagos)
        ? ordenarPagos(
            await EventPayment.db.find(
              session,
              where: (t) =>
                  t.eventId.equals(evento.id!) &
                  t.tenantId.equals(evento.tenantId),
            ),
          )
        : <EventPayment>[];
    final programa = modulos.activo(ModuloPortal.programa)
        ? ordenarPrograma(
            await ProgramItem.db.find(
              session,
              where: (t) =>
                  t.eventId.equals(evento.id!) &
                  t.tenantId.equals(evento.tenantId),
            ),
          )
        : <ProgramItem>[];
    return PortalEvent(
      modules: modulos.paraPortal(),
      program: [
        for (final p in programa)
          PortalPrograma(
            minuteOfDay: p.minuteOfDay,
            title: p.title,
            notes: p.notes,
          ),
      ],
      eventId: evento.id!,
      tenantName: tenant.name,
      logoUrl: tenant.logoUrl,
      primaryColor: tenant.primaryColor,
      secondaryColor: tenant.secondaryColor,
      eventType: evento.type,
      date: evento.date,
      place: evento.place,
      status: evento.status,
      quoteFormId: evento.quoteFormId,
      quote: modulos.activo(ModuloPortal.cotizador)
          ? await _cotizaciones.visibleParaCliente(session, evento)
          : null,
      announcements: [
        for (final a in avisos)
          PortalAviso(
            id: a.id!,
            unread: a.readByClientAt == null,
            title: a.title,
            body: a.body,
            createdAt: a.createdAt,
          ),
      ],
      nextAppointment: await _proximaCita(session, evento),
      depositHint: await _anticipoSugerido(session, evento, tenant),
      guestsQuota: await cupoDeInvitados(session, evento),
      contactWhatsapp: tenant.siteWhatsapp,
      inviteMessage: evento.inviteMessage,
      inviteDressCode: evento.inviteDressCode,
      inviteGiftLinks: evento.inviteGiftLinks ?? const [],
      tasks: [
        for (final t in ordenarPendientes(
          await EventTask.db.find(
            session,
            where: (t) =>
                t.eventId.equals(evento.id!) &
                t.tenantId.equals(evento.tenantId),
          ),
        ))
          PortalTarea(title: t.title, dueDate: t.dueDate, done: t.done),
      ],
      pendingChange: await cambioPendienteDelCliente(session, evento),
      payments: [
        for (final p in pagos)
          PortalPago(
            concept: p.concept,
            amount: p.amount,
            dueDate: p.dueDate,
            paid: p.status == EstadoPago.pagado,
            paidAt: p.paidAt,
            method: p.method,
          ),
      ],
    );
  }

  /// El cliente abrió sus avisos: quedan como leídos.
  Future<void> marcarAvisosLeidos(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    final sinLeer = await Announcement.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId) &
          t.readByClientAt.equals(null),
    );
    if (sinLeer.isEmpty) return;
    final ahora = DateTime.now().toUtc();
    for (final a in sinLeer) {
      await Announcement.db.updateRow(
        session,
        a.copyWith(readByClientAt: ahora),
      );
    }
  }

  /// El cliente confirma su cita o pide reagendarla. El planeador lo ve en su
  /// agenda y decide.
  Future<PortalCita> responderCita(
    Session session,
    String token,
    UuidValue appointmentId,
    bool confirma,
  ) async {
    final evento = await _eventoDelToken(session, token);
    final cita = await Appointment.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(appointmentId) &
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId),
    );
    if (cita == null || cita.status == EstadoCita.cancelada) {
      throw AetherException(code: 'not_found', message: 'La cita no existe.');
    }
    final nueva = confirma
        ? ConfirmacionCita.confirmada
        : ConfirmacionCita.reagendar;
    final actualizada = await session.db.transaction((tx) async {
      final c = await Appointment.db.updateRow(
        session,
        cita.copyWith(
          confirmation: nueva,
          status: confirma ? EstadoCita.confirmada : cita.status,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: evento.tenantId,
        actor: const Actor.cliente(),
        entity: 'appointment',
        entityId: cita.id!,
        action: confirma ? 'client_confirmed' : 'client_asked_reschedule',
        before: {'confirmation': cita.confirmation.name},
        after: {'confirmation': nueva.name},
        transaction: tx,
      );
      return c;
    });
    return _aPortalCita(actualizada);
  }

  /// El formulario de cotización de su evento, solo con lo activo y sin
  /// costos.
  Future<FormularioCompleto> formulario(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    final formId = evento.quoteFormId;
    final form = formId == null
        ? null
        : await QuoteForm.db.findFirstRow(
            session,
            where: (t) =>
                t.id.equals(formId) & t.tenantId.equals(evento.tenantId),
          );
    if (form == null) {
      throw AetherException(
        code: 'no_form',
        message: 'Tu planeador aún no configura la cotización de tu evento.',
      );
    }
    return construirFormularioCompleto(session, form, paraCliente: true);
  }

  /// El cliente envía su cotización como propuesta; queda pendiente de que el
  /// planeador la apruebe. Reemplaza a la propuesta pendiente anterior.
  Future<PortalCambio> enviarCambio(
    Session session,
    String token,
    QuoteCalculationRequest request,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.cotizador,
    );
    return proponerCambio(session, evento, request);
  }

  /// Precio en vivo mientras el cliente arma su cotización.
  Future<QuoteResult> calcular(
    Session session,
    String token,
    QuoteCalculationRequest request,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirActivo(
      ModuloPortal.cotizador,
    );
    return _cotizaciones.calcular(
      session,
      evento.tenantId,
      _cotizaciones.paraEvento(evento, request),
      veCostos: false,
    );
  }

  /// El cliente acepta la cotización que le enviaron.
  Future<QuoteDetail> aceptar(
    Session session,
    String token,
    UuidValue quoteId,
  ) => _resolver(session, token, quoteId, EstadoCotizacion.aceptada);

  /// El cliente rechaza la cotización que le enviaron.
  Future<QuoteDetail> rechazar(
    Session session,
    String token,
    UuidValue quoteId,
  ) => _resolver(session, token, quoteId, EstadoCotizacion.rechazada);

  Future<QuoteDetail> _resolver(
    Session session,
    String token,
    UuidValue quoteId,
    EstadoCotizacion estado,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.cotizador,
    );
    return _cotizaciones.resolver(
      session,
      evento.tenantId,
      quoteId,
      estado,
      actor: const Actor.cliente(),
      veCostos: false,
      eventId: evento.id!,
    );
  }

  /// Los invitados que el cliente cargó, con el link de cada invitación.
  Future<List<InvitadoInfo>> invitados(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirActivo(
      ModuloPortal.invitados,
    );
    return infoDeInvitados(session, evento.tenantId, evento.id!);
  }

  /// El cliente carga invitados (uno o una lista importada). Si alguno es
  /// inválido no se guarda ninguno.
  Future<List<InvitadoInfo>> agregarInvitados(
    Session session,
    String token,
    List<NuevoInvitado> nuevos,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    await agregarInvitadosAlEvento(
      session,
      evento,
      nuevos,
      const Actor.cliente(),
    );
    return infoDeInvitados(session, evento.tenantId, evento.id!);
  }

  PortalCita _aPortalCita(Appointment c) => PortalCita(
    id: c.id!,
    type: c.type,
    title: c.title,
    startsAt: c.startsAt,
    place: c.place,
    confirmation: c.confirmation,
  );

  Future<PortalCita?> _proximaCita(Session session, Event evento) async {
    final c = await Appointment.db.findFirstRow(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId) &
          (t.startsAt > DateTime.now().toUtc()) &
          t.status.notEquals(EstadoCita.cancelada),
      orderByList: (t) => [t.startsAt.asc()],
    );
    return c == null ? null : _aPortalCita(c);
  }

  /// Anticipo de la plantilla del planeador sobre el total de la cotización
  /// vigente, mientras el evento no esté confirmado y no haya plan de pagos.
  Future<int?> _anticipoSugerido(
    Session session,
    Event evento,
    Tenant tenant,
  ) async {
    if (evento.status != EstadoEvento.prospecto &&
        evento.status != EstadoEvento.cotizado) {
      return null;
    }
    if (await EventPayment.db.count(
          session,
          where: (t) =>
              t.eventId.equals(evento.id!) & t.tenantId.equals(evento.tenantId),
        ) >
        0) {
      return null;
    }
    final cot = await _cotizaciones.visibleParaCliente(session, evento);
    if (cot == null) return null;
    final porcentajes = tenant.paymentPlanTemplate ?? const [30, 35, 35];
    return (cot.quote.total * porcentajes.first / 100).round();
  }

  /// Edita un invitado de su lista (lugares, mesa, teléfono, nombre).
  Future<List<InvitadoInfo>> actualizarInvitado(
    Session session,
    String token,
    UuidValue guestId,
    String name,
    String? phone,
    int seats,
    String? tableLabel,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    await actualizarInvitadoDelEvento(
      session,
      evento,
      guestId,
      name,
      phone,
      seats,
      tableLabel,
      const Actor.cliente(),
    );
    return infoDeInvitados(session, evento.tenantId, evento.id!);
  }

  Future<List<InvitadoInfo>> eliminarInvitado(
    Session session,
    String token,
    UuidValue guestId,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    await eliminarInvitadoDelEvento(
      session,
      evento,
      guestId,
      const Actor.cliente(),
    );
    return infoDeInvitados(session, evento.tenantId, evento.id!);
  }

  /// Personaliza la invitación digital: mensaje, código de vestimenta y mesa
  /// de regalos (links http o https).
  Future<void> personalizarInvitacion(
    Session session,
    String token,
    String? message,
    String? dressCode,
    List<String> giftLinks,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    final error = validarInvitacion(message, dressCode, giftLinks);
    if (error != null) {
      throw AetherException(code: 'invalid_request', message: error);
    }
    String? limpio(String? v) => (v?.trim().isEmpty ?? true) ? null : v!.trim();
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          inviteMessage: limpio(message),
          inviteDressCode: limpio(dressCode),
          inviteGiftLinks: [for (final l in giftLinks) l.trim()],
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: evento.tenantId,
        actor: const Actor.cliente(),
        entity: 'event',
        entityId: evento.id!,
        action: 'invitation_customized',
        transaction: tx,
      );
    });
  }

  /// Manda por WhatsApp la invitación a quienes aún no la reciben.
  Future<int> enviarInvitaciones(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    return encolarInvitaciones(session, evento, const Actor.cliente());
  }

  /// Recuerda por WhatsApp a quienes no han respondido.
  Future<int> recordarPendientes(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    return encolarRecordatorios(session, evento, const Actor.cliente());
  }

  Future<Event> _eventoDelToken(Session session, String token) async {
    final evento = token.isEmpty
        ? null
        : await Event.db.findFirstRow(
            session,
            where: (t) =>
                t.portalTokenHash.equals(hashDeTokenDePortal(session, token)),
          );
    final vencido =
        evento?.portalTokenExpiresAt?.isBefore(DateTime.now().toUtc()) ?? true;
    if (evento == null || vencido) {
      throw AetherException(
        code: 'invalid_link',
        message:
            'Este link no es válido o ya venció. Pide uno nuevo a tu planeador.',
      );
    }
    return evento;
  }
}

/// Mensaje de error si la personalización de la invitación no es válida; nulo
/// si lo es. Los links deben ser http o https para que nadie pueda colar
/// otros esquemas (`javascript:`, `file:`…) en la invitación.
String? validarInvitacion(
  String? message,
  String? dressCode,
  List<String> giftLinks,
) {
  if ((message?.length ?? 0) > 500) {
    return 'El mensaje puede tener hasta 500 caracteres.';
  }
  if ((dressCode?.length ?? 0) > 80) {
    return 'El código de vestimenta puede tener hasta 80 caracteres.';
  }
  if (giftLinks.length > 5) return 'Agrega hasta 5 links de regalos.';
  for (final l in giftLinks) {
    final uri = Uri.tryParse(l.trim());
    if (uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty ||
        l.length > 300) {
      return 'Cada link de regalos debe empezar con http:// o https://.';
    }
  }
  return null;
}
