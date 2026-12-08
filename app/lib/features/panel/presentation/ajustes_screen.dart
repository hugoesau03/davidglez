import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui/ui.dart';

import 'acciones_panel.dart';
import '../data/panel_providers.dart';

/// Texto con un elemento por línea → lista sin vacíos.
List<String> lineas(String texto) => [
  for (final l in texto.split('\n'))
    if (l.trim().isNotEmpty) l.trim(),
];

/// Preguntas frecuentes escritas como `Pregunta | Respuesta` por línea.
({List<FaqItem> faq, String? error}) leerFaq(String texto) {
  final faq = <FaqItem>[];
  for (final l in lineas(texto)) {
    final partes = l.split('|');
    if (partes.length < 2 ||
        partes.first.trim().isEmpty ||
        partes.sublist(1).join('|').trim().isEmpty) {
      return (faq: faq, error: 'Usa el formato: Pregunta | Respuesta ("$l").');
    }
    faq.add(
      FaqItem(
        question: partes.first.trim(),
        answer: partes.sublist(1).join('|').trim(),
      ),
    );
  }
  return (faq: faq, error: null);
}

/// Reseñas escritas como `Nombre | Comentario | Tipo de evento` (el tipo es
/// opcional).
({List<ResenaSitio> resenas, String? error}) leerResenas(String texto) {
  final resenas = <ResenaSitio>[];
  for (final l in lineas(texto)) {
    final p = l.split('|').map((x) => x.trim()).toList();
    if (p.length < 2 || p[0].isEmpty || p[1].isEmpty) {
      return (
        resenas: resenas,
        error: 'Usa el formato: Nombre | Comentario ("$l").',
      );
    }
    resenas.add(
      ResenaSitio(
        author: p[0],
        text: p[1],
        eventLabel: p.length > 2 && p[2].isNotEmpty ? p[2] : null,
      ),
    );
  }
  return (resenas: resenas, error: null);
}

/// Pasos escritos como `Título | Descripción`.
({List<PasoSitio> pasos, String? error}) leerPasos(String texto) {
  final pasos = <PasoSitio>[];
  for (final l in lineas(texto)) {
    final p = l.split('|').map((x) => x.trim()).toList();
    if (p.length < 2 || p[0].isEmpty || p[1].isEmpty) {
      return (
        pasos: pasos,
        error: 'Usa el formato: Título | Descripción ("$l").',
      );
    }
    pasos.add(PasoSitio(title: p[0], text: p[1]));
  }
  return (pasos: pasos, error: null);
}

/// Galería escrita como `Link | Tipo de evento | Descripción | Publicación`
/// (todo menos el link es opcional). Las fotos con la misma publicación van
/// en un solo cuadro de la página y se recorren en carrusel.
List<FotoGaleria> leerGaleria(String texto) => [
  for (final l in lineas(texto))
    () {
      final p = l.split('|').map((x) => x.trim()).toList();
      return FotoGaleria(
        url: p[0],
        eventLabel: p.length > 1 && p[1].isNotEmpty ? p[1] : null,
        caption: p.length > 2 && p[2].isNotEmpty ? p[2] : null,
        album: p.length > 3 && p[3].isNotEmpty ? p[3] : null,
      );
    }(),
];

/// Precios y pagos (P24), plantillas (P23) y contenido de la página web (P21).
class AjustesScreen extends ConsumerWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ajustes = ref.watch(ajustesProvider);
    return Scaffold(
      appBar: BarraPanel(
        leading: BackButton(
          onPressed: () => context.go('/panel/configuracion'),
        ),
        title: const Text('Ajustes del planeador'),
        actions: const [AccionesPanel()],
      ),
      body: ajustes.when(
        loading: () => const FormularioEsqueleto(campos: 7),
        error: (_, _) => Center(
          child: EstadoError(
            mensaje: 'No pudimos cargar los ajustes.',
            alReintentar: () => ref.invalidate(ajustesProvider),
          ),
        ),
        data: (a) => FormularioAjustes(ajustes: a),
      ),
    );
  }
}

class FormularioAjustes extends ConsumerStatefulWidget {
  const FormularioAjustes({super.key, required this.ajustes});

