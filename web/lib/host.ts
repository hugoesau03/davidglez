// Sin dependencias: lo usan las páginas y proxy.ts.

export const DOMINIO_BASE = process.env.BASE_DOMAIN ?? "aethereventos.mx";

/**
 * Instalación de un solo planeador (p. ej. `davidgonzalez` en eventosdg.com):
 * con `SITE_TENANT`, cualquier dominio abre su sitio y su app.
 */
const PLANEADOR_FIJO = process.env.SITE_TENANT?.trim() || null;

/** Subdominios que no son de un planeador. */
const RESERVADOS = new Set(["www", "app", "api"]);

/**
 * Planeador del host, o nulo si es el sitio de Aether:
 * - `suempresa.aethereventos.mx` → `suempresa`.
 * - Con `SITE_TENANT` (un solo planeador) → ese planeador, en cualquier host.
 * - El dominio base, `www` y los demás hosts → nulo (página de Aether). Los
 *   dominios propios se resolverán con una tabla de dominios cuando el
 *   servidor la exponga.
 * - `localhost` en desarrollo → DEFAULT_TENANT ("demo"), para trabajar.
 */
export function planeadorDelHost(hostConPuerto: string): string | null {
  if (PLANEADOR_FIJO) return PLANEADOR_FIJO;
  const host = hostConPuerto.split(":")[0].toLowerCase();
  if (host.endsWith(`.${DOMINIO_BASE}`)) {
    const sub = host.slice(0, -(DOMINIO_BASE.length + 1));
    return sub.includes(".") || RESERVADOS.has(sub) ? null : sub;
  }
  if (host === DOMINIO_BASE) return null;
  if (host === "localhost" || host === "127.0.0.1") {
    return process.env.DEFAULT_TENANT ?? "demo";
  }
  return null;
}
