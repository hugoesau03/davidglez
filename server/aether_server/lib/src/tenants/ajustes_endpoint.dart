import 'package:dominio/dominio.dart' as dom;
import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../registro/revalidar_sitio.dart';

const metodosDePagoBase = ['efectivo', 'transferencia', 'tarjeta'];
const planDePagosBase = [30, 35, 35];

/// Ajustes del tenant con sus valores por defecto cuando aún no se editan.
AjustesTenant ajustesDe(Tenant t) => AjustesTenant(
  ivaIncluido: t.ivaIncluido,
  quoteValidityDays: t.quoteValidityDays,
  paymentMethods: t.paymentMethods ?? metodosDePagoBase,
  paymentPlanTemplate: t.paymentPlanTemplate ?? planDePagosBase,
  baseChecklist: t.baseChecklist ?? const [],
  siteHeadline: t.siteHeadline,
  siteSubheadline: t.siteSubheadline,
  siteWhatsapp: t.siteWhatsapp,
  sitePhone: t.sitePhone,
  siteEmail: t.siteEmail,
  siteAddress: t.siteAddress,
  siteInstagram: t.siteInstagram,
  siteFacebook: t.siteFacebook,
  siteEventsDone: t.siteEventsDone,
  siteRating: t.siteRating,
  siteFaq: t.siteFaq ?? const [],
  privacyNoticeUrl: t.privacyNoticeUrl,
  siteAbout: t.siteAbout,
  siteHeroImageUrl: t.siteHeroImageUrl,
  siteHeroVideoUrl: t.siteHeroVideoUrl,
  siteReelUrl: t.siteReelUrl,
  siteAboutImageUrl: t.siteAboutImageUrl,
  siteBannerImageUrl: t.siteBannerImageUrl,
  siteReviews: t.siteReviews ?? const [],
  siteGallery: t.siteGallery ?? const [],
  siteCelebrations: t.siteCelebrations ?? const [],
  siteProcess: t.siteProcess ?? const [],
  siteValues: t.siteValues ?? const [],
  siteMaxEventsPerDay: t.siteMaxEventsPerDay,
);

/// Mensaje de error si los ajustes no son válidos; nulo si lo son.
String? validarAjustes(AjustesTenant a) {
  if (a.quoteValidityDays < 1 || a.quoteValidityDays > 365) {
    return 'La vigencia debe ser de 1 a 365 días.';
  }
  if (a.paymentMethods.where((m) => m.trim().isNotEmpty).isEmpty) {
    return 'Acepta al menos un método de pago.';
  }
  final plan = a.paymentPlanTemplate;
  if (plan.isEmpty ||
      plan.any((p) => p <= 0) ||
      plan.fold<int>(0, (s, p) => s + p) != 100) {
    return 'El plan de pagos base debe sumar 100 %.';
  }
  final rating = a.siteRating;
  if (rating != null && (rating < 0 || rating > 5)) {
    return 'La calificación debe estar entre 0 y 5.';
  }
  if (a.siteFaq.any(
    (f) => f.question.trim().isEmpty || f.answer.trim().isEmpty,
  )) {
    return 'Cada pregunta frecuente necesita pregunta y respuesta.';
  }
  final aviso = a.privacyNoticeUrl?.trim() ?? '';
  if (aviso.isNotEmpty && !esLinkWeb(aviso)) {
    return 'El aviso de privacidad debe ser un link que empiece con https://.';
  }
  for (final foto in [
    a.siteHeroImageUrl,
    a.siteAboutImageUrl,
    a.siteBannerImageUrl,
  ]) {
    final link = foto?.trim() ?? '';
    if (link.isNotEmpty && !esLinkWeb(link)) {
      return 'Cada foto debe ser un link que empiece con https://.';
    }
  }
  for (final video in [a.siteHeroVideoUrl, a.siteReelUrl]) {
    final link = video?.trim() ?? '';
    if (link.isNotEmpty && !esLinkWeb(link)) {
      return 'Cada video debe ser un link que empiece con https://.';
    }
  }
  final galeria = a.siteGallery ?? const <FotoGaleria>[];
  if (galeria.length > 200) return 'La galería admite hasta 200 fotos.';
  if (galeria.any((f) => !esLinkWeb(f.url.trim()))) {
    return 'Cada foto de la galería debe ser un link que empiece con https://.';
  }
  final celebraciones = a.siteCelebrations ?? const <FotoGaleria>[];
  if (celebraciones.length > 12) {
    return 'Las celebraciones admiten hasta 12 fotos.';
  }
  if (celebraciones.any(
    (f) => !esLinkWeb(f.url.trim()) || (f.eventLabel?.trim() ?? '').isEmpty,
  )) {
    return 'Cada celebración necesita un link https:// y un nombre.';
  }
  final pasos = a.siteProcess ?? const <PasoSitio>[];
  if (pasos.length > 8) return 'La forma de trabajar admite hasta 8 pasos.';
  if (pasos.any((p) => p.title.trim().isEmpty || p.text.trim().isEmpty)) {
    return 'Cada paso necesita título y descripción.';
  }
  final valores = a.siteValues ?? const <PasoSitio>[];
  if (valores.length > 8) return 'Lo que te distingue admite hasta 8 puntos.';
  if (valores.any((p) => p.title.trim().isEmpty || p.text.trim().isEmpty)) {
    return 'Cada punto de lo que te distingue necesita título y descripción.';
  }
  final resenas = a.siteReviews ?? const <ResenaSitio>[];
  if (resenas.any((r) => r.author.trim().isEmpty || r.text.trim().isEmpty)) {
    return 'Cada reseña necesita nombre y comentario.';
  }
  if (a.siteMaxEventsPerDay < 1 || a.siteMaxEventsPerDay > 50) {
    return 'Los eventos por día deben ser de 1 a 50.';
  }
  return null;
}