  final AjustesTenant ajustes;

  @override
  ConsumerState<FormularioAjustes> createState() => _FormularioAjustesState();
}

class _FormularioAjustesState extends ConsumerState<FormularioAjustes> {
  late final _vigencia = TextEditingController(
    text: '${widget.ajustes.quoteValidityDays}',
  );
  late final _metodos = TextEditingController(
    text: widget.ajustes.paymentMethods.join('\n'),
  );
  late final _plan = TextEditingController(
    text: widget.ajustes.paymentPlanTemplate.join(' / '),
  );
  late final _checklist = TextEditingController(
    text: widget.ajustes.baseChecklist.join('\n'),
  );
  late final _titulo = TextEditingController(text: widget.ajustes.siteHeadline);
  late final _subtitulo = TextEditingController(
    text: widget.ajustes.siteSubheadline,
  );
  late final _whatsapp = TextEditingController(
    text: widget.ajustes.siteWhatsapp,
  );
  late final _telefono = TextEditingController(text: widget.ajustes.sitePhone);
  late final _correo = TextEditingController(text: widget.ajustes.siteEmail);
  late final _direccion = TextEditingController(
    text: widget.ajustes.siteAddress,
  );
  late final _instagram = TextEditingController(
    text: widget.ajustes.siteInstagram,
  );
  late final _facebook = TextEditingController(
    text: widget.ajustes.siteFacebook,
  );
  late final _eventos = TextEditingController(
    text: widget.ajustes.siteEventsDone?.toString() ?? '',
  );
  late final _calificacion = TextEditingController(
    text: widget.ajustes.siteRating?.toString() ?? '',
  );
  late final _sobre = TextEditingController(text: widget.ajustes.siteAbout);
  late final _portada = TextEditingController(
    text: widget.ajustes.siteHeroImageUrl,
  );
  late final _videoPortada = TextEditingController(
    text: widget.ajustes.siteHeroVideoUrl,
  );
  late final _reel = TextEditingController(text: widget.ajustes.siteReelUrl);
  late final _fotoSobre = TextEditingController(
    text: widget.ajustes.siteAboutImageUrl,
  );
  late final _banda = TextEditingController(
    text: widget.ajustes.siteBannerImageUrl,
  );
  late final _resenas = TextEditingController(
    text: (widget.ajustes.siteReviews ?? const <ResenaSitio>[])
        .map(
          (r) =>
              '${r.author} | ${r.text}'
              '${r.eventLabel == null ? '' : ' | ${r.eventLabel}'}',
        )
        .join('\n'),
  );
  late final _celebraciones = TextEditingController(
    text: (widget.ajustes.siteCelebrations ?? const <FotoGaleria>[])
        .map(
          (f) =>
              '${f.url} | ${f.eventLabel ?? ''}'
              '${f.caption == null ? '' : ' | ${f.caption}'}',
        )
        .join('\n'),
  );
  late final _valores = TextEditingController(
    text: (widget.ajustes.siteValues ?? const <PasoSitio>[])
        .map((p) => '${p.title} | ${p.text}')
        .join('\n'),
  );
  late final _pasos = TextEditingController(
    text: (widget.ajustes.siteProcess ?? const <PasoSitio>[])
        .map((p) => '${p.title} | ${p.text}')
        .join('\n'),
  );
  late final _galeria = TextEditingController(
    text: (widget.ajustes.siteGallery ?? const <FotoGaleria>[])
        .map(
          (f) => [
            f.url,
            if (f.eventLabel != null || f.caption != null || f.album != null)
              f.eventLabel ?? '',
            if (f.caption != null || f.album != null) f.caption ?? '',
            ?f.album,
          ].join(' | '),
        )
        .join('\n'),
  );
  late final _porDia = TextEditingController(
    text: '${widget.ajustes.siteMaxEventsPerDay}',
  );
  late final _aviso = TextEditingController(
    text: widget.ajustes.privacyNoticeUrl,
  );
  late final _faq = TextEditingController(
    text: widget.ajustes.siteFaq
        .map((f) => '${f.question} | ${f.answer}')
        .join('\n'),
  );
  late bool _ivaIncluido = widget.ajustes.ivaIncluido;
  bool _guardando = false;

