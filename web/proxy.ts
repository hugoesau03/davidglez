import { NextResponse, type NextRequest } from "next/server";
import { planeadorDelHost } from "@/lib/host";

/**
 * Cada pieza vive solo en su dominio:
 * - La app de los planeadores (`/app/...`) solo en su subdominio. En el
 *   dominio principal sus páginas responden 404, pero se dejan pasar sus
 *   archivos (código, fuentes, imágenes), que usa la administración.
 * - La administración de Aether (`/admin`) solo en el dominio principal.
 */
export function proxy(request: NextRequest) {
  const planeador = planeadorDelHost(request.headers.get("host") ?? "");
  const ruta = request.nextUrl.pathname;
  const esAdmin = ruta === "/admin" || ruta.startsWith("/admin/");
  if (esAdmin) return planeador ? noExiste(request) : NextResponse.next();
  if (planeador) return NextResponse.next();
  const ultimo = ruta.split("/").pop() ?? "";
  const esArchivo = ultimo.includes(".") && ultimo !== "index.html";
  return esArchivo ? NextResponse.next() : noExiste(request);
}

/** Una ruta que no existe: Next muestra "No encontramos esta página". */
function noExiste(request: NextRequest) {
  return NextResponse.rewrite(new URL("/_no-existe", request.url));
}

export const config = {
  matcher: ["/app", "/app/:ruta*", "/admin", "/admin/:ruta*"],
};
