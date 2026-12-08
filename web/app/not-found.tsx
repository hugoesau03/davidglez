import Image from "next/image";
import Link from "next/link";
import { marca } from "@/lib/api";
import { variablesDeMarca } from "@/lib/colores";
import { DOMINIO_BASE, tenantDelHost, urlSegura } from "@/lib/tenant";
import { botonPrincipal, botonSecundario } from "./estilos";

export default async function NoEncontrada() {
  const tenant = await tenantDelHost();
  const datos = tenant ? await marca(tenant).catch(() => null) : null;
  const logo = urlSegura(datos?.logoUrl);

  return (
    <main
      className="flex flex-1 flex-col items-center justify-center gap-4 p-8 text-center"
      style={
        datos
          ? variablesDeMarca(datos.primaryColor, datos.secondaryColor)
          : undefined
      }
    >
      {datos && (
        <Link href="/" className="mb-4 font-titulo text-xl">
          {logo ? (
            <Image
              src={logo}
              alt={datos.tenantName}
              width={160}
              height={64}
              unoptimized
              className="h-16 w-auto object-contain"
            />
          ) : (
            datos.tenantName
          )}
        </Link>
      )}
      <p className="text-sm font-semibold tracking-widest">Error 404</p>
      <h1 className="font-titulo text-3xl">No encontramos esta página</h1>
      <p className="max-w-md text-zinc-600">
        Puede que el enlace haya cambiado o que la página ya no esté disponible.
      </p>
      <div className="flex flex-wrap justify-center gap-3">
        <Link href="/" className={botonPrincipal}>
          Ir al inicio
        </Link>
        {!datos && (
          <a href={`https://${DOMINIO_BASE}`} className={botonSecundario}>
            Ir a Aether Eventos
          </a>
        )}
      </div>
    </main>
  );
}
