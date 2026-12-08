import 'package:flutter/material.dart';

/// Colores fijos de la marca Aether (login, menú y logo).
abstract final class ColoresAether {
  static const fondo = Color(0xFFF1F1F1);
  static const negro = Color(0xFF0E0E0E);
  static const oroClaro = Color(0xFFEBCB7A);
  static const oro = Color(0xFFC9A13B);
  static const oroOscuro = Color(0xFFA9781F);
}

/// Degradado dorado del logo y de las cintas del fondo.
const gradienteOroAether = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [ColoresAether.oroClaro, ColoresAether.oro, ColoresAether.oroOscuro],
);

/// Fondo gris claro con las esquinas negras y la cinta dorada.
class FondoAether extends StatelessWidget {
  const FondoAether({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _PintorFondo(),
    child: SizedBox.expand(child: child),
  );
}

/// [FondoPanel] detrás de una pantalla: el fondo del Scaffold y de la barra
/// de arriba quedan transparentes para que se vea (la barra se rellena al
/// desplazar el contenido debajo de ella). Lo usan el panel y el portal.
class ConFondoPanel extends StatelessWidget {
  const ConFondoPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fondo = tema.scaffoldBackgroundColor;
    return FondoPanel(
      child: Theme(
        data: tema.copyWith(
          scaffoldBackgroundColor: Colors.transparent,
          appBarTheme: tema.appBarTheme.copyWith(
            backgroundColor: WidgetStateColor.resolveWith(
              (estados) => estados.contains(WidgetState.scrolledUnder)
                  ? fondo.withValues(alpha: 0.95)
                  : Colors.transparent,
            ),
          ),
        ),
        child: child,
      ),
    );
  }
}

/// Fondo del panel, de la misma familia que el del login: ondas suaves sobre
/// el color de fondo del tema y una cinta dorada en la esquina inferior. Sin
/// las esquinas negras del login, para que los títulos y listas se lean
/// siempre. Se adapta a modo claro y oscuro.
class FondoPanel extends StatelessWidget {
  const FondoPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return CustomPaint(
      painter: _PintorPanel(
        base: tema.scaffoldBackgroundColor,
        oscuro: tema.brightness == Brightness.dark,
      ),
      child: SizedBox.expand(child: child),
    );
  }
}

class _PintorPanel extends CustomPainter {
  const _PintorPanel({required this.base, required this.oscuro});

  final Color base;
  final bool oscuro;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final d = size.shortestSide;
    canvas.drawRect(Offset.zero & size, Paint()..color = base);

    final onda = Paint()
      ..color = Colors.white.withValues(alpha: oscuro ? 0.035 : 0.7);
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.35, 0)
        ..cubicTo(w * 0.7, h * 0.12, w * 0.55, h * 0.3, w, h * 0.26)
        ..lineTo(w, 0)
        ..close(),
      onda,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, h * 0.62)
        ..cubicTo(w * 0.3, h * 0.55, w * 0.45, h * 0.85, w * 0.8, h)
        ..lineTo(0, h)
        ..close(),
      onda,
    );

    // Cinta dorada fina en la esquina inferior derecha.
    final cinta = Paint()
      ..shader = gradienteOroAether.createShader(Offset.zero & size)
      ..color = Colors.white.withValues(alpha: oscuro ? 0.5 : 0.7);
    canvas.saveLayer(
      Offset.zero & size,
      Paint()..color = Colors.white.withValues(alpha: oscuro ? 0.45 : 0.6),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w, h - d * 0.27)
        ..cubicTo(
          w - d * 0.1,
          h - d * 0.15,
          w - d * 0.2,
          h - d * 0.1,
          w - d * 0.3,
          h - d * 0.07,
        )
        ..cubicTo(
          w - d * 0.34,
          h - d * 0.05,
          w - d * 0.37,
          h - d * 0.02,
          w - d * 0.39,
          h,
        )
        ..lineTo(w - d * 0.37, h)
        ..cubicTo(
          w - d * 0.34,
          h - d * 0.035,
          w - d * 0.3,
          h - d * 0.06,
          w - d * 0.24,
          h - d * 0.085,
        )
        ..cubicTo(
          w - d * 0.15,
          h - d * 0.12,
          w - d * 0.07,
          h - d * 0.18,
          w,
          h - d * 0.25,
        )
        ..close(),
      cinta,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PintorPanel old) =>
      old.base != base || old.oscuro != oscuro;
}

class _PintorFondo extends CustomPainter {
  const _PintorFondo();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final d = size.shortestSide;
    canvas.drawRect(Offset.zero & size, Paint()..color = ColoresAether.fondo);

