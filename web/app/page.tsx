import type { Metadata } from "next";
import { categorias, marca } from "@/lib/api";
import { colorSeguro, pesos, resolverTenant } from "@/lib/tenant";
import { FormularioRegistro } from "./formulario-registro";

export async function generateMetadata(): Promise<Metadata> {
  const datos = await marca(await resolverTenant());
  return {
    title: `${datos.tenantName} · Cotiza tu evento`,
    description: `Cotiza tu evento con ${datos.tenantName}: elige por categoría, ve los precios y recibe tu cotización al instante.`,
    openGraph: { title: datos.tenantName, siteName: datos.tenantName },
  };
}

export default async function Inicio() {
  const tenant = await resolverTenant();
  const [datos, lista] = await Promise.all([
    marca(tenant),
    categorias(tenant).catch(() => []),
  ]);
  const color = colorSeguro(datos.primaryColor, "#7c3aed");

  return (
    <div
      style={{ "--marca": color } as React.CSSProperties}
      className="flex flex-1 flex-col bg-white text-zinc-900"
    >
      <header className="border-b border-zinc-200">
        <nav className="mx-auto flex max-w-5xl items-center justify-between px-4 py-3">
          <span className="text-lg font-bold text-[var(--marca)]">
            {datos.tenantName}
          </span>
          <ul className="hidden gap-6 text-sm sm:flex">
            <li>
              <a href="#cotizar">Qué cotizar</a>
            </li>
            <li>
              <a href="#registro">Cotiza tu evento</a>
            </li>
          </ul>
        </nav>
      </header>

      <main className="flex-1">
        <section className="mx-auto max-w-5xl px-4 py-16 text-center">
          <h1 className="text-4xl font-bold tracking-tight sm:text-5xl">
            El evento que imaginas, con precio claro
          </h1>
          <p className="mx-auto mt-4 max-w-xl text-lg text-zinc-600">
            Arma tu cotización por categorías, ve cada precio y recibe tu
            propuesta de {datos.tenantName}.
          </p>
          <a
            href="#registro"
            className="mt-8 inline-block rounded-full bg-[var(--marca)] px-8 py-3 font-semibold text-white"
          >
            Cotiza tu evento
          </a>
        </section>

        {lista.length > 0 ? (
          <section id="cotizar" className="bg-zinc-50 py-14">
            <div className="mx-auto max-w-5xl px-4">
              <h2 className="text-2xl font-bold">¿Qué quieres cotizar?</h2>
              <p className="mt-1 text-sm text-zinc-600">
                Precios antes de IVA.
              </p>
              <ul className="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
                {lista.map((c) => (
                  <li
                    key={c.name}
                    className="rounded-xl border border-zinc-200 bg-white p-5"
                  >
                    <h3 className="text-lg font-semibold">{c.name}</h3>
                    <p className="mt-1 text-sm text-zinc-600">
                      {c.examples.join(" · ")}
                    </p>
                    <p className="mt-3 text-sm">
                      {c.optionCount} opciones
                      {c.fromPrice ? (
                        <>
                          {" "}
                          · desde{" "}
                          <strong className="text-[var(--marca)]">
                            {pesos(c.fromPrice)}
                          </strong>
                        </>
                      ) : null}
                    </p>
                  </li>
                ))}
              </ul>
            </div>
          </section>
        ) : null}

        <section id="registro" className="mx-auto max-w-xl px-4 py-16">
          <h2 className="text-2xl font-bold">Cotiza tu evento</h2>
          <p className="mb-6 mt-1 text-zinc-600">
            Déjanos tus datos y entra directo a armar tu cotización.
          </p>
          <FormularioRegistro />
        </section>
      </main>

      <footer className="border-t border-zinc-200 py-6 text-center text-sm text-zinc-500">
        © {new Date().getFullYear()} {datos.tenantName}
      </footer>
    </div>
  );
}