  @override
  void dispose() {
    for (final c in [
      _vigencia,
      _metodos,
      _plan,
      _checklist,
      _titulo,
      _subtitulo,
      _whatsapp,
      _telefono,
      _correo,
      _direccion,
      _instagram,
      _facebook,
      _eventos,
      _calificacion,
      _faq,
      _aviso,
      _sobre,
      _portada,
      _videoPortada,
      _reel,
      _fotoSobre,
      _banda,
      _resenas,
      _celebraciones,
      _valores,
      _pasos,
      _galeria,
      _porDia,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _texto(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _guardar() async {
    final mensajes = ScaffoldMessenger.of(context);
    final plan = [
      for (final p in _plan.text.split(RegExp(r'[/,\s]+')))
        if (p.isNotEmpty) int.tryParse(p) ?? -1,
    ];
    final faq = leerFaq(_faq.text);
    final resenas = leerResenas(_resenas.text);
    final pasos = leerPasos(_pasos.text);
    final valores = leerPasos(_valores.text);
    final porDia = int.tryParse(_porDia.text.trim());
    final vigencia = int.tryParse(_vigencia.text.trim());
    final calificacion = _calificacion.text.trim().isEmpty
        ? null
        : double.tryParse(_calificacion.text.trim().replaceAll(',', '.'));
    final eventos = _eventos.text.trim().isEmpty
        ? null
        : int.tryParse(_eventos.text.trim());
    String? error;
    if (vigencia == null) error = 'La vigencia debe ser un número de días.';
    if (plan.any((p) => p <= 0) || plan.fold<int>(0, (s, p) => s + p) != 100) {
      error = 'El plan de pagos base debe sumar 100 % (ej. 30 / 35 / 35).';
    }
    error ??= faq.error;
    error ??= resenas.error;
    error ??= pasos.error;
    error ??= valores.error;
    if (porDia == null) error = 'Los eventos por día deben ser un número.';
    if (_calificacion.text.trim().isNotEmpty && calificacion == null) {
      error = 'La calificación no es un número.';
    }
    if (_eventos.text.trim().isNotEmpty && eventos == null) {
      error = 'Los eventos realizados deben ser un número.';
    }
    if (error != null) {
      mensajes.showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    setState(() => _guardando = true);
    try {
      await ref.read(guardarAjustesProvider)(
        AjustesTenant(
          ivaIncluido: _ivaIncluido,
          quoteValidityDays: vigencia!,
          paymentMethods: lineas(_metodos.text),
          paymentPlanTemplate: plan,
          baseChecklist: lineas(_checklist.text),
          siteHeadline: _texto(_titulo),
          siteSubheadline: _texto(_subtitulo),
          siteWhatsapp: _texto(_whatsapp),
          sitePhone: _texto(_telefono),
          siteEmail: _texto(_correo),
          siteAddress: _texto(_direccion),
          siteInstagram: _texto(_instagram),
          siteFacebook: _texto(_facebook),
          siteEventsDone: eventos,
          siteRating: calificacion,
          siteFaq: faq.faq,
          privacyNoticeUrl: _texto(_aviso),
          siteAbout: _texto(_sobre),
          siteHeroImageUrl: _texto(_portada),
          siteHeroVideoUrl: _texto(_videoPortada),
          siteReelUrl: _texto(_reel),
          siteAboutImageUrl: _texto(_fotoSobre),
          siteBannerImageUrl: _texto(_banda),
          siteReviews: resenas.resenas,
          siteGallery: leerGaleria(_galeria.text),
          siteCelebrations: leerGaleria(_celebraciones.text),
          siteProcess: pasos.pasos,
          siteValues: valores.pasos,
          siteMaxEventsPerDay: porDia!,
        ),
      );
      mensajes.showSnackBar(const SnackBar(content: Text('Ajustes guardados')));
    } on AetherException catch (e) {
      mensajes.showSnackBar(SnackBar(content: Text(e.message)));
    } on Object {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No pudimos guardar los ajustes.')),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Widget _campo(
    TextEditingController c,
    String etiqueta, {
    int lineas = 1,
    TextInputType? teclado,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: c,
      minLines: lineas,
      maxLines: lineas == 1 ? 1 : lineas + 3,
      keyboardType: teclado,
      decoration: InputDecoration(labelText: etiqueta),
    ),
  );

  Widget _titulo2(String t) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Text(t, style: Theme.of(context).textTheme.titleMedium),
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _titulo2('Precios y pagos'),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Precios con IVA incluido'),
              value: _ivaIncluido,
              onChanged: (v) => setState(() => _ivaIncluido = v),
            ),
            _campo(
              _vigencia,
              'Vigencia de las cotizaciones (días)',
              teclado: TextInputType.number,
            ),
            _campo(_metodos, 'Métodos de pago (uno por línea)', lineas: 3),
            _titulo2('Plantillas de evento'),
            _campo(_plan, 'Plan de pagos base (porcentajes que sumen 100)'),
            _campo(
              _checklist,
              'Pendientes que se crean en cada evento (uno por línea)',
              lineas: 3,
            ),
            _titulo2('Página web'),
            _campo(_titulo, 'Frase principal'),
            _campo(_subtitulo, 'Subtítulo', lineas: 2),
            _campo(
              _sobre,
              'Sobre nosotros (puede tener varios párrafos)',
              lineas: 6,
            ),
            _campo(
              _portada,
              'Foto de portada: link https:// (horizontal, 1920 × 1080 px)',
              teclado: TextInputType.url,
            ),
            _campo(
              _videoPortada,
              'Video de fondo de la portada: link https:// (MP4 sin sonido, menos de 5 MB)',
              teclado: TextInputType.url,
            ),
            _campo(
              _reel,
              'Video de tus eventos, con sonido: link https:// (MP4)',
              teclado: TextInputType.url,
            ),
            _campo(
              _fotoSobre,
              'Foto de "Sobre nosotros": link https:// (vertical, 1000 × 1250 px)',
              teclado: TextInputType.url,
            ),
            _campo(
              _banda,
              'Foto de la banda intermedia: link https:// (horizontal, 1920 × 800 px)',
              teclado: TextInputType.url,
            ),
            _campo(_whatsapp, 'WhatsApp', teclado: TextInputType.phone),
            _campo(_telefono, 'Teléfono', teclado: TextInputType.phone),
            _campo(_correo, 'Correo', teclado: TextInputType.emailAddress),
            _campo(_direccion, 'Dirección'),
            _campo(_instagram, 'Instagram'),
            _campo(_facebook, 'Facebook'),
            _campo(
              _eventos,
              'Eventos realizados',
              teclado: TextInputType.number,
            ),
            _campo(
              _calificacion,
              'Calificación (0 a 5)',
              teclado: const TextInputType.numberWithOptions(decimal: true),
            ),
            _campo(
              _faq,
              'Preguntas frecuentes (Pregunta | Respuesta, una por línea)',
              lineas: 4,
            ),
            _campo(
              _resenas,
              'Reseñas (Nombre | Comentario | Tipo de evento, una por línea)',
              lineas: 4,
            ),
            _campo(
              _celebraciones,
              'Lo que celebras (Link de la foto | Nombre | Descripción, una por línea)',
              lineas: 4,
            ),
            _campo(
              _valores,
              'Lo que te distingue (Título | Descripción, una por línea)',
              lineas: 4,
            ),
            _campo(
              _pasos,
              'Tu forma de trabajar (Título | Descripción, una por línea)',
              lineas: 4,
            ),
            _campo(
              _galeria,
              'Galería (Link | Tipo de evento | Descripción | Publicación, una por línea)',
              lineas: 4,
            ),
            _campo(
              _porDia,
              'Eventos que aceptas por día',
              teclado: TextInputType.number,
            ),
            _titulo2('Privacidad'),
            _campo(
              _aviso,
              'Link a tu aviso de privacidad (https://…)',
              teclado: TextInputType.url,
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _guardando ? null : _guardar,
              child: Text(_guardando ? 'Guardando…' : 'Guardar ajustes'),
            ),
          ],
        ),
      ),
    );
  }
}
