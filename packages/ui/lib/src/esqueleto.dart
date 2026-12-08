import 'package:flutter/material.dart';

/// Bloque gris de carga. Las pantallas usan esqueletos en lugar de spinners
/// (ver "Aether Eventos · Pantallas.md", reglas para todas las pantallas).
/// Late suavemente mientras carga, salvo con "reducir movimiento".
class Esqueleto extends StatelessWidget {
  const Esqueleto({super.key, this.ancho, this.alto = 16, this.radio = 8});

  final double? ancho;
  final double alto;
  final double radio;

  @override
  Widget build(BuildContext context) {
    final bloque = Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(radio),
      ),
    );
    // Dentro de una tarjeta de carga ya late todo junto.
    return _Pulso.dentro(context) ? bloque : _Pulso(child: bloque);
  }
}

/// Tarjeta de carga con la forma de las tarjetas reales: su borde, un círculo
/// (si [conIcono]) y [lineas] renglones grises.
class TarjetaEsqueleto extends StatelessWidget {
  const TarjetaEsqueleto({
    super.key,
    this.alto = 88,
    this.lineas = 2,
    this.conIcono = true,
  });

  final double alto;
  final int lineas;
  final bool conIcono;

  @override
  Widget build(BuildContext context) {
    return _Pulso(
      child: Card(
        child: SizedBox(
          height: alto,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                if (conIcono) ...[
                  const Esqueleto(ancho: 40, alto: 40, radio: 20),
                  const SizedBox(width: 14),
                ],
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < lineas; i++) ...[
                        if (i > 0) const SizedBox(height: 10),
                        FractionallySizedBox(
                          // La primera línea más larga, como un título.
                          widthFactor: i == 0 ? 0.6 : 0.4,
                          child: Esqueleto(alto: i == 0 ? 14 : 11),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lista de tarjetas de carga, para pantallas que muestran una lista.
class ListaEsqueleto extends StatelessWidget {
  const ListaEsqueleto({
    super.key,
    this.cantidad = 5,
    this.alto = 88,
    this.lineas = 2,
    this.conIcono = true,
    this.padding = const EdgeInsets.all(16),
  });

  final int cantidad;
  final double alto;
  final int lineas;
  final bool conIcono;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: padding,
      physics: const NeverScrollableScrollPhysics(),
      // Toma la altura de su contenido: sirve también dentro de otra lista.
      shrinkWrap: true,
      children: [
        for (var i = 0; i < cantidad; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TarjetaEsqueleto(
              alto: alto,
              lineas: lineas,
              conIcono: conIcono,
            ),
          ),
      ],
    );
  }
}

/// Formulario de carga: etiquetas y campos con la forma de los reales, y el
/// botón al final. Para pantallas de configuración.
class FormularioEsqueleto extends StatelessWidget {
  const FormularioEsqueleto({
    super.key,
    this.campos = 5,
    this.anchoMaximo = 600,
  });

  final int campos;
  final double anchoMaximo;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: anchoMaximo),
        child: _Pulso(
          child: ListView(
            padding: const EdgeInsets.all(16),
            physics: const NeverScrollableScrollPhysics(),
            // Toma la altura de su contenido: sirve también dentro de otra lista.
            shrinkWrap: true,
            children: [
              const FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 0.35,
                child: Esqueleto(alto: 22),
              ),
              const SizedBox(height: 20),
              for (var i = 0; i < campos; i++) ...[
                const Esqueleto(alto: 56, radio: 22),
                const SizedBox(height: 16),
              ],
              const SizedBox(height: 8),
              const Esqueleto(alto: 52, radio: 26),
            ],
          ),
        ),
      ),
    );
  }
}

/// Late (opacidad 55 % ↔ 100 %) todo lo que tiene dentro, junto.
class _Pulso extends StatefulWidget {
  const _Pulso({required this.child});

  final Widget child;

  static bool dentro(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_DentroDePulso>() != null;

  @override
  State<_Pulso> createState() => _PulsoState();
}

class _PulsoState extends State<_Pulso> with SingleTickerProviderStateMixin {
  late final _control = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
    lowerBound: 0.55,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _control
        ..stop()
        ..value = 1;
    } else if (!_control.isAnimating) {
      _control.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _control.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Cargando',
    child: ExcludeSemantics(
      child: _DentroDePulso(
        child: FadeTransition(opacity: _control, child: widget.child),
      ),
    ),
  );
}

class _DentroDePulso extends InheritedWidget {
  const _DentroDePulso({required super.child});

  @override
  bool updateShouldNotify(_DentroDePulso oldWidget) => false;
}
