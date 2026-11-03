import type { Metadata } from "next";
import { categorias, marca, sitio } from "@/lib/api";
import { variablesDeMarca } from "@/lib/colores";
import { pesos, resolverTenant } from "@/lib/tenant";
import { botonPrincipal, tarjeta } from "./estilos";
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

/** Cintas decorativas de las esquinas, como en la app. */
function Cintas() {
  return (
    <svg
      aria-hidden="true"
      className="pointer-events-none absolute inset-0 h-full w-full"
      viewBox="0 0 1200 600"
      preserveAspectRatio="xMidYMid slice"
      fill="none"
    >
      <path
        d="M0 330C120 250 210 190 330 120 400 80 450 40 500 0"
        stroke="var(--acento)"
        strokeWidth="5"
      />
      <path
        d="M-20 400C110 320 230 240 350 165 430 115 500 60 560 0"
        stroke="var(--acento)"
        strokeOpacity=".3"
        strokeWidth="2"
      />
      <path
        d="M1200 250C1080 340 980 420 860 480 790 520 740 560 700 600"
        stroke="var(--acento)"
        strokeWidth="5"
      />
      <path
        d="M1220 190C1090 290 960 390 830 450 750 490 690 545 640 600"
        stroke="var(--acento)"
        strokeOpacity=".3"
        strokeWidth="2"
      />
    </svg>
  );
}

