import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/fotos_providers.dart';

/// Hasta cuántas fotos admite una opción (igual que el servidor).
const maximoFotosOpcion = 10;

/// Fotos de una opción: se suben desde el dispositivo, la primera es la
/// portada, cualquier otra se puede volver portada y todas se pueden quitar.
class EditorFotos extends ConsumerStatefulWidget {
  const EditorFotos({
    super.key,
    required this.iniciales,
    required this.alCambiar,
    this.alSubir,
    this.maximo = maximoFotosOpcion,
    this.deInventario = false,
    this.subirFoto,
    this.inspiracion = false,
  });

  /// Cuántas fotos admite (un artículo del inventario lleva una).
  final int maximo;

  /// Sube a la carpeta del inventario en lugar de la del catálogo.
  final bool deInventario;
  final Future<String> Function(FotoElegida)? subirFoto;
  final bool inspiracion;

  final List<String> iniciales;

  /// Recibe los links de las fotos ya subidas, en orden.
  final ValueChanged<List<String>> alCambiar;

  /// Avisa cuando empieza (true) y termina (false) una subida, para no
  /// guardar a medias.
  final ValueChanged<bool>? alSubir;

  @override
  ConsumerState<EditorFotos> createState() => _EditorFotosState();
}

class _EditorFotosState extends ConsumerState<EditorFotos> {
  late final List<String> _fotos = [...widget.iniciales];
  int _subiendo = 0;
  String? _error;

  int get _libres => widget.maximo - _fotos.length - _subiendo;

  void _cambiar(void Function() cambio) {
    setState(cambio);
    widget.alCambiar([..._fotos]);
  }

  Future<void> _elegir() async {
    setState(() => _error = null);
    final List<FotoElegida> elegidas;
    try {
      elegidas = await ref.read(elegirFotosProvider)(_libres);
    } on Object {
      setState(() => _error = 'No pudimos abrir tus fotos.');
      return;
    }
    if (elegidas.isEmpty || !mounted) return;
    setState(() => _subiendo += elegidas.length);
    widget.alSubir?.call(true);
    var fallidas = 0;
    String? motivo;
    for (final foto in elegidas) {
      try {
        final subir = widget.subirFoto;
        final link = subir != null
            ? await subir(foto)
            : await ref.read(
                widget.deInventario
                    ? subirFotoArticuloProvider
                    : subirFotoProvider,
              )(foto);
        if (!mounted) return;
        _cambiar(() => _fotos.add(link));
      } on AetherException catch (e) {
        fallidas++;
        motivo = e.message;
      } on Object {
        fallidas++;
      }
      if (!mounted) return;
      setState(() => _subiendo--);
    }
    widget.alSubir?.call(false);
    if (fallidas > 0) {
      setState(
        () => _error =
            motivo ??
            (fallidas == 1
                ? 'Una foto no se pudo subir. Intenta de nuevo.'
                : '$fallidas fotos no se pudieron subir. Intenta de nuevo.'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.inspiracion
              ? 'Fotos de inspiración'
              : widget.maximo == 1
              ? 'Foto'
              : 'Fotos',
          style: tema.textTheme.labelLarge,
        ),
        const SizedBox(height: 4),
        Text(
          widget.inspiracion
              ? 'Adjunta referencias de lo que buscas. JPG, PNG o WEBP, hasta ${widget.maximo}.'
              : widget.maximo == 1
              ? 'JPG, PNG o WEBP.'
              : 'La primera es la portada; el cliente ve todas al tocarla. '
                    'JPG, PNG o WEBP, hasta ${widget.maximo}.',
          style: tema.textTheme.bodySmall?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < _fotos.length; i++)
              _Miniatura(
                key: ValueKey(_fotos[i]),
                url: _fotos[i],
                portada: i == 0,
                numero: i + 1,
                alHacerPortada: i == 0
                    ? null
                    : () =>
                          _cambiar(() => _fotos.insert(0, _fotos.removeAt(i))),
                alQuitar: () => _cambiar(() => _fotos.removeAt(i)),
              ),
            for (var i = 0; i < _subiendo; i++) const _Subiendo(),
            if (_libres > 0)
              _BotonSubir(alTocar: _subiendo > 0 ? null : _elegir),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(
            _error!,
            style: tema.textTheme.bodySmall?.copyWith(
              color: tema.colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }
}

const _lado = 96.0;

class _Miniatura extends StatelessWidget {
  const _Miniatura({
    super.key,
    required this.url,
    required this.portada,
    required this.numero,
    required this.alHacerPortada,
    required this.alQuitar,
  });

  final String url;
  final bool portada;
  final int numero;
  final VoidCallback? alHacerPortada;
  final VoidCallback alQuitar;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    Widget boton(IconData icono, String ayuda, VoidCallback alTocar) =>
        Material(
          color: Colors.black.withValues(alpha: 0.6),
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: ayuda,
            visualDensity: VisualDensity.compact,
            iconSize: 18,
            color: Colors.white,
            onPressed: alTocar,
            icon: Icon(icono),
          ),
        );

    return Semantics(
      container: true,
      label: portada ? 'Foto $numero, portada' : 'Foto $numero',
      child: SizedBox.square(
        dimension: _lado,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ColoredBox(
                  color: colores.surfaceContainerHighest,
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => Icon(
                      Icons.broken_image_outlined,
                      color: colores.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colores.outlineVariant),
                  ),
                ),
              ),
            ),
            if (portada)
              Positioned(
                left: 6,
                bottom: 6,
                // La etiqueta de la foto ya dice que es la portada.
                child: ExcludeSemantics(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colores.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Portada',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colores.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 2,
              right: 2,
              child: boton(Icons.close, 'Quitar foto $numero', alQuitar),
            ),
            if (alHacerPortada != null)
              Positioned(
                top: 2,
                left: 2,
                child: boton(
                  Icons.star_outline,
                  'Usar foto $numero como portada',
                  alHacerPortada!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Subiendo extends StatelessWidget {
  const _Subiendo();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Subiendo foto',
      child: Container(
        width: _lado,
        height: _lado,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const SizedBox.square(
          dimension: 28,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
      ),
    );
  }
}

class _BotonSubir extends StatelessWidget {
  const _BotonSubir({required this.alTocar});

  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Subir fotos',
      excludeSemantics: true,
      child: InkWell(
        onTap: alTocar,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: _lado,
          height: _lado,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: colores.outline),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_photo_alternate_outlined,
                color: alTocar == null ? colores.outline : colores.primary,
              ),
              const SizedBox(height: 4),
              Text(
                'Subir fotos',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
