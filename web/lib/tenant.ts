import { headers } from "next/headers";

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
