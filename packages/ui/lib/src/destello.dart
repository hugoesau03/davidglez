import 'package:flutter/material.dart';

/// Destello de cuatro puntas del logo de la especificación UX/UI. Toma el
/// color de acento del tema si no se indica otro.
class Destello extends StatelessWidget {
  const Destello({super.key, this.tamano = 28, this.color});

  final double tamano;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(tamano),
      painter: _PintorDestello(
        color ?? Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}

class _PintorDestello extends CustomPainter {
  _PintorDestello(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final c = Offset(w / 2, h / 2);
    // Cada lado se curva hacia el centro: puntas finas y cintura estrecha.
    const cintura = 0.12;
    final camino = Path()
      ..moveTo(c.dx, 0)
      ..quadraticBezierTo(c.dx + w * cintura, c.dy - h * cintura, w, c.dy)
      ..quadraticBezierTo(c.dx + w * cintura, c.dy + h * cintura, c.dx, h)
      ..quadraticBezierTo(c.dx - w * cintura, c.dy + h * cintura, 0, c.dy)
      ..quadraticBezierTo(c.dx - w * cintura, c.dy - h * cintura, c.dx, 0)
      ..close();
    canvas.drawPath(camino, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PintorDestello anterior) => anterior.color != color;
}
