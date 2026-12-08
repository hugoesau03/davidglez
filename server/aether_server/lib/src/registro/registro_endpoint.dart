import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../events/eventos.dart';
import '../generated/protocol.dart';
import '../events/tipos_evento.dart';
import '../notificaciones/notificar.dart';
import '../quoting/fotos_opcion.dart';
import '../whatsapp/cola_whatsapp.dart';
import '../tasks/checklist_base.dart';
import '../portal/portal_tokens.dart';

/// Máximo de registros por teléfono en un día y por planeador en una hora;
/// frena el spam mientras no hay captcha (ver CLAUDE.md sección 10).
const maxRegistrosPorTelefonoAlDia = 3;
const maxRegistrosPorHora = 60;

final _correoValido = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// Registro público de prospectos (A4 / W4). No exige sesión: el planeador
/// sale del subdominio del link y todo se limita a lo que un prospecto puede
/// hacer (ver CLAUDE.md sección 10).
class RegistroEndpoint extends Endpoint {
  /// Marca del planeador para pintar la pantalla de registro.
  Future<RegistroInfo> marca(Session session, String tenant) async {
    final t = await _tenant(session, tenant);
    return RegistroInfo(
      tenantName: t.name,
      logoUrl: t.logoUrl,
      logoOnLightUrl: t.logoOnLightUrl,
      primaryColor: t.primaryColor,
      secondaryColor: t.secondaryColor,
      privacyNoticeUrl: t.privacyNoticeUrl,
      eventTypes: [
        for (final tipo in await tiposDelTenant(session, t.id!))
          if (tipo.active) TipoEventoPublico(key: tipo.key, name: tipo.name),
      ],
    );
  }

  /// Categorías con sus opciones activas (nombre y fotos) para la página
  /// pública. Nunca expone precios, costos ni opciones inactivas.
  Future<List<CategoriaPublica>> categorias(
    Session session,
    String tenant,
  ) async {
    final t = await _tenant(session, tenant);
    final categorias = await QuoteCategory.db.find(
      session,
      where: (c) => c.tenantId.equals(t.id!) & c.active.equals(true),
      orderByList: (c) => [c.orderIndex.asc()],
    );
    if (categorias.isEmpty) return [];
    final campos = await QuoteField.db.find(
      session,
      where: (f) => f.tenantId.equals(t.id!),
    );
    final opciones = await QuoteOption.db.find(
      session,
      where: (o) => o.tenantId.equals(t.id!) & o.active.equals(true),
      orderByList: (o) => [o.name.asc()],
    );
    final resultado = <CategoriaPublica>[];
    for (final c in categorias) {
      final ids = {
        for (final f in campos)
          if (f.categoryId == c.id) f.id,
      };
      final deLaCategoria = [
        for (final o in opciones)
          if (ids.contains(o.fieldId)) o,
      ];
      if (deLaCategoria.isEmpty) continue;
      resultado.add(
        CategoriaPublica(
          name: c.name,
          imageUrl: c.imageUrl,
          optionCount: deLaCategoria.length,
          examples: [for (final o in deLaCategoria.take(3)) o.name],
          options: [
            for (final o in deLaCategoria)
              OpcionPublica(
                name: o.name,
                photoUrl: o.photoUrl,
                photoUrls: fotosDeOpcion(o),
              ),
          ],
        ),
      );
    }
    return resultado;
  }

  /// ¿El planeador cerró ese día en su agenda? Solo informa.
  Future<bool> fechaOcupada(
    Session session,
    String tenant,
    DateTime fecha,
  ) async {
    final t = await _tenant(session, tenant);
    final dia = dom.fechaParaServidor(fecha.toUtc());
    final cerrados = await ClosedDay.db.count(
      session,
      where: (c) => c.tenantId.equals(t.id!) & c.date.equals(dia),
    );
    return cerrados > 0;
  }

  /// Días ocupados de un rango para el calendario público (W3): solo los que
  /// el planeador cerró a mano en su agenda. Solo fechas: nunca notas ni datos
  /// de los eventos.
  Future<List<DateTime>> fechasOcupadas(
    Session session,
    String tenant,
    DateTime desde,
    DateTime hasta,
  ) async {
    final t = await _tenant(session, tenant);
    final inicio = dom.fechaParaServidor(desde.toUtc());
    final fin = dom.fechaParaServidor(hasta.toUtc());
    if (fin.isBefore(inicio) || fin.difference(inicio).inDays > 62) {
      throw _invalida('Consulta un rango de hasta dos meses.');
    }
    final cerrados = await ClosedDay.db.find(
      session,
      where: (c) =>
          c.tenantId.equals(t.id!) & (c.date >= inicio) & (c.date <= fin),
      orderBy: (c) => c.date,
    );
    return [for (final c in cerrados) dom.fechaParaServidor(c.date)];
  }

