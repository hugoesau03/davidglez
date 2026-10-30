import 'package:flutter/material.dart';

/// Colores fijos del inicio de sesión del equipo. Es la entrada a la
/// plataforma (todavía no se sabe qué planeador es), así que usa la marca de
/// Aether y no la del planeador.
abstract final class ColoresLogin {
  static const fondo = Color(0xFFF1F1F1);
  static const tarjeta = Color(0xFFFDFDFD);
  static const negro = Color(0xFF0E0E0E);
  static const oroClaro = Color(0xFFEBCB7A);
  static const oro = Color(0xFFC9A13B);
  static const oroOscuro = Color(0xFFA9781F);
  static const texto = Color(0xFF111111);
  static const textoSuave = Color(0xFF6B6B6B);
  static const borde = Color(0xFFD5D5D5);
  static const bordeBoton = Color(0xFFB9B9B9);
  static const error = Color(0xFFB3261E);
}

const _gradienteOro = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [ColoresLogin.oroClaro, ColoresLogin.oro, ColoresLogin.oroOscuro],
);

/// Mensaje en español para un error del inicio de sesión. Los errores del
/// paquete de autenticación llegan en inglés; aquí se traducen por su texto.
String mensajeDeErrorLogin(Object error) {
  final t = error.toString().toLowerCase();
  if (t.contains('alias')) return 'No se permiten correos con "+".';
  if (t.contains('invalid email address')) return 'Escribe un correo válido.';
  if (t.contains('invalid email or password')) {
    return 'Correo o contraseña incorrectos.';
  }
  if (t.contains('too many')) {
    return 'Demasiados intentos. Espera un momento e intenta de nuevo.';
  }
  if (t.contains('expired')) return 'El código venció. Pide uno nuevo.';
  if (t.contains('invalid verification code')) {
    return 'El código no es correcto. Revísalo e intenta de nuevo.';
  }
  if (t.contains('password does not meet')) {
    return 'La contraseña no cumple los requisitos. Prueba con otra.';
  }
  return 'No pudimos continuar. Intenta de nuevo.';
}

/// Fondo gris claro con las esquinas negras y la cinta dorada.
class FondoLogin extends StatelessWidget {
  const FondoLogin({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _PintorFondo(),
    child: SizedBox.expand(child: child),
  );
}

class _PintorFondo extends CustomPainter {
  const _PintorFondo();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final d = size.shortestSide;
    canvas.drawRect(Offset.zero & size, Paint()..color = ColoresLogin.fondo);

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
        colors: [Color(0xFF2A2A2A), ColoresLogin.negro],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: d * 0.45));
    final orilla = Paint()
      ..shader = _gradienteOro.createShader(Offset.zero & size);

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
        colors: [Color(0xFF2A2A2A), ColoresLogin.negro],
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
class LogoAether extends StatelessWidget {
  const LogoAether({super.key, this.tamano = 56});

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
      ..shader = _gradienteOro.createShader(Offset.zero & size)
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

/// La "G" de colores de Google.
class LogoGoogle extends StatelessWidget {
  const LogoGoogle({super.key, this.tamano = 22});

  final double tamano;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(tamano), painter: const _PintorGoogle());
}

class _PintorGoogle extends CustomPainter {
  const _PintorGoogle();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final grosor = s * 0.2;
    final centro = Offset(s / 2, s / 2);
    final rect = Rect.fromCircle(center: centro, radius: s / 2 - grosor / 2);
    Paint trazo(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor;
    const grado = 3.141592653589793 / 180;
    canvas
      ..drawArc(
        rect,
        -40 * grado,
        -100 * grado,
        false,
        trazo(const Color(0xFFEA4335)),
      )
      ..drawArc(
        rect,
        -140 * grado,
        -80 * grado,
        false,
        trazo(const Color(0xFFFBBC05)),
      )
      ..drawArc(
        rect,
        140 * grado,
        -95 * grado,
        false,
        trazo(const Color(0xFF34A853)),
      )
      ..drawArc(
        rect,
        45 * grado,
        -45 * grado,
        false,
        trazo(const Color(0xFF4285F4)),
      )
      ..drawRect(
        Rect.fromLTWH(s / 2, s / 2 - grosor / 2, s / 2 - grosor * 0.05, grosor),
        Paint()..color = const Color(0xFF4285F4),
      );
  }

  @override
  bool shouldRepaint(_PintorGoogle oldDelegate) => false;
}

