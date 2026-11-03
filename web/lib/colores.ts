// Colores de la marca del planeador como variables CSS. Cualquier color debe
// leerse (WCAG AA), así que el texto y los acentos se ajustan según su fondo.

type Rgb = [number, number, number];

const NEGRO = "#0e0e0e";
const DORADO = "#c9a13b";
const BLANCO = "#fdfdfd";

function aRgb(hex: string): Rgb {
  const n = parseInt(hex.slice(1), 16);
  return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
}

function aHex([r, g, b]: Rgb) {
  const v = (x: number) =>
    Math.round(Math.min(255, Math.max(0, x)))
      .toString(16)
      .padStart(2, "0");
  return `#${v(r)}${v(g)}${v(b)}`;
}

function luminancia(hex: string) {
  const [r, g, b] = aRgb(hex).map((c) => {
    const s = c / 255;
    return s <= 0.03928 ? s / 12.92 : ((s + 0.055) / 1.055) ** 2.4;
  });
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

export function contraste(a: string, b: string) {
  const [claro, oscuro] = [luminancia(a), luminancia(b)].sort((x, y) => y - x);
  return (claro + 0.05) / (oscuro + 0.05);
}

/** [color] mezclado lo mínimo hacia negro o blanco para leerse sobre [fondo]. */
export function legibleSobre(color: string, fondo: string, minimo = 4.5) {
  const destino: Rgb = luminancia(fondo) > 0.5 ? [0, 0, 0] : [255, 255, 255];
  const base = aRgb(color);
  for (let t = 0; t <= 1; t += 0.02) {
    const candidato = aHex(base.map((c, i) => c + (destino[i] - c) * t) as Rgb);
    if (contraste(candidato, fondo) >= minimo) return candidato;
  }
  return aHex(destino);
}

/** Texto legible sobre un botón de color [fondo]. */
function textoSobre(fondo: string) {
  return contraste("#ffffff", fondo) >= contraste("#111111", fondo)
    ? "#ffffff"
    : "#111111";
}

/** Solo acepta #RRGGBB; cualquier otra cosa no llega a un estilo. */
function colorValido(color: string | undefined) {
  return color && /^#[0-9a-fA-F]{6}$/.test(color) ? color : undefined;
}

/** Variables CSS de la página: negro y dorado salvo que el planeador elija. */
export function variablesDeMarca(primario?: string, secundario?: string) {
  const marca = colorValido(primario) ?? NEGRO;
  // El acento va sobre la portada negra: se usa el primer color del planeador
  // que se distinga ahí, para que su marca se vea. Si ninguno, el dorado.
  const acento =
    [colorValido(secundario), colorValido(primario)].find(
      (c): c is string => c !== undefined && contraste(c, NEGRO) >= 3,
    ) ?? DORADO;
  const acentoEnOscuro = legibleSobre(acento, NEGRO);
  return {
    "--marca": marca,
    "--sobre-marca": textoSobre(marca),
    "--acento": acento,
    "--acento-texto": legibleSobre(acento, BLANCO),
    "--acento-oscuro": acentoEnOscuro,
    "--sobre-acento": textoSobre(acentoEnOscuro),
  } as React.CSSProperties;
}