export default async function Inicio() {
  const tenant = await resolverTenant();
  const [datos, contenido, lista] = await Promise.all([
    marca(tenant),
    sitio(tenant),
    categorias(tenant).catch(() => []),
  ]);
  const whatsapp = contenido.whatsapp?.replace(/\D/g, "");
  const estructurado = {
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    name: datos.tenantName,
    telephone: contenido.phone,
    email: contenido.email,
    address: contenido.address,
  };
  const hayContacto = Boolean(
    whatsapp ||
    contenido.phone ||
    contenido.email ||
    contenido.address ||
    contenido.instagram ||
    contenido.facebook,
  );
  const enlace = "font-semibold text-acento-texto underline underline-offset-2";

  return (
    <div
      style={variablesDeMarca(datos.primaryColor, datos.secondaryColor)}
      className="flex flex-1 flex-col"
    >
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(estructurado) }}
      />
      <header className="sticky top-0 z-10 border-b border-acento/40 bg-negro">
        <nav
          aria-label="Principal"
          className="mx-auto flex max-w-5xl items-center justify-between gap-3 px-4 py-2"
        >
          <a
            href="#inicio"
            className="flex min-h-12 min-w-0 items-center text-lg font-extrabold tracking-tight text-white"
          >
            <span className="truncate">{datos.tenantName}</span>
          </a>
          <ul className="hidden items-center gap-1 text-sm font-medium text-zinc-300 md:flex">
            {lista.length > 0 ? (
              <li>
                <a
                  className="flex min-h-12 items-center px-3 hover:text-white"
                  href="#cotizar"
                >
                  Qué cotizar
                </a>
              </li>
            ) : null}
            {contenido.faq.length > 0 ? (
              <li>
                <a
                  className="flex min-h-12 items-center px-3 hover:text-white"
                  href="#preguntas"
                >
                  Preguntas
                </a>
              </li>
            ) : null}
            {hayContacto ? (
              <li>
                <a
                  className="flex min-h-12 items-center px-3 hover:text-white"
                  href="#contacto"
                >
                  Contacto
                </a>
              </li>
            ) : null}
          </ul>
          <div className="flex shrink-0 items-center gap-1">
            <a
              href="#mi-evento"
              className="flex min-h-12 items-center whitespace-nowrap px-2 text-sm font-semibold text-acento-oscuro sm:px-3"
            >
              Mi evento
            </a>
            <a
              href="#registro"
              className="flex min-h-11 items-center rounded-full bg-acento-oscuro px-5 text-sm font-bold text-sobre-acento"
            >
              Cotiza
            </a>
          </div>
        </nav>
      </header>

      <main className="flex-1">
        <section
          id="inicio"
          className="relative overflow-hidden bg-negro text-white"
        >
          <Cintas />
          <div className="relative mx-auto max-w-3xl px-4 py-20 text-center sm:py-28">
            <h1 className="text-4xl font-extrabold tracking-tight sm:text-6xl">
              {contenido.headline ?? "El evento que imaginas, con precio claro"}
            </h1>
            <p className="mx-auto mt-5 max-w-xl text-lg text-zinc-300">
              {contenido.subheadline ??
                `Arma tu cotización por categorías, ve cada precio y recibe tu propuesta de ${datos.tenantName}.`}
            </p>
            <a
              href="#registro"
              className="mt-8 inline-flex min-h-13 items-center rounded-full bg-acento-oscuro px-10 py-3 font-bold text-sobre-acento shadow-lg transition hover:brightness-110 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
            >
              Cotiza tu evento →
            </a>
            {contenido.eventsDone || contenido.rating ? (
              <dl className="mt-12 flex justify-center gap-12 text-sm text-zinc-300">
                {contenido.eventsDone ? (
                  <div>
                    <dd className="text-3xl font-extrabold text-acento-oscuro">
                      {contenido.eventsDone}
                    </dd>
                    <dt className="mt-1">Eventos realizados</dt>
                  </div>
                ) : null}
                {contenido.rating ? (
                  <div>
                    <dd className="text-3xl font-extrabold text-acento-oscuro">
                      {contenido.rating.toFixed(1)} / 5
                    </dd>
                    <dt className="mt-1">Calificación</dt>
                  </div>
                ) : null}
              </dl>
            ) : null}
          </div>
        </section>

        {lista.length > 0 ? (
          <section id="cotizar" className="scroll-mt-16 py-16">
            <div className="mx-auto max-w-5xl px-4">
              <h2 className="text-3xl font-extrabold tracking-tight">
                ¿Qué quieres cotizar?
              </h2>
              <p className="mt-1 text-zinc-600">Precios antes de IVA.</p>
              <ul className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
                {lista.map((c) => (
                  <li key={c.name}>
                    <a
                      href="#registro"
                      className={`${tarjeta} flex h-full flex-col p-6 transition hover:-translate-y-0.5 hover:shadow-md focus-visible:outline-2 focus-visible:outline-acento-texto`}
                    >
                      <h3 className="text-lg font-bold">{c.name}</h3>
                      <p className="mt-1 flex-1 text-sm text-zinc-600">
                        {c.examples.join(" · ")}
                      </p>
                      <p className="mt-4 text-sm text-zinc-600">
                        {c.optionCount} opciones
                        {c.fromPrice ? (
                          <>
                            {" · desde "}
                            <strong className="text-base font-extrabold text-acento-texto">
                              {pesos(c.fromPrice)}
                            </strong>
                          </>
                        ) : null}
                      </p>
                    </a>
                  </li>
                ))}
              </ul>
            </div>
          </section>
        ) : null}

        <section id="registro" className="scroll-mt-16 px-4 py-16">
          <div className={`${tarjeta} mx-auto max-w-xl p-6 shadow-xl sm:p-10`}>
            <h2 className="text-center text-3xl font-extrabold tracking-tight">
              Cotiza tu evento
            </h2>
            <p className="mb-8 mt-2 text-center text-zinc-600">
              Déjanos tus datos y entra directo a armar tu cotización.
            </p>
            <FormularioRegistro
              planeador={datos.tenantName}
              avisoUrl={datos.privacyNoticeUrl}
            />
          </div>
        </section>

        {contenido.faq.length > 0 ? (
          <section id="preguntas" className="scroll-mt-16 py-16">
            <div className="mx-auto max-w-3xl px-4">
              <h2 className="text-3xl font-extrabold tracking-tight">
                Preguntas frecuentes
              </h2>
              <div className="mt-8 grid gap-3">
                {contenido.faq.map((f) => (
                  <details
                    key={f.question}
                    className={`${tarjeta} group px-6 py-3`}
                  >
                    <summary className="flex min-h-11 cursor-pointer list-none items-center font-semibold">
                      <span
                        aria-hidden="true"
                        className="mr-2 text-xl leading-none text-acento-texto transition group-open:rotate-45"
                      >
                        +
                      </span>
                      {f.question}
                    </summary>
                    <p className="pb-2 pt-1 text-zinc-700">{f.answer}</p>
                  </details>
                ))}
              </div>
            </div>
          </section>
        ) : null}

        <section id="mi-evento" className="scroll-mt-16 px-4 pb-16">
          <div className={`${tarjeta} mx-auto max-w-xl p-6 sm:p-10`}>
            <h2 className="text-2xl font-extrabold tracking-tight">
              Mi evento
            </h2>
            <p className="mb-6 mt-1 text-zinc-600">
              ¿Ya te registraste? Te mandamos tu link por WhatsApp.
            </p>
            <MiEvento />
          </div>
        </section>

        {hayContacto ? (
          <section id="contacto" className="scroll-mt-16 px-4 pb-16">
            <div className="mx-auto max-w-xl">
              <h2 className="text-2xl font-extrabold tracking-tight">
                Contacto
              </h2>
              <ul className="mt-4 grid gap-3 text-zinc-700">
                {whatsapp ? (
                  <li>
                    <a
                      className={botonPrincipal}
                      href={`https://wa.me/52${whatsapp.slice(-10)}`}
                    >
                      Escríbenos por WhatsApp
                    </a>
                  </li>
                ) : null}
                {contenido.phone ? (
                  <li>
                    Teléfono:{" "}
                    <a className={enlace} href={`tel:${contenido.phone}`}>
                      {contenido.phone}
                    </a>
                  </li>
                ) : null}
                {contenido.email ? (
                  <li>
                    Correo:{" "}
                    <a className={enlace} href={`mailto:${contenido.email}`}>
                      {contenido.email}
                    </a>
                  </li>
                ) : null}
                {contenido.address ? (
                  <li>
                    <a
                      className={enlace}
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
        ) : null}
      </main>

      <footer className="border-t border-acento/40 bg-negro py-6 text-center text-sm text-zinc-400">
        © {new Date().getFullYear()} {datos.tenantName}
      </footer>
    </div>
  );
}
