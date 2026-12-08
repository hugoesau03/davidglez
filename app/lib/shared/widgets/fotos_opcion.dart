import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';

/// Fotos de una opción en orden, la portada primero. Las opciones guardadas
/// antes de admitir varias fotos solo tienen [QuoteOption.photoUrl].
List<String> fotosDeOpcion(QuoteOption o) =>
    o.photoUrls ??
    [if (o.photoUrl != null && o.photoUrl!.isNotEmpty) o.photoUrl!];

/// Miniatura de la portada; si hay más fotos lo indica, y al tocarla abre la
/// galería. Nulo si la opción no tiene fotos (sin hueco en la lista).
class MiniaturaFotos extends StatelessWidget {
  const MiniaturaFotos({
    super.key,
    required this.fotos,
    required this.nombre,
    this.tamano = 56,
  });

  static Widget? o(List<String> fotos, String nombre) =>
      fotos.isEmpty ? null : MiniaturaFotos(fotos: fotos, nombre: nombre);

  final List<String> fotos;
  final String nombre;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: fotos.length == 1
          ? 'Ver foto de $nombre'
          : 'Ver ${fotos.length} fotos de $nombre',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => verFotos(context, fotos, titulo: nombre),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _Imagen(fotos.first, ancho: tamano, alto: tamano),
            ),
            if (fotos.length > 1)
              Positioned(
                right: 4,
                bottom: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.photo_library_outlined,
                        size: 11,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${fotos.length}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colores.outlineVariant),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Abre la galería de [fotos] empezando en [inicial].
Future<void> verFotos(
  BuildContext context,
  List<String> fotos, {
  required String titulo,
  int inicial = 0,
}) => showDialog<void>(
  context: context,
  barrierColor: Colors.black.withValues(alpha: 0.85),
  builder: (_) => GaleriaFotos(fotos: fotos, titulo: titulo, inicial: inicial),
);

/// Galería a pantalla casi completa: se desliza con el dedo o con las
/// flechas, y dice en qué foto vas.
class GaleriaFotos extends StatefulWidget {
  const GaleriaFotos({
    super.key,
    required this.fotos,
    required this.titulo,
    this.inicial = 0,
  });

  final List<String> fotos;
  final String titulo;
  final int inicial;

  @override
  State<GaleriaFotos> createState() => _GaleriaFotosState();
}

class _GaleriaFotosState extends State<GaleriaFotos> {
  late final _paginas = PageController(initialPage: widget.inicial);
  late int _actual = widget.inicial;

  @override
  void dispose() {
    _paginas.dispose();
    super.dispose();
  }

  void _ir(int i) => _paginas.animateToPage(
    i,
    duration: const Duration(milliseconds: 280),
    curve: Curves.easeOutCubic,
  );

  @override
  Widget build(BuildContext context) {
    final total = widget.fotos.length;
    final textos = Theme.of(context).textTheme;
    Widget flecha(IconData icono, String ayuda, int destino) =>
        IconButton.filled(
          tooltip: ayuda,
          style: IconButton.styleFrom(
            backgroundColor: Colors.black54,
            foregroundColor: Colors.white,
          ),
          onPressed: destino < 0 || destino >= total
              ? null
              : () => _ir(destino),
          icon: Icon(icono),
        );

    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      shape: const RoundedRectangleBorder(),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.titulo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textos.titleMedium?.copyWith(color: Colors.white),
                  ),
                ),
                if (total > 1)
                  Text(
                    '${_actual + 1} de $total',
                    style: textos.labelLarge?.copyWith(color: Colors.white70),
                  ),
                IconButton(
                  tooltip: 'Cerrar',
                  color: Colors.white,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _paginas,
                      itemCount: total,
                      onPageChanged: (i) => setState(() => _actual = i),
                      itemBuilder: (_, i) => ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: _Imagen(
                          widget.fotos[i],
                          ajuste: BoxFit.contain,
                          fondo: Colors.black,
                        ),
                      ),
                    ),
                    if (total > 1) ...[
                      Positioned(
                        left: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: flecha(
                            Icons.chevron_left,
                            'Foto anterior',
                            _actual - 1,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: flecha(
                            Icons.chevron_right,
                            'Foto siguiente',
                            _actual + 1,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (total > 1) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < total; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _actual ? 18 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: i == _actual ? Colors.white : Colors.white38,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Imagen extends StatelessWidget {
  const _Imagen(
    this.url, {
    this.ancho,
    this.alto,
    this.ajuste = BoxFit.cover,
    this.fondo,
  });

  final String url;
  final double? ancho;
  final double? alto;
  final BoxFit ajuste;
  final Color? fondo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return ColoredBox(
      color: fondo ?? colores.surfaceContainerHighest,
      child: Image.network(
        url,
        width: ancho,
        height: alto,
        fit: ajuste,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => SizedBox(
          width: ancho,
          height: alto,
          child: Icon(
            Icons.broken_image_outlined,
            color: colores.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