/// Solo http o https: el link se abre a los prospectos.
bool esLinkWeb(String texto) {
  final uri = Uri.tryParse(texto);
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}

String? _limpio(String? v) => (v?.trim().isEmpty ?? true) ? null : v!.trim();

/// Ajustes del planeador. Solo el admin; el tenant sale de la sesión.
class AjustesEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AjustesTenant> obtener(Session session) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    return ajustesDe(await _tenant(session, ctx));
  }

  Future<AjustesTenant> guardarTelefono(
    Session session,
    String? telefono,
  ) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    final error = dom.validarTelefonoContacto(telefono);
    if (error != null) {
      throw AetherException(code: 'invalid_request', message: error);
    }
    final numero = dom.normalizarTelefono(telefono);
    final nuevo = await session.db.transaction((tx) async {
      final actual = (await Tenant.db.findById(
        session,
        ctx.tenantId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      ))!;
      if (actual.sitePhone == numero) return actual;
      final actualizado = await Tenant.db.updateRow(
        session,
        actual.copyWith(sitePhone: numero, updatedAt: DateTime.now().toUtc()),
        columns: (t) => [t.sitePhone, t.updatedAt],
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'tenant',
        entityId: ctx.tenantId,
        action: 'contact_phone_update',
        before: {'sitePhone': actual.sitePhone},
        after: {'sitePhone': numero},
        transaction: tx,
      );
      return actualizado;
    });
    await revalidarSitio(session, ctx.tenantId);
    return ajustesDe(nuevo);
  }

  Future<AjustesTenant> guardar(Session session, AjustesTenant a) async {
    final ctx = await requerirEquipo(session, roles: {Role.adminPlaneador});
    final error = validarAjustes(a);
    if (error != null) {
      throw AetherException(code: 'invalid_request', message: error);
    }
    final actual = await _tenant(session, ctx);
    final telefono = _limpio(a.sitePhone);
    if (telefono != actual.sitePhone) {
      final error = dom.validarTelefonoContacto(telefono);
      if (error != null) {
        throw AetherException(code: 'invalid_request', message: error);
      }
    }
    final nuevo = await session.db.transaction((tx) async {
      final t = await Tenant.db.updateRow(
        session,
        actual.copyWith(
          ivaIncluido: a.ivaIncluido,
          quoteValidityDays: a.quoteValidityDays,
          paymentMethods: [
            for (final m in a.paymentMethods)
              if (m.trim().isNotEmpty) m.trim().toLowerCase(),
          ],
          paymentPlanTemplate: a.paymentPlanTemplate,
          baseChecklist: [
            for (final c in a.baseChecklist)
              if (c.trim().isNotEmpty) c.trim(),
          ],
          siteHeadline: _limpio(a.siteHeadline),
          siteSubheadline: _limpio(a.siteSubheadline),
          siteWhatsapp: _limpio(a.siteWhatsapp),
          sitePhone: telefono == actual.sitePhone
              ? telefono
              : dom.normalizarTelefono(telefono),
          siteEmail: _limpio(a.siteEmail),
          siteAddress: _limpio(a.siteAddress),
          siteInstagram: _limpio(a.siteInstagram),
          siteFacebook: _limpio(a.siteFacebook),
          siteEventsDone: a.siteEventsDone,
          siteRating: a.siteRating,
          siteFaq: [
            for (final f in a.siteFaq)
              FaqItem(question: f.question.trim(), answer: f.answer.trim()),
          ],
          privacyNoticeUrl: _limpio(a.privacyNoticeUrl),
          siteAbout: _limpio(a.siteAbout),
          siteHeroImageUrl: _limpio(a.siteHeroImageUrl),
          siteHeroVideoUrl: _limpio(a.siteHeroVideoUrl),
          siteReelUrl: _limpio(a.siteReelUrl),
          siteAboutImageUrl: _limpio(a.siteAboutImageUrl),
          siteBannerImageUrl: _limpio(a.siteBannerImageUrl),
          siteReviews: [
            for (final r in a.siteReviews ?? const <ResenaSitio>[])
              ResenaSitio(
                author: r.author.trim(),
                text: r.text.trim(),
                eventLabel: _limpio(r.eventLabel),
              ),
          ],
          siteCelebrations: [
            for (final f in a.siteCelebrations ?? const <FotoGaleria>[])
              FotoGaleria(
                url: f.url.trim(),
                eventLabel: _limpio(f.eventLabel),
                caption: _limpio(f.caption),
              ),
          ],
          siteValues: [
            for (final p in a.siteValues ?? const <PasoSitio>[])
              PasoSitio(title: p.title.trim(), text: p.text.trim()),
          ],
          siteProcess: [
            for (final p in a.siteProcess ?? const <PasoSitio>[])
              PasoSitio(title: p.title.trim(), text: p.text.trim()),
          ],
          siteGallery: [
            for (final f in a.siteGallery ?? const <FotoGaleria>[])
              FotoGaleria(
                url: f.url.trim(),
                eventLabel: _limpio(f.eventLabel),
                caption: _limpio(f.caption),
                album: _limpio(f.album),
              ),
          ],
          siteMaxEventsPerDay: a.siteMaxEventsPerDay,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await registrarAuditoria(
        session,
        tenantId: ctx.tenantId,
        actor: Actor.equipo(ctx.userId),
        entity: 'tenant',
        entityId: actual.id!,
        action: 'settings_update',
        before: {
          'ivaIncluido': actual.ivaIncluido,
          'quoteValidityDays': actual.quoteValidityDays,
          'privacyNoticeUrl': actual.privacyNoticeUrl,
        },
        after: {
          'ivaIncluido': a.ivaIncluido,
          'quoteValidityDays': a.quoteValidityDays,
          'privacyNoticeUrl': _limpio(a.privacyNoticeUrl),
        },
        transaction: tx,
      );
      return t;
    });
    await revalidarSitio(session, ctx.tenantId);
    return ajustesDe(nuevo);
  }

  Future<Tenant> _tenant(Session session, ContextoEquipo ctx) async =>
      (await Tenant.db.findById(session, ctx.tenantId))!;
}
