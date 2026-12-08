import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui/ui.dart';

import '../data/fotos_providers.dart';

/// Logos del planeador en Mi marca: uno para fondos oscuros (menú del panel,
/// página web) y otro opcional para fondos claros. Cada uno se sube, cambia o
/// quita por separado, con su vista previa sobre su fondo.
class CampoLogo extends StatelessWidget {
  const CampoLogo({
    super.key,
    required this.logoOscuro,
    required this.logoClaro,
    required this.nombre,
    required this.alCambiarOscuro,
    required this.alCambiarClaro,
    this.alSubir,
  });

  final String? logoOscuro;
  final String? logoClaro;

  /// Se muestra si no hay logo, igual que en el menú.
  final String nombre;
  final ValueChanged<String?> alCambiarOscuro;
  final ValueChanged<String?> alCambiarClaro;
  final ValueChanged<bool>? alSubir;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Logo', style: tema.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          'Sube una versión para cada fondo, mejor en PNG con fondo '
          'transparente. Si no subes la de fondo claro, se usa la otra.',
          style: tema.textTheme.bodySmall?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _RanuraLogo(
                titulo: 'Para fondo oscuro',
                ayuda: 'Menú del panel y tu página web',
                logo: logoOscuro,
                muestra: logoOscuro,
                nombre: nombre,
                fondo: ColoresAether.negro,
                colorTexto: Colors.white,
                alCambiar: alCambiarOscuro,
                alSubir: alSubir,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RanuraLogo(
                titulo: 'Para fondo claro',
                ayuda: logoClaro == null && logoOscuro != null
                    ? 'Ahora se usa el de fondo oscuro'
                    : 'Inicio en celular y fondos blancos',
                logo: logoClaro,
                muestra: logoClaro ?? logoOscuro,
                nombre: nombre,
                fondo: Colors.white,
                colorTexto: ColoresAether.negro,
                alCambiar: alCambiarClaro,
                alSubir: alSubir,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RanuraLogo extends ConsumerStatefulWidget {
  const _RanuraLogo({
    required this.titulo,
    required this.ayuda,
    required this.logo,
    required this.muestra,
    required this.nombre,
    required this.fondo,
    required this.colorTexto,
    required this.alCambiar,
    required this.alSubir,
  });

  final String titulo;
  final String ayuda;

  /// El logo guardado para este fondo (nulo si no hay).
  final String? logo;

  /// Lo que se ve en la vista previa: puede ser el del otro fondo.
  final String? muestra;
  final String nombre;
  final Color fondo;
  final Color colorTexto;
  final ValueChanged<String?> alCambiar;
  final ValueChanged<bool>? alSubir;

  @override
  ConsumerState<_RanuraLogo> createState() => _RanuraLogoState();
}

class _RanuraLogoState extends ConsumerState<_RanuraLogo> {
  bool _subiendo = false;
  String? _error;

  Future<void> _subir() async {
    setState(() => _error = null);
    final FotoElegida? foto;
    try {
      foto = await ref.read(elegirLogoProvider)();
    } on Object {
      setState(() => _error = 'No pudimos abrir tus fotos.');
      return;
    }
    if (foto == null || !mounted) return;
    setState(() => _subiendo = true);
    widget.alSubir?.call(true);
    try {
      final link = await ref.read(subirLogoProvider)(foto);
      widget.alCambiar(link);
    } on AetherException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } on Object {
      if (mounted) {
        setState(() => _error = 'El logo no se pudo subir. Intenta de nuevo.');
      }
    } finally {
      widget.alSubir?.call(false);
      if (mounted) setState(() => _subiendo = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.titulo, style: tema.textTheme.labelLarge),
        const SizedBox(height: 6),
        Container(
          height: 88,
          padding: const EdgeInsets.all(12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.fondo,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tema.colorScheme.outlineVariant),
          ),
          child: _subiendo
              ? const CircularProgressIndicator()
              : LogoPlaneador(
                  logo: widget.muestra,
                  nombre: widget.nombre,
                  colorTexto: widget.colorTexto,
                  alto: 56,
                ),
        ),
        const SizedBox(height: 4),
        Text(
          widget.ayuda,
          style: tema.textTheme.bodySmall?.copyWith(
            color: tema.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            FilledButton.tonalIcon(
              onPressed: _subiendo ? null : _subir,
              icon: const Icon(Icons.upload_outlined),
              label: Text(
                widget.logo == null ? 'Subir' : 'Cambiar',
                semanticsLabel:
                    '${widget.logo == null ? 'Subir' : 'Cambiar'} logo '
                    '${widget.titulo.toLowerCase()}',
              ),
            ),
            if (widget.logo != null)
              TextButton.icon(
                onPressed: _subiendo ? null : () => widget.alCambiar(null),
                icon: const Icon(Icons.delete_outline),
                label: Text(
                  'Quitar',
                  semanticsLabel: 'Quitar logo ${widget.titulo.toLowerCase()}',
                ),
              ),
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

/// Logo del planeador; si no tiene (o no carga), su nombre comercial.
class LogoPlaneador extends StatelessWidget {
  const LogoPlaneador({
    super.key,
    required this.logo,
    required this.nombre,
    required this.colorTexto,
    this.alto = 48,
  });

  final String? logo;
  final String nombre;
  final Color colorTexto;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final texto = Text(
      nombre,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: colorTexto,
        fontWeight: FontWeight.w800,
      ),
    );
    final url = logo;
    if (url == null) return texto;
    return Semantics(
      image: true,
      label: 'Logo de $nombre',
      excludeSemantics: true,
      child: Image.network(
        url,
        height: alto,
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => texto,
      ),
    );
  }
}