/// Tarjeta blanca con borde dorado.
class TarjetaLogin extends StatelessWidget {
  const TarjetaLogin({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(maxWidth: 440),
    padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
    decoration: BoxDecoration(
      color: ColoresLogin.tarjeta,
      borderRadius: BorderRadius.circular(28),
      border: Border.all(color: ColoresLogin.oro, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.12),
          blurRadius: 40,
          offset: const Offset(0, 16),
        ),
      ],
    ),
    child: child,
  );
}

/// Campo en forma de píldora con ícono a la izquierda.
class CampoLogin extends StatelessWidget {
  const CampoLogin({
    super.key,
    required this.controller,
    required this.hint,
    required this.icono,
    this.oculto = false,
    this.sufijo,
    this.teclado,
    this.autofill,
    this.alEnviar,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icono;
  final bool oculto;
  final Widget? sufijo;
  final TextInputType? teclado;
  final Iterable<String>? autofill;
  final VoidCallback? alEnviar;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder borde(Color c, [double ancho = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: c, width: ancho),
    );
    return TextField(
      controller: controller,
      obscureText: oculto,
      keyboardType: teclado,
      autofillHints: autofill,
      onSubmitted: alEnviar == null ? null : (_) => alEnviar!(),
      style: const TextStyle(fontSize: 16, color: ColoresLogin.texto),
      cursorColor: ColoresLogin.oro,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9A9A9A), fontSize: 16),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 20, right: 12),
          child: Icon(icono, color: const Color(0xFF3A3A3A), size: 22),
        ),
        suffixIcon: sufijo,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: borde(ColoresLogin.borde),
        enabledBorder: borde(ColoresLogin.borde),
        focusedBorder: borde(ColoresLogin.oro, 1.5),
      ),
    );
  }
}

/// Botón negro principal con borde dorado y flecha.
class BotonPrincipalLogin extends StatelessWidget {
  const BotonPrincipalLogin({
    super.key,
    required this.texto,
    required this.alPresionar,
    this.cargando = false,
  });

  final String texto;
  final VoidCallback? alPresionar;
  final bool cargando;

  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(27),
      boxShadow: [
        BoxShadow(
          color: ColoresLogin.oro.withValues(alpha: 0.25),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Material(
      color: ColoresLogin.negro,
      shape: const StadiumBorder(
        side: BorderSide(color: ColoresLogin.oro, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: cargando ? null : alPresionar,
        child: Center(
          child: cargando
              ? const SizedBox.square(
                  dimension: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: ColoresLogin.oroClaro,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      texto,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.arrow_forward,
                      color: ColoresLogin.oro,
                      size: 22,
                    ),
                  ],
                ),
        ),
      ),
    ),
  );
}

/// Botón blanco con borde gris (Google, Apple, demo).
class BotonSecundarioLogin extends StatelessWidget {
  const BotonSecundarioLogin({
    super.key,
    required this.texto,
    required this.icono,
    required this.alPresionar,
  });

  final String texto;
  final Widget icono;
  final VoidCallback? alPresionar;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 50,
    child: OutlinedButton(
      onPressed: alPresionar,
      style: OutlinedButton.styleFrom(
        foregroundColor: ColoresLogin.texto,
        backgroundColor: Colors.white,
        shape: const StadiumBorder(),
        side: const BorderSide(color: ColoresLogin.bordeBoton),
        padding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(width: 26, child: Center(child: icono)),
          const SizedBox(width: 14),
          Flexible(
            child: Text(
              texto,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Línea con una "o" al centro.
class SeparadorLogin extends StatelessWidget {
  const SeparadorLogin({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 20),
    child: Row(
      children: [
        Expanded(child: Divider(color: ColoresLogin.borde, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'o',
            style: TextStyle(
              color: ColoresLogin.textoSuave,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(child: Divider(color: ColoresLogin.borde, thickness: 1)),
      ],
    ),
  );
}

/// "¿Ya tienes cuenta? Inicia sesión": texto gris y link dorado subrayado.
class PieLogin extends StatelessWidget {
  const PieLogin({
    super.key,
    required this.pregunta,
    required this.accion,
    required this.alPresionar,
  });

  final String pregunta;
  final String accion;
  final VoidCallback alPresionar;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        pregunta,
        style: const TextStyle(color: ColoresLogin.textoSuave, fontSize: 15),
      ),
      InkWell(
        onTap: alPresionar,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            accion,
            style: const TextStyle(
              color: ColoresLogin.oro,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: ColoresLogin.oro,
            ),
          ),
        ),
      ),
    ],
  );
}
