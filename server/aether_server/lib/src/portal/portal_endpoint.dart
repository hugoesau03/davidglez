import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';
import '../events/tipos_evento.dart';
import '../cambios/extras.dart';
import '../guests/mesas_servicio.dart';
import '../guests/historial_mesas.dart';
import '../cambios/inspiracion.dart';
import '../notificaciones/notificar.dart';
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
      acceptedBaseTotal: modulos.activo(ModuloPortal.cotizador)
          ? (await ultimaBaseAceptada(session, evento))?.total
          : null,
      extras: modulos.activo(ModuloPortal.cotizador)
          ? await listarExtras(session, evento)
          : null,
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
      eventTypeName: await nombreDeTipo(session, evento.tenantId, evento.type),
      tenantName: tenant.name,
      logoUrl: tenant.logoUrl,
      logoOnLightUrl: tenant.logoOnLightUrl,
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
      appointments: await _citas(session, evento),
      depositHint: await _anticipoSugerido(session, evento, tenant),
      guestsQuota: await cupoDeInvitados(session, evento),
      guestsEnabled: await tieneCotizacionAceptada(session, evento),
      contactWhatsapp: tenant.siteWhatsapp,
      contactPhone: dom.normalizarTelefono(tenant.sitePhone),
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
    final cliente = await EventClient.db.findById(session, evento.clientId);
    final nombre = cliente?.name ?? 'Tu cliente';
    await notificar(
      session,
      tenantId: evento.tenantId,
      eventId: evento.id,
      tipo: confirma ? 'cita_confirmada' : 'cita_reagendar',
      titulo: confirma
          ? '$nombre confirmó su cita'
          : '$nombre pidió reagendar su cita',
      cuerpo: cita.title,
    );
    return _aPortalCita(actualizada);
  }

  /// El formulario de cotización de su evento, solo con lo activo y sin
  /// costos.
  Future<FormularioCompleto> formulario(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    final form = await formularioDelEvento(session, evento);
    return construirFormularioCompleto(
      session,
      form,
      paraCliente: true,
      items: await seleccionDelEvento(session, evento, form),
    );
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

  Future<FotoPorSubir> prepararFotoInspiracion(
    Session session,
    String token,
    String nombre,
    int bytes,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(
      session,
      evento,
    )).exigirEditable(ModuloPortal.cotizador);
    return prepararInspiracion(session, evento, nombre, bytes);
  }

  Future<String> confirmarFotoInspiracion(
    Session session,
    String token,
    String path,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(
      session,
      evento,
    )).exigirEditable(ModuloPortal.cotizador);
    return confirmarInspiracion(session, evento, path);
  }

  Future<ExtraEvento> cambiarExtra(
    Session session,
    String token,
    UuidValue id,
    int revision,
    EstadoExtra accion,
    String servicio,
    String detalle,
    int? presupuesto, {
    List<String>? fotos,
  }) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(
      session,
      evento,
    )).exigirEditable(ModuloPortal.cotizador);
    return guardarExtra(
      session,
      evento,
      id,
      revision,
      accion,
      servicio,
      detalle,
      presupuesto,
      fotos: fotos,
    );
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
    final detalle = await _cotizaciones.resolver(
      session,
      evento.tenantId,
      quoteId,
      estado,
      actor: const Actor.cliente(),
      veCostos: false,
      eventId: evento.id!,
    );
    final cliente = await EventClient.db.findById(session, evento.clientId);
    final nombre = cliente?.name ?? 'Tu cliente';
    await notificar(
      session,
      tenantId: evento.tenantId,
      eventId: evento.id,
      tipo: estado == EstadoCotizacion.aceptada
          ? 'cotizacion_aceptada'
          : 'cotizacion_rechazada',
      titulo: estado == EstadoCotizacion.aceptada
          ? '$nombre aceptó la cotización'
          : '$nombre rechazó la cotización',
      cuerpo:
          '${await nombreDeTipo(session, evento.tenantId, evento.type)} · '
          '${dom.formatoFechaEvento(evento.date)}',
    );
    return detalle;
  }

  /// Invitados se habilita hasta que el evento tiene una cotización
  /// aceptada (decisión del negocio).
  Future<void> _exigirCotizacionAceptada(Session session, Event evento) async {
    if (!await tieneCotizacionAceptada(session, evento)) {
      throw AetherException(
        code: 'forbidden',
        message:
            'Podrás cargar a tus invitados cuando tu cotización esté '
            'aceptada.',
      );
    }
  }

  /// Los invitados que el cliente cargó, con el link de cada invitación.
  Future<List<InvitadoInfo>> invitados(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirActivo(
      ModuloPortal.invitados,
    );
    await _exigirCotizacionAceptada(session, evento);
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
    await _exigirCotizacionAceptada(session, evento);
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
    durationMinutes: c.durationMinutes,
  );

  /// Todas las citas del evento con el planeador, sin las canceladas.
  Future<List<PortalCita>> _citas(Session session, Event evento) async => [
    for (final c in await Appointment.db.find(
      session,
      where: (t) =>
          t.eventId.equals(evento.id!) &
          t.tenantId.equals(evento.tenantId) &
          t.status.notEquals(EstadoCita.cancelada),
      orderByList: (t) => [t.startsAt.asc()],
    ))
      _aPortalCita(c),
  ];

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
    final base = await ultimaBaseAceptada(session, evento);
    final cot =
        base ??
        (await _cotizaciones.visibleParaCliente(session, evento))?.quote;
    if (cot == null) return null;
    final total = base == null
        ? cot.total
        : (await listarExtras(session, evento))
              .where((e) => e.status == EstadoExtra.aceptado)
              .fold<int>(base.total, (suma, e) => suma + e.amount!);
    final porcentajes = tenant.paymentPlanTemplate ?? const [30, 35, 35];
    return (total * porcentajes.first / 100).round();
  }

  Future<List<CambioMapa>> historialMesas(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirActivo(ModuloPortal.invitados);
    await _exigirCotizacionAceptada(session, evento);
    return historialDeMesas(session, evento);
  }

  Future<List<MesaEvento>> mesas(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirActivo(ModuloPortal.invitados);
    await _exigirCotizacionAceptada(session, evento);
    return listarMesasDeEvento(session, evento);
  }

  Future<Event> _eventoParaMapa(
    Session session,
    String token, {
    bool editar = false,
  }) async {
    final evento = await _eventoDelToken(session, token);
    final modulos = await cargarModulos(session, evento);
    if (editar) {
      modulos.exigirEditable(ModuloPortal.invitados);
    } else {
      modulos.exigirActivo(ModuloPortal.invitados);
    }
    await _exigirCotizacionAceptada(session, evento);
    return evento;
  }

  Future<MesaEvento> guardarMesa(
    Session session,
    String token,
    UuidValue id,
    String label,
    int capacity,
    double x,
    double y, {
    String? shape,
    double? width,
    double? height,
  }) async => guardarMesaDeEvento(
    session,
    await _eventoParaMapa(session, token, editar: true),
    const Actor.cliente(),
    id,
    label,
    capacity,
    x,
    y,
    shape: shape,
    width: width,
    height: height,
  );

  Future<void> eliminarMesa(
    Session session,
    String token,
    UuidValue id,
  ) async => eliminarMesaDeEvento(
    session,
    await _eventoParaMapa(session, token, editar: true),
    const Actor.cliente(),
    id,
  );

  Future<List<ElementoMapa>> elementosMapa(
    Session session,
    String token,
  ) async =>
      listarElementosMapa(session, await _eventoParaMapa(session, token));

  Future<void> guardarElementoMapaPortal(
    Session session,
    String token,
    UuidValue id,
    String shape,
    String label,
    double x,
    double y,
    double width,
    double height,
  ) async => guardarElementoMapa(
    session,
    await _eventoParaMapa(session, token, editar: true),
    const Actor.cliente(),
    id,
    shape,
    label,
    x,
    y,
    width,
    height,
  );

  Future<void> eliminarElementoMapaPortal(
    Session session,
    String token,
    UuidValue id,
  ) async => cambiarElementoMapa(
    session,
    await _eventoParaMapa(session, token, editar: true),
    const Actor.cliente(),
    id,
    null,
  );

  Future<void> asignarMesa(
    Session session,
    String token,
    UuidValue guestId,
    UuidValue? mesaId,
  ) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(
      session,
      evento,
    )).exigirEditable(ModuloPortal.invitados);
    await _exigirCotizacionAceptada(session, evento);
    return asignarMesaDeEvento(
      session,
      evento,
      guestId,
      mesaId,
      const Actor.cliente(),
    );
  }

  /// Edita un invitado de su lista (lugares, mesa, teléfono, nombre).
  Future<List<InvitadoInfo>> actualizarInvitado(
    Session session,
    String token,
    UuidValue guestId,
    String name,
    String? phone,
    int seats,
    String? tableLabel, [
    String? personalMessage,
  ]) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    await _exigirCotizacionAceptada(session, evento);
    await actualizarInvitadoDelEvento(
      session,
      evento,
      guestId,
      name,
      phone,
      seats,
      tableLabel,
      const Actor.cliente(),
      personalMessage: personalMessage,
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
    await _exigirCotizacionAceptada(session, evento);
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
    await _exigirCotizacionAceptada(session, evento);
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
    await _exigirCotizacionAceptada(session, evento);
    return encolarInvitaciones(session, evento, const Actor.cliente());
  }

  /// Recuerda por WhatsApp a quienes no han respondido.
  Future<int> recordarPendientes(Session session, String token) async {
    final evento = await _eventoDelToken(session, token);
    (await cargarModulos(session, evento)).exigirEditable(
      ModuloPortal.invitados,
    );
    await _exigirCotizacionAceptada(session, evento);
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
