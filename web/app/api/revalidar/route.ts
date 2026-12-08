import { timingSafeEqual } from "node:crypto";
import { revalidateTag } from "next/cache";

/** Etiqueta de caché de los datos de un planeador (ver `lib/api.ts`). */
const etiquetaPlaneador = (tenant: string) => `planeador:${tenant}`;

function autorizado(cabecera: string | null) {
  const secreto = process.env.REVALIDATE_SECRET;
  if (!secreto || !cabecera) return false;
  const esperado = Buffer.from(`Bearer ${secreto}`);
  const recibido = Buffer.from(cabecera);
  return (
    esperado.length === recibido.length && timingSafeEqual(esperado, recibido)
  );
}

/**
 * El servidor avisa aquí cuando el planeador guarda en su panel algo que se
 * ve en su página (tipos de evento, marca, ajustes): su caché se renueva y
 * la siguiente visita ya lo muestra.
 */
export async function POST(peticion: Request) {
  if (!autorizado(peticion.headers.get("authorization"))) {
    return new Response(null, { status: 401 });
  }
  const cuerpo = (await peticion.json().catch(() => null)) as {
    tenant?: unknown;
  } | null;
  const tenant = cuerpo?.tenant;
  if (typeof tenant !== "string" || !/^[a-z0-9-]{1,63}$/.test(tenant)) {
    return new Response(null, { status: 400 });
  }
  revalidateTag(etiquetaPlaneador(tenant), { expire: 0 });
  return Response.json({ ok: true });
}
