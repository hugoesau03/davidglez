import type { Metadata } from "next";
import { categorias, marca, sitio } from "@/lib/api";
import { colorSeguro, pesos, resolverTenant } from "@/lib/tenant";
import { FormularioRegistro } from "./formulario-registro";
import { MiEvento } from "./mi-evento";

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
  const [datos, contenido, lista] = await Promise.all([
    marca(tenant),
    sitio(tenant),
    categorias(tenant).catch(() => []),
  ]);
  const color = colorSeguro(datos.primaryColor, "#7c3aed");
  const whatsapp = contenido.whatsapp?.replace(/\D/g, "");
  const estructurado = {
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    name: datos.tenantName,
    telephone: contenido.phone,
    email: contenido.email,
    address: contenido.address,
  };

  return (
    <div
      style={{ "--marca": color } as React.CSSProperties}
      className="flex flex-1 flex-col bg-white text-zinc-900"
    >
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(estructurado) }}
      />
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
            {contenido.faq.length > 0 ? (
              <li>
                <a href="#preguntas">Preguntas</a>
              </li>
            ) : null}
            <li>
              <a href="#mi-evento">Mi evento</a>
            </li>
            <li>
              <a href="#contacto">Contacto</a>
            </li>
          </ul>
        </nav>
      </header>

      <main className="flex-1">
        <section className="mx-auto max-w-5xl px-4 py-16 text-center">
          <h1 className="text-4xl font-bold tracking-tight sm:text-5xl">
            {contenido.headline ?? "El evento que imaginas, con precio claro"}
          </h1>
          <p className="mx-auto mt-4 max-w-xl text-lg text-zinc-600">
            {contenido.subheadline ??
              `Arma tu cotización por categorías, ve cada precio y recibe tu propuesta de ${datos.tenantName}.`}
          </p>
          <a
            href="#registro"
            className="mt-8 inline-block rounded-full bg-[var(--marca)] px-8 py-3 font-semibold text-white"
          >
            Cotiza tu evento
          </a>
          {contenido.eventsDone || contenido.rating ? (
            <dl className="mt-10 flex justify-center gap-10 text-sm text-zinc-600">
              {contenido.eventsDone ? (
                <div>
                  <dt>Eventos realizados</dt>
                  <dd className="text-2xl font-bold text-zinc-900">
                    {contenido.eventsDone}
                  </dd>
                </div>
              ) : null}
              {contenido.rating ? (
                <div>
                  <dt>Calificación</dt>
                  <dd className="text-2xl font-bold text-zinc-900">
                    {contenido.rating.toFixed(1)} / 5
                  </dd>
                </div>
              ) : null}
            </dl>
          ) : null}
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
          <FormularioRegistro
            planeador={datos.tenantName}
            avisoUrl={datos.privacyNoticeUrl}
          />
        </section>

        {contenido.faq.length > 0 ? (
          <section id="preguntas" className="bg-zinc-50 py-14">
            <div className="mx-auto max-w-3xl px-4">
              <h2 className="text-2xl font-bold">Preguntas frecuentes</h2>
              <div className="mt-6 grid gap-3">
                {contenido.faq.map((f) => (
                  <details
                    key={f.question}
                    className="rounded-xl border border-zinc-200 bg-white p-4"
                  >
                    <summary className="cursor-pointer font-semibold">
                      {f.question}
                    </summary>
                    <p className="mt-2 text-zinc-700">{f.answer}</p>
                  </details>
                ))}
              </div>
            </div>
          </section>
        ) : null}

        <section id="mi-evento" className="mx-auto max-w-xl px-4 py-16">
          <h2 className="text-2xl font-bold">Mi evento</h2>
          <p className="mb-6 mt-1 text-zinc-600">
            ¿Ya te registraste? Te mandamos tu link por WhatsApp.
          </p>
          <MiEvento />
        </section>

        <section id="contacto" className="border-t border-zinc-200 py-14">
          <div className="mx-auto max-w-3xl px-4">
            <h2 className="text-2xl font-bold">Contacto</h2>
            <ul className="mt-4 grid gap-2 text-zinc-700">
              {whatsapp ? (
                <li>
                  <a
                    className="font-semibold text-[var(--marca)]"
                    href={`https://wa.me/52${whatsapp.slice(-10)}`}
                  >
                    Escríbenos por WhatsApp
                  </a>
                </li>
              ) : null}
              {contenido.phone ? <li>Teléfono: {contenido.phone}</li> : null}
              {contenido.email ? <li>Correo: {contenido.email}</li> : null}
              {contenido.address ? (
                <li>
                  <a
                    href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(contenido.address)}`}
                  >
                    {contenido.address}
                  </a>
                </li>
              ) : null}
              {contenido.instagram ? (
                <li>Instagram: {contenido.instagram}</li>
              ) : null}
              {contenido.facebook ? (
                <li>Facebook: {contenido.facebook}</li>
              ) : null}
            </ul>
          </div>
        </section>
      </main>

      <footer className="border-t border-zinc-200 py-6 text-center text-sm text-zinc-500">
        © {new Date().getFullYear()} {datos.tenantName}
      </footer>
    </div>
  );
}
