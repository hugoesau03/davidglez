import Image from "next/image";
import Link from "next/link";
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  cargarPlaneador,
  origenDelSitio,
  pesos,
  slug,
  textoUnidad,
  urlSegura,
} from "@/lib/tenant";
import { botonPrincipal, tarjeta } from "../../estilos";
import { IconoAtras, IconoDestello, IconoFlecha } from "../../iconos";
import { Marco } from "../../marco";

type Props = { params: Promise<{ slug: string }> };

async function buscar(params: Props["params"]) {
  const { slug: buscado } = await params;
  const planeador = await cargarPlaneador();
  const categoria = planeador.lista.find((c) => slug(c.name) === buscado);
  return { ...planeador, categoria };
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { datos, categoria } = await buscar(params);
  if (!categoria) return { title: datos.tenantName };
  const descripcion = `${categoria.name} para tu evento con ${datos.tenantName}: ${categoria.examples.join(", ")}.`;
  return {
    metadataBase: new URL(await origenDelSitio()),
    title: `${categoria.name} · ${datos.tenantName}`,
    description: descripcion,
    alternates: { canonical: `/servicios/${slug(categoria.name)}` },
    openGraph: {
      type: "website",
      locale: "es_MX",
      title: `${categoria.name} · ${datos.tenantName}`,
      description: descripcion,
      siteName: datos.tenantName,
    },
  };
}

/** W2 · Una categoría: sus opciones con foto y precio de referencia. */
export default async function Servicio({ params }: Props) {
  const { datos, contenido, lista, categoria } = await buscar(params);
  if (!categoria) notFound();
  const cotizar = `/?categoria=${encodeURIComponent(categoria.name)}#registro`;

  return (
    <Marco datos={datos} contenido={contenido} lista={lista}>
      <section className="bg-negro py-14 text-white sm:py-20">
        <div className="mx-auto max-w-6xl px-4">
          <Link
            href="/#cotizar"
            className="-ml-1 inline-flex min-h-11 items-center gap-2 text-sm font-semibold text-zinc-300 transition-colors hover:text-white"
          >
            <IconoAtras className="size-4" /> Todos los servicios
          </Link>
          <h1 className="mt-3 text-4xl font-extrabold tracking-tight sm:text-5xl">
            {categoria.name}
          </h1>
          <p className="mt-3 text-lg text-zinc-300">
            {categoria.optionCount}{" "}
            {categoria.optionCount === 1 ? "opción" : "opciones"}
            {categoria.fromPrice
              ? ` desde ${pesos(categoria.fromPrice)} antes de IVA`
              : ""}
          </p>
        </div>
      </section>

      <section className="py-14">
        <div className="mx-auto max-w-6xl px-4">
          <ul className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {categoria.options.map((o) => {
              const foto = urlSegura(o.photoUrl);
              return (
                <li
                  key={o.name}
                  className={`${tarjeta} flex flex-col overflow-hidden`}
                >
                  {foto ? (
                    <div className="relative aspect-[4/3] bg-zinc-200">
                      <Image
                        src={foto}
                        alt={o.name}
                        fill
                        unoptimized
                        loading="lazy"
                        sizes="(min-width: 1024px) 33vw, (min-width: 640px) 50vw, 100vw"
                        className="object-cover"
                      />
                    </div>
                  ) : null}
                  <div className="flex flex-1 flex-col p-6">
                    {foto ? null : (
                      <IconoDestello className="mb-3 size-6 text-acento-texto" />
                    )}
                    <h2 className="text-lg font-bold">{o.name}</h2>
                    {o.price > 0 ? (
                      <p className="mt-2 text-sm text-zinc-600">
                        <strong className="text-lg font-extrabold text-acento-texto">
                          {pesos(o.price)}
                        </strong>{" "}
                        {textoUnidad(o.unit)}
                      </p>
                    ) : null}
                  </div>
                </li>
              );
            })}
          </ul>
          <p className="mt-6 text-sm text-zinc-600">
            Precios de referencia antes de IVA. El total exacto lo ves al armar
            tu cotización.
          </p>
          <Link href={cotizar} className={`${botonPrincipal} mt-8 gap-2`}>
            Cotizar {categoria.name.toLowerCase()} <IconoFlecha />
          </Link>
        </div>
      </section>
    </Marco>
  );
}
