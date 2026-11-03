import { cache } from "react";
import { headers } from "next/headers";
import { categorias, marca, sitio } from "./api";

const DOMINIO_BASE = process.env.BASE_DOMAIN ?? "aethereventos.mx";

/**
 * El planeador sale del host: `suempresa.aethereventos.mx` → `suempresa`.
 * En desarrollo (localhost) usa DEFAULT_TENANT. Los dominios propios se
 * resolverán con una tabla de dominios cuando el servidor la exponga.
 */
export async function resolverTenant(): Promise<string> {
  const host = ((await headers()).get("host") ?? "")
    .split(":")[0]
    .toLowerCase();
  if (host.endsWith(`.${DOMINIO_BASE}`)) {
    return host.slice(0, -(DOMINIO_BASE.length + 1));
  }
  return process.env.DEFAULT_TENANT ?? "demo";
}

/** Centavos como pesos mexicanos: 35000 → "$350". */
export function pesos(centavos: number) {
  return new Intl.NumberFormat("es-MX", {
    style: "currency",
    currency: "MXN",
    maximumFractionDigits: 0,
  }).format(centavos / 100);
}

/** Marca, contenido y categorías del planeador, una sola vez por petición. */
export const cargarPlaneador = cache(async () => {
  const tenant = await resolverTenant();
  const [datos, contenido, lista] = await Promise.all([
    marca(tenant),
    sitio(tenant),
    categorias(tenant).catch(() => []),
  ]);
  return { tenant, datos, contenido, lista };
});

/** Origen del sitio actual (para links absolutos, SEO y Open Graph). */
export async function origenDelSitio() {
  const host = (await headers()).get("host") ?? "localhost:3000";
  const protocolo = /^(localhost|127\.)/.test(host) ? "http" : "https";
  return `${protocolo}://${host}`;
}

/** Solo http o https: lo demás no llega a un `src` ni a un `href`. */
export function urlSegura(url: string | undefined) {
  if (!url) return undefined;
  try {
    const { protocol } = new URL(url);
    return protocol === "https:" || protocol === "http:" ? url : undefined;
  } catch {
    return undefined;
  }
}

/** "Música y foto" → "musica-y-foto". */
export function slug(texto: string) {
  return texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

/** Hoy en México como AAAA-MM-DD (la fecha del servidor puede ser otra). */
export function hoyEnMexico() {
  return new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Mexico_City",
  }).format(new Date());
}

const TIPOS_EVENTO: Record<string, string> = {
  boda: "Bodas",
  xv_anos: "XV años",
  bautizo: "Bautizos",
  primera_comunion: "Primeras comuniones",
  empresarial: "Eventos empresariales",
  renta: "Renta de mobiliario",
};

export const nombreTipoEvento = (tipo: string) => TIPOS_EVENTO[tipo] ?? tipo;

const UNIDADES: Record<string, string> = {
  invitado: "por invitado",
  mesa: "por mesa",
  pieza: "por pieza",
  hora: "por hora",
};

export const textoUnidad = (unidad: string) => UNIDADES[unidad] ?? "";

/** Red social como link: acepta un link completo o `@usuario`. */
export function linkDeRed(red: "instagram" | "facebook", valor: string) {
  const directo = urlSegura(valor);
  if (directo) return directo;
  return `https://www.${red}.com/${encodeURIComponent(valor.replace(/^@/, "").trim())}`;
}
