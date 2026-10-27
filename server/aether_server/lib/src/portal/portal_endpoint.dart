import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../generated/protocol.dart';
import '../guests/invitados_endpoint.dart';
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
          PortalAviso(title: a.title, body: a.body, createdAt: a.createdAt),
      ],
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
          ),
      ],
    );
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
    if (nuevos.isEmpty || nuevos.length > 1000) {
      throw AetherException(
        code: 'invalid_request',
        message: 'Agrega de 1 a 1000 invitados por vez.',
      );
    }
    final guests = [
      for (final n in nuevos)
        invitadoNuevo(
          evento.tenantId,
          evento.id!,
          n.name,
          n.phone,
          n.seats,
          n.tableLabel,
        ),
    ];
    await session.db.transaction((tx) async {
      final guardados = await Guest.db.insert(session, guests, transaction: tx);
      await registrarAuditoria(
        session,
        tenantId: evento.tenantId,
        actor: const Actor.cliente(),
        entity: 'guest',
        entityId: guardados.first.id!,
        action: 'create',
        after: {'eventId': evento.id.toString(), 'count': guardados.length},
        transaction: tx,
      );
    });
    return infoDeInvitados(session, evento.tenantId, evento.id!);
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
