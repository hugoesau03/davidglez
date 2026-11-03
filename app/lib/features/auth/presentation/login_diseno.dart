import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

/// Colores fijos del inicio de sesión del equipo. Es la entrada a la
/// plataforma (todavía no se sabe qué planeador es), así que usa la marca de
/// Aether y no la del planeador.
abstract final class ColoresLogin {
  static const fondo = ColoresAether.fondo;
  static const tarjeta = Color(0xFFFDFDFD);
  static const negro = ColoresAether.negro;
  static const oroClaro = ColoresAether.oroClaro;
  static const oro = ColoresAether.oro;
  static const oroOscuro = ColoresAether.oroOscuro;
  static const texto = Color(0xFF111111);
  static const textoSuave = Color(0xFF6B6B6B);
  static const borde = Color(0xFFD5D5D5);
  static const bordeBoton = Color(0xFFB9B9B9);
  static const error = Color(0xFFB3261E);
}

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
        hintStyle: const TextStyle(
          color: ColoresLogin.textoSuave,
          fontSize: 16,
        ),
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
                      style: conPeso(
                        context,
                        const TextStyle(color: Colors.white, fontSize: 17),
                        FontWeight.w700,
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
          // Se reduce antes que cortarse a 390 px.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                texto,
                style: conPeso(
                  context,
                  const TextStyle(fontSize: 16),
                  FontWeight.w500,
                ),
              ),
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
            style: conPeso(
              context,
              TextStyle(
                // El dorado de la marca no pasa AA como texto sobre blanco.
                color: legibleSobre(ColoresLogin.oro, ColoresLogin.tarjeta),
                fontSize: 15,
                decoration: TextDecoration.underline,
                decorationColor: legibleSobre(
                  ColoresLogin.oro,
                  ColoresLogin.tarjeta,
                ),
              ),
              FontWeight.w700,
            ),
          ),
        ),
      ),
    ],
  );
}
