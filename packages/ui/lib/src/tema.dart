import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colores de la marca. Los de Aether son los de la especificación UX/UI;
/// cada planeador puede traer los suyos (`tenant_branding`, ver CLAUDE.md
/// sección 10).
class PaletaMarca {
  const PaletaMarca({
    this.primario = const Color(0xFF5F4EF4),
    this.acento = const Color(0xFF7EC5D8),
  });

  final Color primario;
  final Color acento;
}

const _oscuro = (
  fondo: Color(0xFF08121E),
  tarjeta: Color(0xFF101B2B),
  campo: Color(0xFF172336),
  borde: Color(0xFF223047),
  texto: Color(0xFFECEFF2),
  textoSuave: Color(0xFF8E98AB),
);

const _claro = (
  fondo: Color(0xFFF9FAFC),
  tarjeta: Color(0xFFFFFFFF),
  campo: Color(0xFFEEF1F6),
  borde: Color(0xFFDDE2EA),
  texto: Color(0xFF0D1827),
  textoSuave: Color(0xFF5D6878),
);

const _radio = 12.0;

/// Tema de la app con la paleta de la marca. [familiaFuente] es una fuente
/// de Google Fonts (p. ej. "Inter"); nulo usa la fuente del sistema.
ThemeData temaAether({
  required Brightness brillo,
  PaletaMarca paleta = const PaletaMarca(),
  String? familiaFuente = 'Inter',
}) {
  final c = brillo == Brightness.dark ? _oscuro : _claro;
  final esquema = ColorScheme(
    brightness: brillo,
    primary: paleta.primario,
    onPrimary: Colors.white,
    secondary: paleta.acento,
    onSecondary: _oscuro.fondo,
    tertiary: paleta.acento,
    onTertiary: _oscuro.fondo,
    error: const Color(0xFFE5484D),
    onError: Colors.white,
    surface: c.fondo,
    onSurface: c.texto,
    onSurfaceVariant: c.textoSuave,
    surfaceContainerLowest: c.fondo,
    surfaceContainerLow: c.tarjeta,
    surfaceContainer: c.tarjeta,
    surfaceContainerHigh: c.campo,
    surfaceContainerHighest: c.campo,
    outline: c.borde,
    outlineVariant: c.borde,
  );

  final base = ThemeData(colorScheme: esquema, useMaterial3: true);
  final textos = familiaFuente == null
      ? base.textTheme
      : GoogleFonts.getTextTheme(familiaFuente, base.textTheme);
  final redondeado = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(_radio),
  );
  const alturaBoton = Size.fromHeight(48);

  return base.copyWith(
    scaffoldBackgroundColor: c.fondo,
    textTheme: textos.copyWith(
      headlineMedium: textos.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: textos.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleLarge: textos.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: c.fondo,
      foregroundColor: c.texto,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textos.titleLarge?.copyWith(
        color: c.texto,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      color: c.tarjeta,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.borde),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.campo,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: TextStyle(color: c.textoSuave),
      labelStyle: TextStyle(color: c.textoSuave),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radio),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radio),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radio),
        borderSide: BorderSide(color: paleta.primario, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: alturaBoton,
        shape: redondeado,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: paleta.primario,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: alturaBoton,
        shape: redondeado,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.texto,
        side: BorderSide(color: c.borde),
        minimumSize: alturaBoton,
        shape: redondeado,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: paleta.primario),
    ),
    dividerTheme: DividerThemeData(color: c.borde, space: 1),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: _nav.fondo,
      indicatorColor: paleta.primario.withValues(alpha: 0.12),
      selectedIconTheme: IconThemeData(color: paleta.primario),
      unselectedIconTheme: IconThemeData(color: _nav.texto),
      selectedLabelTextStyle: textos.labelLarge?.copyWith(
        color: paleta.primario,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelTextStyle: textos.labelLarge?.copyWith(color: _nav.texto),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _nav.fondo,
      indicatorColor: paleta.primario.withValues(alpha: 0.12),
      elevation: 0,
      iconTheme: WidgetStateProperty.resolveWith(
        (estados) => IconThemeData(
          color: estados.contains(WidgetState.selected)
              ? paleta.primario
              : _nav.texto,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (estados) => textos.labelMedium?.copyWith(
          color: estados.contains(WidgetState.selected)
              ? paleta.primario
              : _nav.texto,
          fontWeight: estados.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w500,
        ),
      ),
    ),
  );
}

/// La navegación (barra inferior y menú lateral) es blanca en ambos temas,
/// como en la especificación del dashboard.
const _nav = (fondo: Color(0xFFFFFFFF), texto: Color(0xFF5D6878));