  /// Textos, contacto y preguntas frecuentes de la página web (W1, W5).
  Future<SitioPublico> sitio(Session session, String tenant) async {
    final t = await _tenant(session, tenant);
    return SitioPublico(
      tenantName: t.name,
      headline: t.siteHeadline,
      subheadline: t.siteSubheadline,
      whatsapp: t.siteWhatsapp,
      phone: t.sitePhone,
      email: t.siteEmail,
      address: t.siteAddress,
      instagram: t.siteInstagram,
      facebook: t.siteFacebook,
      eventsDone: t.siteEventsDone,
      rating: t.siteRating,
      faq: t.siteFaq ?? const [],
      about: t.siteAbout,
      heroImageUrl: t.siteHeroImageUrl,
      heroVideoUrl: t.siteHeroVideoUrl,
      reelUrl: t.siteReelUrl,
      aboutImageUrl: t.siteAboutImageUrl,
      bannerImageUrl: t.siteBannerImageUrl,
      reviews: t.siteReviews ?? const [],
      gallery: t.siteGallery ?? const [],
      celebrations: t.siteCelebrations ?? const [],
      process: t.siteProcess ?? const [],
      values: t.siteValues ?? const [],
      eventTypes: await _tiposDeEvento(session, t),
      eventTypeNames: await nombresDeTipos(session, t.id!),
      eventTypeOptions: [
        for (final tipo in await tiposDelTenant(session, t.id!))
          if (tipo.active) TipoEventoPublico(key: tipo.key, name: tipo.name),
      ],
    );
  }

  /// Tipos de evento activos que tienen formulario, en el orden del
  /// planeador.
  Future<List<String>> _tiposDeEvento(Session session, Tenant t) async {
    final formularios = await QuoteForm.db.find(
      session,
      where: (f) => f.tenantId.equals(t.id!),
    );
    final conFormulario = {for (final f in formularios) ...?f.eventTypes};
    return [
      for (final tipo in await tiposDelTenant(session, t.id!))
        if (tipo.active && conFormulario.contains(tipo.key)) tipo.key,
    ];
  }

