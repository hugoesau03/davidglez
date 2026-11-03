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

/// Contraste WCAG entre dos colores (1 a 21).
double contraste(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (claro, oscuro) = la > lb ? (la, lb) : (lb, la);
  return (claro + 0.05) / (oscuro + 0.05);
}

/// [c] oscurecido o aclarado lo mínimo para tener [minimo] de contraste
/// sobre [fondo] (WCAG AA: 4.5 para texto, 3 para íconos y bordes).
Color legibleSobre(Color c, Color fondo, {double minimo = 4.5}) {
  if (contraste(c, fondo) >= minimo) return c;
  final hsl = HSLColor.fromColor(c);
  final oscurecer = fondo.computeLuminance() > 0.5;
  for (var l = hsl.lightness; l >= 0 && l <= 1; l += oscurecer ? -0.02 : 0.02) {
    final candidato = hsl.withLightness(l.clamp(0, 1)).toColor();
    if (contraste(candidato, fondo) >= minimo) return candidato;
  }
  return oscurecer ? Colors.black : Colors.white;
}

/// Texto legible sobre [c].
Color _sobre(Color c) =>
    c.computeLuminance() > 0.3 ? const Color(0xFF111111) : Colors.white;

/// Fuente de Google Fonts del tema, para que las pantallas con la marca del
/// planeador y los estilos sueltos usen la misma.
class FuenteMarca extends ThemeExtension<FuenteMarca> {
  const FuenteMarca(this.familia);

  final String? familia;

  @override
  FuenteMarca copyWith({String? familia}) =>
      FuenteMarca(familia ?? this.familia);

  @override
  FuenteMarca lerp(FuenteMarca? other, double t) =>
      t < 0.5 ? this : (other ?? this);
}

/// Fuente del tema actual; nula sin Google Fonts (pruebas sin red).
String? fuenteDelTema(BuildContext context) =>
    Theme.of(context).extension<FuenteMarca>()?.familia;

/// [estilo] con [peso]. Google Fonts descarga un archivo por grosor: un
/// `copyWith(fontWeight:)` suelto no lo pide y el texto no sale en negrita.
TextStyle _conPeso(String? familia, TextStyle? estilo, FontWeight peso) {
  final base = estilo ?? const TextStyle();
  return familia == null
      ? base.copyWith(fontWeight: peso)
      : GoogleFonts.getFont(familia, textStyle: base, fontWeight: peso);
}

/// [estilo] con [peso] en la fuente del tema.
TextStyle conPeso(BuildContext context, TextStyle? estilo, FontWeight peso) =>
    _conPeso(fuenteDelTema(context), estilo, peso);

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
  // El acento como texto o ícono sobre las tarjetas debe pasar WCAG AA; los
  // bordes y el menú negro usan el acento tal cual.
  final acentoTexto = legibleSobre(acento, c.tarjeta);

  final esquema = ColorScheme(
    brightness: brillo,
    primary: primario,
    onPrimary: _sobre(primario),
    primaryContainer: acento.withValues(alpha: 0.18),
    onPrimaryContainer: c.texto,
    secondary: acentoTexto,
    onSecondary: _sobre(acentoTexto),
    secondaryContainer: acento.withValues(alpha: 0.22),
    onSecondaryContainer: c.texto,
    tertiary: acentoTexto,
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
  // Con tamaños: los estilos derivados aquí (barra superior, botones) no
  // pasan por la localización del tema y sin esto quedan en 14 px.
  final conTamanos = Typography.englishLike2021.merge(base.textTheme);
  final textos = familiaFuente == null
      ? conTamanos
      : GoogleFonts.getTextTheme(familiaFuente, conTamanos);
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
      _conPeso(familiaFuente, textos.labelLarge, FontWeight.w700),
    ),
  );
  OutlineInputBorder bordeCampo(Color color, [double ancho = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(_radioCampo),
        borderSide: BorderSide(color: color, width: ancho),
      );

  return base.copyWith(
    extensions: [FuenteMarca(familiaFuente)],
    scaffoldBackgroundColor: c.fondo,
    // Áreas táctiles de al menos 48 px también en web y escritorio.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
    textTheme: textos.copyWith(
      headlineLarge: _conPeso(
        familiaFuente,
        textos.headlineLarge,
        FontWeight.w800,
      ).copyWith(letterSpacing: -0.6),
      headlineMedium: _conPeso(
        familiaFuente,
        textos.headlineMedium,
        FontWeight.w800,
      ).copyWith(letterSpacing: -0.5),
      headlineSmall: _conPeso(
        familiaFuente,
        textos.headlineSmall,
        FontWeight.w800,
      ).copyWith(letterSpacing: -0.3),
      titleLarge: _conPeso(familiaFuente, textos.titleLarge, FontWeight.w700),
      titleMedium: _conPeso(familiaFuente, textos.titleMedium, FontWeight.w600),
      titleSmall: _conPeso(familiaFuente, textos.titleSmall, FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: c.fondo,
      foregroundColor: c.texto,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: _conPeso(
        familiaFuente,
        textos.titleLarge,
        FontWeight.w800,
      ).copyWith(color: c.texto, letterSpacing: -0.3),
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
      // En celular, 16 px a los lados (como el resto de las pantallas) para
      // que los campos no se corten; el título cabe en una o dos líneas.
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      titleTextStyle: _conPeso(
        familiaFuente,
        textos.titleLarge,
        FontWeight.w800,
      ).copyWith(color: c.texto, letterSpacing: -0.3),
      contentTextStyle: textos.bodyMedium?.copyWith(color: c.texto),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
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
      floatingLabelStyle: TextStyle(color: oscuro ? acentoTexto : c.texto),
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
        textStyle: _conPeso(familiaFuente, textos.labelLarge, FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: oscuro ? acentoTexto : primario,
        shape: pildora,
        textStyle: _conPeso(familiaFuente, textos.labelLarge, FontWeight.w700),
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
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 8),
        ),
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
      indicatorColor: acentoTexto,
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
      selectedLabelTextStyle: _conPeso(
        familiaFuente,
        textos.labelLarge,
        FontWeight.w700,
      ).copyWith(color: acento),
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
        (estados) =>
            _conPeso(
              familiaFuente,
              textos.labelMedium,
              estados.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
            ).copyWith(
              color: estados.contains(WidgetState.selected)
                  ? acento
                  : _nav.texto,
            ),
      ),
    ),
  );
}
