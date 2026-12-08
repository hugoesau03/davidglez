import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../auth/super_admin.dart';
import '../generated/protocol.dart';
import '../portal/portal_tokens.dart';

/// Atajos solo para desarrollo local. Fuera del modo `development` todo
/// aquí se rechaza.
class DevEndpoint extends Endpoint {
  static const _correoDemo = 'admin@demo.mx';

  /// Inicia sesión como el admin del planeador demo, creándolo si no existe.
  Future<AuthSuccess> entrarComoDemo(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw AetherException(
        code: 'forbidden',
        message: 'Solo disponible en desarrollo.',
      );
    }

    final authUserId = await session.db.transaction((tx) async {
      final tenant =
          await Tenant.db.findFirstRow(
            session,
            where: (t) => t.subdomain.equals('demo'),
            transaction: tx,
          ) ??
          await Tenant.db.insertRow(
            session,
            Tenant(name: 'Planeador Demo', subdomain: 'demo'),
            transaction: tx,
          );

      var admin =
          await AppUser.db.findFirstRow(
            session,
            where: (t) => t.email.equals(_correoDemo),
            transaction: tx,
          ) ??
          await AppUser.db.insertRow(
            session,
            AppUser(
              tenantId: tenant.id!,
              email: _correoDemo,
              name: 'Admin Demo',
              role: Role.adminPlaneador,
            ),
            transaction: tx,
          );

      if (admin.authUserId == null) {
        final authUser = await const AuthUsers().create(
          session,
          transaction: tx,
        );
        admin = await AppUser.db.updateRow(
          session,
          admin.copyWith(authUserId: authUser.id, active: true),
          transaction: tx,
        );
      }
      await _sembrarEventosDemo(session, tenant.id!, tx);
      await _sembrarSitioDemo(session, tenant, tx);
      return admin.authUserId!;
    });

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUserId,
      method: 'dev',
    );
  }

  /// Inicia sesión como el super admin de Aether (sin tenant), creándolo si
  /// no existe. Para probar el panel de administración.
  Future<AuthSuccess> entrarComoSuperAdmin(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw AetherException(
        code: 'forbidden',
        message: 'Solo disponible en desarrollo.',
      );
    }
    final authUserId = await session.db.transaction((tx) async {
      var aether = await asegurarSuperAdmin(
        session,
        'superadmin@aether.dev',
        transaction: tx,
      );
      if (aether.authUserId == null) {
        final authUser = await const AuthUsers().create(
          session,
          transaction: tx,
        );
        aether = await AppUser.db.updateRow(
          session,
          aether.copyWith(authUserId: authUser.id, active: true),
          transaction: tx,
        );
      }
      return aether.authUserId!;
    });
    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUserId,
      method: 'dev',
    );
  }

  /// Link del portal del primer evento del planeador demo, para probar la
  /// vista del cliente sin pedirle el link a nadie. Cada llamada genera uno
  /// nuevo (el anterior deja de servir).
  Future<PortalLink> entrarComoClienteDemo(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.development) {
      throw AetherException(
        code: 'forbidden',
        message: 'Solo disponible en desarrollo.',
      );
    }
    final tenant = await Tenant.db.findFirstRow(
      session,
      where: (t) => t.subdomain.equals('demo'),
    );
    final evento = tenant == null
        ? null
        : await Event.db.findFirstRow(
            session,
            where: (t) => t.tenantId.equals(tenant.id!),
            orderByList: (t) => [t.date.asc()],
          );
    if (evento == null) {
      throw AetherException(
        code: 'not_found',
        message: 'Primero entra como demo para crear los eventos de ejemplo.',
      );
    }
    final link = emitirLinkDePortal(session, evento.date);
    await Event.db.updateRow(
      session,
      evento.copyWith(
        portalTokenHash: link.hash,
        portalTokenExpiresAt: link.expiresAt,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return PortalLink(
      eventId: evento.id!,
      token: link.token,
      expiresAt: link.expiresAt,
    );
  }

  /// Contenido de ejemplo de la página web del planeador demo. Solo corre en
  /// desarrollo y no pisa lo que ya se haya editado.
  Future<void> _sembrarSitioDemo(
    Session session,
    Tenant tenant,
    Transaction tx,
  ) async {
    if (tenant.siteHeadline == null) {
      await Tenant.db.updateRow(
        session,
        tenant.copyWith(
          siteHeadline: 'Experiencias a la altura de lo que imaginas',
          siteSubheadline:
              'De una celebración íntima a un gran evento, para todo tipo de '
              'presupuesto: cuidamos cada detalle para que solo vivas el momento.',
          siteAbout:
              'Diseñamos celebraciones donde nada se deja al azar: de la '
              'primera idea al último brindis, tú solo disfrutas.',
          siteWhatsapp: '5512345678',
          sitePhone: '55 1234 5678',
          siteEmail: 'hola@planeadordemo.mx',
          siteAddress: 'Av. Reforma 123, Ciudad de México',
          siteInstagram: '@planeadordemo',
          siteFacebook: 'planeadordemo',
          siteEventsDone: 320,
          siteRating: 4.9,
          siteFaq: [
            FaqItem(
              question: '¿Qué tipo de eventos organizan?',
              answer:
                  'Todo tipo de eventos, desde celebraciones pequeñas hasta '
                  'eventos grandes, para todo tipo de presupuesto.',
            ),
            FaqItem(
              question: '¿Cuánto es el anticipo?',
              answer: 'El 30 % del total para apartar tu fecha.',
            ),
            FaqItem(
              question: '¿Qué formas de pago aceptan?',
              answer: 'Efectivo, transferencia y tarjeta.',
            ),
            FaqItem(
              question: '¿Puedo cotizar solo una categoría?',
              answer:
                  'Sí. Puedes cotizar el evento completo o solo mobiliario.',
            ),
          ],
          siteValues: [
            PasoSitio(
              title: 'A tu medida',
              text: 'Partimos de lo que quieres sentir, no de un catálogo.',
            ),
            PasoSitio(
              title: 'Cada detalle, cuidado',
              text: 'Mesa, luz, música y tiempos trabajan juntos.',
            ),
          ],
          siteProcess: [
            PasoSitio(
              title: 'Te escuchamos',
              text: 'Empezamos por lo que quieres sentir ese día.',
            ),
            PasoSitio(
              title: 'Lo diseñamos',
              text: 'Convertimos tu idea en una propuesta a tu medida.',
            ),
            PasoSitio(
              title: 'Lo cuidamos',
              text: 'Coordinamos cada detalle para que no pienses en nada.',
            ),
            PasoSitio(
              title: 'Tú lo vives',
              text: 'Llega el día y lo único que haces es disfrutarlo.',
            ),
          ],
          siteReviews: [
            ResenaSitio(
              author: 'Cliente de ejemplo',
              text: 'Reseña de muestra: así se ve un comentario en la página.',
              eventLabel: 'Boda',
            ),
            ResenaSitio(
              author: 'Otro cliente de ejemplo',
              text: 'Texto de demostración; se edita en Ajustes del panel.',
              eventLabel: 'XV años',
            ),
          ],
        ),
        transaction: tx,
      );
    }
    final formularios = await QuoteForm.db.count(
      session,
      where: (f) => f.tenantId.equals(tenant.id!),
      transaction: tx,
    );
    if (formularios > 0) return;
    final formulario = await QuoteForm.db.insertRow(
      session,
      QuoteForm(
        tenantId: tenant.id!,
        name: 'Eventos sociales',
        eventTypes: ['boda', 'xv_anos', 'bautizo', 'empresarial'],
      ),
      transaction: tx,
    );
    final categorias = {
      'Banquete': [
        ('Menú de tres tiempos', 45000, UnidadCobro.invitado),
        ('Taquiza', 28000, UnidadCobro.invitado),
      ],
      'Mobiliario': [
        ('Mesa redonda', 15000, UnidadCobro.mesa),
        ('Sala lounge', 250000, UnidadCobro.pieza),
      ],
      'Música y foto': [
        ('DJ', 150000, UnidadCobro.hora),
        ('Fotografía', 800000, UnidadCobro.fijo),
      ],
    };
    for (final MapEntry(key: nombre, value: opciones) in categorias.entries) {
      final categoria = await QuoteCategory.db.insertRow(
        session,
        QuoteCategory(
          tenantId: tenant.id!,
          formId: formulario.id!,
          name: nombre,
        ),
        transaction: tx,
      );
      final campo = await QuoteField.db.insertRow(
        session,
        QuoteField(
          tenantId: tenant.id!,
          categoryId: categoria.id!,
          label: nombre,
          type: TipoCampo.multiple,
        ),
        transaction: tx,
      );
      for (final (opcion, precio, unidad) in opciones) {
        await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: tenant.id!,
            fieldId: campo.id!,
            name: opcion,
            price: precio,
            unit: unidad,
          ),
          transaction: tx,
        );
      }
    }
  }

  Future<void> _sembrarEventosDemo(
    Session session,
    UuidValue tenantId,
    Transaction tx,
  ) async {
    final yaHay = await Event.db.count(
      session,
      where: (t) => t.tenantId.equals(tenantId),
      transaction: tx,
    );
    if (yaHay > 0) return;

    final ejemplos = [
      (
        'Ana y Luis',
        'boda',
        DateTime.utc(2026, 12, 12),
        'Hacienda San Gabriel',
        EstadoEvento.confirmado,
      ),
      (
        'Familia Ramírez',
        'xv_anos',
        DateTime.utc(2027, 2, 20),
        'Salón Los Arcos',
        EstadoEvento.cotizado,
      ),
      (
        'Empresa Norte',
        'empresarial',
        DateTime.utc(2027, 4, 5),
        null,
        EstadoEvento.prospecto,
      ),
    ];
    for (final (cliente, tipo, fecha, lugar, estado) in ejemplos) {
      final c = await EventClient.db.insertRow(
        session,
        EventClient(tenantId: tenantId, name: cliente, origin: 'demo'),
        transaction: tx,
      );
      await Event.db.insertRow(
        session,
        Event(
          tenantId: tenantId,
          clientId: c.id!,
          type: tipo,
          date: fecha,
          place: lugar,
          status: estado,
        ),
        transaction: tx,
      );
    }
  }
}