  /// "Mi evento" (W6): si el número es de un cliente con evento vigente, le
  /// manda por WhatsApp un link nuevo a su portal (el anterior deja de
  /// servir). Siempre responde lo mismo para no revelar quién es cliente.
  Future<void> enviarLinkDelPortal(
    Session session,
    String tenant,
    String phone,
  ) async {
    final t = await _tenant(session, tenant);
    final telefono = dom.normalizarTelefono(phone);
    if (telefono == null) {
      throw _invalida('Escribe tu WhatsApp con 10 dígitos.');
    }
    final recientes = await WhatsappMessage.db.count(
      session,
      where: (m) =>
          m.tenantId.equals(t.id!) &
          m.toPhone.equals(telefono) &
          m.template.equals('link_portal') &
          (m.createdAt >
              DateTime.now().toUtc().subtract(const Duration(hours: 1))),
    );
    if (recientes >= 3) {
      throw AetherException(
        code: 'rate_limited',
        message: 'Ya te enviamos tu link. Intenta de nuevo en una hora.',
      );
    }
    final cliente = await EventClient.db.findFirstRow(
      session,
      where: (c) => c.tenantId.equals(t.id!) & c.phone.equals(telefono),
    );
    if (cliente == null) return;
    final hoy = dom.fechaParaServidor(DateTime.now().toUtc());
    final evento = await Event.db.findFirstRow(
      session,
      where: (e) =>
          e.tenantId.equals(t.id!) &
          e.clientId.equals(cliente.id!) &
          e.status.notEquals(EstadoEvento.perdido) &
          (e.date >= hoy.subtract(const Duration(days: 60))),
      orderByList: (e) => [e.date.asc()],
    );
    if (evento == null) return;
    final link = emitirLinkDePortal(session, evento.date);
    final base = session.passwords['appBaseUrl'] ?? 'http://localhost:5000';
    await session.db.transaction((tx) async {
      await Event.db.updateRow(
        session,
        evento.copyWith(
          portalTokenHash: link.hash,
          portalTokenExpiresAt: link.expiresAt,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await encolarWhatsapp(
        session,
        tenantId: t.id!,
        telefono: telefono,
        plantilla: 'link_portal',
        parametros: [cliente.name, '$base/mi-evento/${link.token}'],
        eventId: evento.id,
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: t.id!,
        actor: const Actor.cliente(),
        entity: 'event',
        entityId: evento.id!,
        action: 'portal_link_requested',
        transaction: tx,
      );
    });
  }

  /// Crea cliente y evento en Prospecto y devuelve el link de su portal.
  Future<PortalLink> registrar(
    Session session,
    String tenant,
    RegistroProspecto datos,
  ) async {
    final t = await _tenant(session, tenant);

    final nombre = datos.name.trim();
    final tipo = datos.type.trim();
    final telefono = dom.normalizarTelefono(datos.phone);
    final correo = datos.email?.trim();
    final invitados = datos.guests;
    if (nombre.isEmpty || tipo.isEmpty) {
      throw _invalida('Faltan tu nombre o el tipo de evento.');
    }
    await exigirTipoValido(session, t.id!, tipo);
    if (telefono == null) {
      throw _invalida('Escribe tu WhatsApp con 10 dígitos.');
    }
    if (correo != null &&
        correo.isNotEmpty &&
        !_correoValido.hasMatch(correo)) {
      throw _invalida('El correo no parece válido.');
    }
    if (invitados != null && (invitados < 1 || invitados > 5000)) {
      throw _invalida('Revisa el número de invitados.');
    }

    final ahora = DateTime.now().toUtc();
    final fecha = dom.fechaParaServidor(datos.date.toUtc());
    if (fecha.isBefore(dom.fechaParaServidor(ahora))) {
      throw _invalida('Elige una fecha que no haya pasado.');
    }
    await _limitar(session, t, telefono, ahora);

    final formularioId = await formularioParaTipo(session, t.id!, tipo);
    final link = emitirLinkDePortal(session, fecha);
    final lugar = datos.place?.trim();
    final comentarios = datos.comments?.trim();
    final elegidas = await _categoriasValidas(session, t, datos.categories);
    final notas = [
      if (elegidas.isNotEmpty) 'Quiere cotizar: ${elegidas.join(', ')}',
      if (comentarios != null && comentarios.isNotEmpty) comentarios,
    ].join('\n');
    final origen = datos.source?.trim();

    final enlace = await session.db.transaction((tx) async {
      final cliente = await EventClient.db.insertRow(
        session,
        EventClient(
          tenantId: t.id!,
          name: nombre,
          phone: telefono,
          email: correo == null || correo.isEmpty ? null : correo,
          origin: 'link_registro',
          utmSource: origen == null || origen.isEmpty
              ? null
              : origen.substring(0, origen.length.clamp(0, 60)),
        ),
        transaction: tx,
      );
      final evento = await Event.db.insertRow(
        session,
        Event(
          tenantId: t.id!,
          clientId: cliente.id!,
          type: tipo,
          date: fecha,
          place: lugar == null || lugar.isEmpty ? null : lugar,
          guests: invitados,
          notes: notas.isEmpty ? null : notas,
          quoteFormId: formularioId,
          portalTokenHash: link.hash,
          portalTokenExpiresAt: link.expiresAt,
        ),
        transaction: tx,
      );
      await crearChecklistBase(session, t, evento, tx);
      await registrarAuditoria(
        session,
        tenantId: t.id!,
        actor: const Actor.cliente(),
        entity: 'event',
        entityId: evento.id!,
        action: 'create',
        after: {
          'type': tipo,
          'date': fecha.toIso8601String(),
          'status': evento.status.name,
          'origin': 'link_registro',
        },
        transaction: tx,
      );
      return PortalLink(
        eventId: evento.id!,
        token: link.token,
        expiresAt: link.expiresAt,
      );
    });
    await notificar(
      session,
      tenantId: t.id!,
      eventId: enlace.eventId,
      tipo: 'nuevo_prospecto',
      titulo: 'Nuevo prospecto: $nombre',
      cuerpo:
          '${await nombreDeTipo(session, t.id!, tipo)} · '
          '${dom.formatoFechaEvento(fecha)}'
          '${invitados == null ? '' : ' · $invitados invitados'}',
    );
    return enlace;
  }

  /// Solo nombres de categorías activas de este planeador: lo que manda el
  /// visitante no entra tal cual a las notas del evento.
  Future<List<String>> _categoriasValidas(
    Session session,
    Tenant t,
    List<String>? pedidas,
  ) async {
    if (pedidas == null || pedidas.isEmpty) return const [];
    final activas = await QuoteCategory.db.find(
      session,
      where: (c) => c.tenantId.equals(t.id!) & c.active.equals(true),
    );
    final nombres = {for (final c in activas) c.name};
    return {
      for (final p in pedidas)
        if (nombres.contains(p.trim())) p.trim(),
    }.toList();
  }

  Future<void> _limitar(
    Session session,
    Tenant t,
    String telefono,
    DateTime ahora,
  ) async {
    final delTelefono = await EventClient.db.count(
      session,
      where: (c) =>
          c.tenantId.equals(t.id!) &
          c.phone.equals(telefono) &
          c.origin.equals('link_registro') &
          (c.createdAt > ahora.subtract(const Duration(days: 1))),
    );
    final porHora = await EventClient.db.count(
      session,
      where: (c) =>
          c.tenantId.equals(t.id!) &
          c.origin.equals('link_registro') &
          (c.createdAt > ahora.subtract(const Duration(hours: 1))),
    );
    if (delTelefono >= maxRegistrosPorTelefonoAlDia ||
        porHora >= maxRegistrosPorHora) {
      throw AetherException(
        code: 'rate_limited',
        message: 'Recibimos muchos registros. Intenta de nuevo más tarde.',
      );
    }
  }

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);

  Future<Tenant> _tenant(Session session, String subdominio) async {
    final tenant = await Tenant.db.findFirstRow(
      session,
      where: (t) => t.subdomain.equals(subdominio.trim().toLowerCase()),
    );
    if (tenant == null) {
      throw AetherException(
        code: 'not_found',
        message: 'Este link de registro no existe.',
      );
    }
    return tenant;
  }
}
