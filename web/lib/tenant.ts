import { cache } from "react";
import { headers } from "next/headers";
import { notFound } from "next/navigation";
import { categorias, ErrorApi, marca, sitio } from "./api";
import { planeadorDelHost } from "./host";

export { DOMINIO_BASE, planeadorDelHost } from "./host";

/** Planeador de la petición actual, o nulo en el sitio de Aether. */
export async function tenantDelHost(): Promise<string | null> {
  return planeadorDelHost((await headers()).get("host") ?? "");
}

/** Planeador de la petición; en el sitio de Aether no hay: página 404. */
export async function resolverTenant(): Promise<string> {
  const tenant = await tenantDelHost();
  if (!tenant) notFound();
  return tenant;
}

// Pin exacto del mapa de contacto (aún no se captura en el panel).
const PINES: Record<string, string> = {
  davidgonzalez: "21.2495719,-102.3359057",
  demo: "21.2495719,-102.3359057",
};
const conPin = <T extends object>(tenant: string, contenido: T) =>
  PINES[tenant] ? { ...contenido, mapCoords: PINES[tenant] } : contenido;

/** Marca, contenido y categorías del planeador, una sola vez por petición. */
export const cargarPlaneador = cache(async () => {
  const tenant = await resolverTenant();
  try {
    const [datos, contenido, lista] = await Promise.all([
      marca(tenant),
      sitio(tenant),
      categorias(tenant).catch(() => []),
    ]);
    return {
      tenant,
      datos,
      contenido: conPin(
        tenant,
        tenant === "davidgonzalez"
          ? {
              ...contenido,
              instagram: "@eventos_davidglez",
              whatsapp: "+52 395 117 6844",
              phone: "+52 395 117 6844",
              address:
                "Calle Ignacio Zaragoza 99, C.P. 47000, San Juan de los Lagos, Jalisco",
            }
          : contenido,
      ),
      lista,
    };
  } catch (e) {
    // Un subdominio que no es de ningún planeador: "esta página no existe".
    if (e instanceof ErrorApi && e.code === "not_found") notFound();
    throw e;
  }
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

/** Cómo se anuncian en la página los tipos base (en plural). */
const TIPOS_EVENTO: Record<string, string> = {
  boda: "Bodas",
  xv_anos: "XV años",
  bautizo: "Bautizos",
  primera_comunion: "Primeras comuniones",
  empresarial: "Eventos empresariales",
  renta: "Renta de mobiliario",
};

/** Nombre con el que se crean los tipos base en el panel. */
const NOMBRE_BASE: Record<string, string> = {
  boda: "Boda",
  xv_anos: "XV años",
  bautizo: "Bautizo",
  primera_comunion: "Primera comunión",
  empresarial: "Empresarial",
  renta: "Renta de mobiliario",
};

/**
 * Nombre de un tipo para la página: si el planeador lo renombró o lo agregó
 * en su panel, el suyo; si no, el nombre base en plural ("Bodas").
 */
export function nombreTipoEvento(
  tipo: string,
  nombres?: Record<string, string>,
) {
  const propio = nombres?.[tipo];
  if (propio && propio !== NOMBRE_BASE[tipo]) return propio;
  return TIPOS_EVENTO[tipo] ?? propio ?? tipo;
}

/** Red social como link: acepta un link completo o `@usuario`. */
export function linkDeRed(red: "instagram" | "facebook", valor: string) {
  const directo = urlSegura(valor);
  if (directo) return directo;
  return `https://www.${red}.com/${encodeURIComponent(valor.replace(/^@/, "").trim())}`;
}