    // Ondas blancas suaves sobre el gris.
    final blanco = Paint()..color = Colors.white.withValues(alpha: 0.7);
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.35, 0)
        ..cubicTo(w * 0.7, h * 0.12, w * 0.55, h * 0.3, w, h * 0.26)
        ..lineTo(w, 0)
        ..close(),
      blanco,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, h * 0.62)
        ..cubicTo(w * 0.3, h * 0.55, w * 0.45, h * 0.85, w * 0.8, h)
        ..lineTo(0, h)
        ..close(),
      blanco,
    );

    final negro = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFF2A2A2A), ColoresAether.negro],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: d * 0.45));
    final orilla = Paint()
      ..shader = gradienteOroAether.createShader(Offset.zero & size);

    // Esquina superior izquierda.
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(d * 0.44, 0)
        ..cubicTo(d * 0.3, d * 0.12, d * 0.12, d * 0.24, 0, d * 0.38)
        ..close(),
      negro,
    );
    canvas.drawPath(
      Path()
        ..moveTo(d * 0.36, 0)
        ..lineTo(d * 0.44, 0)
        ..cubicTo(d * 0.34, d * 0.1, d * 0.22, d * 0.15, d * 0.12, d * 0.17)
        ..cubicTo(d * 0.07, d * 0.18, d * 0.03, d * 0.24, 0, d * 0.3)
        ..lineTo(0, d * 0.29)
        ..cubicTo(d * 0.04, d * 0.2, d * 0.09, d * 0.16, d * 0.16, d * 0.13)
        ..cubicTo(d * 0.24, d * 0.1, d * 0.31, d * 0.05, d * 0.36, 0)
        ..close(),
      orilla,
    );

    // Esquina inferior derecha.
    final negroAbajo = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFF2A2A2A), ColoresAether.negro],
      ).createShader(Rect.fromCircle(center: Offset(w, h), radius: d * 0.4));
    canvas.drawPath(
      Path()
        ..moveTo(w, h - d * 0.3)
        ..cubicTo(
          w - d * 0.12,
          h - d * 0.2,
          w - d * 0.24,
          h - d * 0.1,
          w - d * 0.36,
          h,
        )
        ..lineTo(w, h)
        ..close(),
      negroAbajo,
    );
    canvas.drawPath(
      Path()
        ..moveTo(w, h - d * 0.27)
        ..cubicTo(
          w - d * 0.1,
          h - d * 0.15,
          w - d * 0.2,
          h - d * 0.1,
          w - d * 0.3,
          h - d * 0.07,
        )
        ..cubicTo(
          w - d * 0.34,
          h - d * 0.05,
          w - d * 0.37,
          h - d * 0.02,
          w - d * 0.39,
          h,
        )
        ..lineTo(w - d * 0.37, h)
        ..cubicTo(
          w - d * 0.34,
          h - d * 0.035,
          w - d * 0.3,
          h - d * 0.06,
          w - d * 0.24,
          h - d * 0.085,
        )
        ..cubicTo(
          w - d * 0.15,
          h - d * 0.12,
          w - d * 0.07,
          h - d * 0.18,
          w,
          h - d * 0.25,
        )
        ..close(),
      orilla,
    );
  }

  @override
  bool shouldRepaint(_PintorFondo oldDelegate) => false;
}

/// Logo de Aether en dorado: un trazo vertical y una flecha hacia la derecha.
class IsotipoAether extends StatelessWidget {
  const IsotipoAether({super.key, this.tamano = 56});

  final double tamano;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(tamano, tamano * 1.1),
    painter: const _PintorLogo(),
  );
}

class _PintorLogo extends CustomPainter {
  const _PintorLogo();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final oro = Paint()
      ..shader = gradienteOroAether.createShader(Offset.zero & size)
      ..style = PaintingStyle.fill;
    // Trazo vertical.
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(0, h * 0.3, w * 0.3, h * 0.7),
        topLeft: Radius.circular(w * 0.05),
        topRight: Radius.circular(w * 0.05),
        bottomLeft: Radius.circular(w * 0.15),
        bottomRight: Radius.circular(w * 0.08),
      ),
      oro,
    );
    // Flecha hacia la derecha con esquinas redondeadas.
    final r = w * 0.09;
    final flecha = Path()
      ..moveTo(w * 0.1, h * 0.06)
      ..quadraticBezierTo(w * 0.16, -h * 0.01, w * 0.26, h * 0.04)
      ..lineTo(w * 0.94, h * 0.4)
      ..quadraticBezierTo(w + r * 0.2, h * 0.47, w * 0.94, h * 0.54)
      ..lineTo(w * 0.42, h * 0.8)
      ..lineTo(w * 0.42, h * 0.55)
      ..lineTo(w * 0.62, h * 0.46)
      ..lineTo(w * 0.36, h * 0.32)
      ..lineTo(w * 0.1, h * 0.32)
      ..close();
    canvas.drawPath(flecha, oro);
    canvas.drawPath(
      flecha,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.08)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6,
    );
  }

  @override
  bool shouldRepaint(_PintorLogo oldDelegate) => false;
}
