import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colores de la marca. Los de Aether son negro y dorado (diseño del login);
/// cada planeador puede traer los suyos (`tenant_branding`, ver CLAUDE.md
/// sección 10).
class PaletaMarca {
  const PaletaMarca({
    this.primario = const Color(0xFF0E0E0E),
    this.acento = const Color(0xFFC9A13B),
  });

  final Color primario;
  final Color acento;
}

const _oscuro = (
  fondo: Color(0xFF0B0B0B),
  tarjeta: Color(0xFF161616),
  campo: Color(0xFF1E1E1E),
  borde: Color(0xFF2E2E2E),
  texto: Color(0xFFF2F2F2),
  textoSuave: Color(0xFFA3A3A3),
);

const _claro = (
  fondo: Color(0xFFF3F3F3),
  tarjeta: Color(0xFFFDFDFD),
  campo: Color(0xFFFFFFFF),
  borde: Color(0xFFD5D5D5),
  texto: Color(0xFF111111),
  textoSuave: Color(0xFF6B6B6B),
);

/// Menú lateral y barra inferior: negros en ambos temas, con el acento en lo
/// seleccionado.
const _nav = (fondo: Color(0xFF0E0E0E), texto: Color(0xFFB5B5B5));

const _radioTarjeta = 24.0;
const _radioCampo = 22.0;

/// ¿El color es tan oscuro que no se leería sobre el fondo oscuro?
bool _muyOscuro(Color c) => c.computeLuminance() < 0.05;

/// Texto legible sobre [c].
Color _sobre(Color c) =>
    c.computeLuminance() > 0.3 ? const Color(0xFF111111) : Colors.white;

/// Tema de la app con la paleta de la marca. [familiaFuente] es una fuente
/// de Google Fonts (p. ej. "Plus Jakarta Sans"); nulo usa la del sistema.
ThemeData temaAether({
  required Brightness brillo,
  PaletaMarca paleta = const PaletaMarca(),
  String? familiaFuente = 'Plus Jakarta Sans',
}) {
  final oscuro = brillo == Brightness.dark;
  final c = oscuro ? _oscuro : _claro;
  // En oscuro, un primario negro desaparece: se usa el acento.
  final primario = oscuro && _muyOscuro(paleta.primario)
      ? paleta.acento
      : paleta.primario;
  final acento = paleta.acento;
  final bordeAcento = acento.withValues(alpha: oscuro ? 0.5 : 0.7);

  final esquema = ColorScheme(
    brightness: brillo,
    primary: primario,
    onPrimary: _sobre(primario),
    primaryContainer: acento.withValues(alpha: 0.18),
    onPrimaryContainer: c.texto,
    secondary: acento,
    onSecondary: _sobre(acento),
    secondaryContainer: acento.withValues(alpha: 0.22),
    onSecondaryContainer: c.texto,
    tertiary: acento,
    onTertiary: _sobre(acento),
    error: const Color(0xFFD93F3F),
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
  const pildora = StadiumBorder();
  const alturaBoton = Size(64, 48);
  final botonPrincipal = ButtonStyle(
    backgroundColor: WidgetStateProperty.resolveWith(
      (e) => e.contains(WidgetState.disabled) ? c.borde : primario,
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (e) => e.contains(WidgetState.disabled) ? c.textoSuave : _sobre(primario),
    ),
    side: WidgetStateProperty.resolveWith(
      (e) => e.contains(WidgetState.disabled)
          ? BorderSide.none
          : BorderSide(color: acento, width: 1.3),
    ),
    elevation: const WidgetStatePropertyAll(0),
    minimumSize: const WidgetStatePropertyAll(alturaBoton),
    padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 22)),
    shape: const WidgetStatePropertyAll(pildora),
    textStyle: WidgetStatePropertyAll(
      textos.labelLarge?.copyWith(fontWeight: FontWeight.w700),
    ),
  );
  OutlineInputBorder bordeCampo(Color color, [double ancho = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radioCampo),
        borderSide: BorderSide(color: color, width: ancho),
      );

  return base.copyWith(
    scaffoldBackgroundColor: c.fondo,
    textTheme: textos.copyWith(
      headlineLarge: textos.headlineLarge?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
      ),
      headlineMedium: textos.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      headlineSmall: textos.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
      titleLarge: textos.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: textos.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: c.fondo,
      foregroundColor: c.texto,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: textos.titleLarge?.copyWith(
        color: c.texto,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
    ),
    cardTheme: CardThemeData(
      color: c.tarjeta,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radioTarjeta),
        side: BorderSide(color: bordeAcento),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.tarjeta,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radioTarjeta),
        side: BorderSide(color: bordeAcento),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.tarjeta,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(_radioTarjeta),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.campo,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: TextStyle(color: c.textoSuave),
      labelStyle: TextStyle(color: c.textoSuave),
      floatingLabelStyle: TextStyle(color: oscuro ? acento : c.texto),
      prefixIconColor: c.textoSuave,
      border: bordeCampo(c.borde),
      enabledBorder: bordeCampo(c.borde),
      focusedBorder: bordeCampo(acento, 1.5),
      errorBorder: bordeCampo(esquema.error),
      focusedErrorBorder: bordeCampo(esquema.error, 1.5),
    ),
    filledButtonTheme: FilledButtonThemeData(style: botonPrincipal),
    elevatedButtonTheme: ElevatedButtonThemeData(style: botonPrincipal),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.texto,
        backgroundColor: c.tarjeta,
        side: BorderSide(color: oscuro ? c.borde : const Color(0xFFB9B9B9)),
        minimumSize: alturaBoton,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: pildora,
        textStyle: textos.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: oscuro ? acento : primario,
        shape: pildora,
        textStyle: textos.labelLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primario,
      foregroundColor: _sobre(primario),
      elevation: 2,
      shape: StadiumBorder(side: BorderSide(color: acento, width: 1.3)),
    ),
    chipTheme: ChipThemeData(
      shape: StadiumBorder(side: BorderSide(color: c.borde)),
      backgroundColor: c.tarjeta,
      selectedColor: acento.withValues(alpha: 0.22),
      checkmarkColor: c.texto,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        shape: const WidgetStatePropertyAll(pildora),
        backgroundColor: WidgetStateProperty.resolveWith(
          (e) => e.contains(WidgetState.selected)
              ? acento.withValues(alpha: 0.22)
              : c.tarjeta,
        ),
        side: WidgetStatePropertyAll(BorderSide(color: c.borde)),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: acento),
    tabBarTheme: TabBarThemeData(
      indicatorColor: acento,
      labelColor: c.texto,
      unselectedLabelColor: c.textoSuave,
      dividerColor: c.borde,
    ),
    dividerTheme: DividerThemeData(color: c.borde, space: 1),
    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: _nav.fondo,
      indicatorColor: acento.withValues(alpha: 0.18),
      selectedIconTheme: IconThemeData(color: acento),
      unselectedIconTheme: const IconThemeData(color: Color(0xFFB5B5B5)),
      selectedLabelTextStyle: textos.labelLarge?.copyWith(
        color: acento,
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelTextStyle: textos.labelLarge?.copyWith(color: _nav.texto),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _nav.fondo,
      indicatorColor: acento.withValues(alpha: 0.18),
      elevation: 0,
      iconTheme: WidgetStateProperty.resolveWith(
        (estados) => IconThemeData(
          color: estados.contains(WidgetState.selected) ? acento : _nav.texto,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (estados) => textos.labelMedium?.copyWith(
          color: estados.contains(WidgetState.selected) ? acento : _nav.texto,
          fontWeight: estados.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
    ),
  );
}
