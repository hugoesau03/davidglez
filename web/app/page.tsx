import Image from "next/image";
import Link from "next/link";
import type { Metadata } from "next";
import { fechasOcupadas } from "@/lib/api";
import {
  cargarPlaneador,
  hoyEnMexico,
  linkDeRed,
  nombreTipoEvento,
  origenDelSitio,
  pesos,
  slug,
  urlSegura,
} from "@/lib/tenant";
import { Calendario } from "./calendario";
import { BotonCopiar } from "./copiar";
import { botonPrincipal, tarjeta } from "./estilos";
import { FormularioRegistro } from "./formulario-registro";
import { Galeria } from "./galeria";
import {
  IconoCalendario,
  IconoCorreo,
  IconoDestello,
  IconoEstrella,
  IconoFacebook,
  IconoFlecha,
  IconoInstagram,
  IconoMensaje,
  IconoTelefono,
  IconoUbicacion,
} from "./iconos";
import { hayContacto, linkWhatsapp, Marco } from "./marco";
import { MiEvento } from "./mi-evento";

export async function generateMetadata(): Promise<Metadata> {
  const { datos, contenido } = await cargarPlaneador();
  const descripcion =
    contenido.subheadline ??
    `Cotiza tu evento con ${datos.tenantName}: elige por categoría, ve los precios y recibe tu propuesta.`;
  const imagen = urlSegura(contenido.heroImageUrl);
  return {
    metadataBase: new URL(await origenDelSitio()),
    title: `${datos.tenantName} · Cotiza tu evento`,
    description: descripcion,
    alternates: { canonical: "/" },
    openGraph: {
      type: "website",
      locale: "es_MX",
      title: contenido.headline ?? datos.tenantName,
      description: descripcion,
      siteName: datos.tenantName,
      images: imagen ? [imagen] : undefined,
    },
    twitter: { card: imagen ? "summary_large_image" : "summary" },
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
        d="M0 215C80 165 150 120 225 75 265 50 300 25 335 0"
        stroke="var(--acento)"
        strokeWidth="5"
      />
      <path
        d="M0 290C100 225 190 165 280 110 330 78 375 40 415 0"
        stroke="var(--acento)"
        strokeOpacity=".3"
        strokeWidth="2"
      />
      <path
        d="M1200 395C1120 450 1040 495 965 530 925 550 890 575 865 600"
        stroke="var(--acento)"
        strokeWidth="5"
      />
      <path
        d="M1200 320C1100 395 1000 455 905 500 860 525 815 560 785 600"
        stroke="var(--acento)"
        strokeOpacity=".3"
        strokeWidth="2"
      />
    </svg>
  );
}

/** Título de sección con antetítulo dorado. */
function Titulo({
  antes,
  texto,
  apoyo,
  centrado = false,
  oscuro = false,
}: {
  antes: string;
  texto: string;
  apoyo?: string;
  centrado?: boolean;
  oscuro?: boolean;
}) {
  return (
    <div className={centrado ? "mx-auto max-w-2xl text-center" : "max-w-2xl"}>
      <p
        className={`text-xs font-bold uppercase tracking-[0.2em] ${oscuro ? "text-acento-oscuro" : "text-acento-texto"}`}
      >
        {antes}
      </p>
      <h2
        className={`mt-2 text-3xl font-extrabold tracking-tight sm:text-4xl ${oscuro ? "text-white" : ""}`}
      >
        {texto}
      </h2>
      {apoyo ? (
        <p
          className={`mt-3 text-lg leading-relaxed ${oscuro ? "text-zinc-300" : "text-zinc-600"}`}
        >
          {apoyo}
        </p>
      ) : null}
    </div>
  );
}

const PASOS = [
  {
    titulo: "Elige lo que quieres",
    texto:
      "Cotiza el evento completo o solo una categoría, con cada opción a la vista.",
  },
  {
    titulo: "Ve el precio al momento",
    texto: "El total se actualiza con cada elección. Sin esperas ni sorpresas.",
  },
  {
    titulo: "Recibe tu propuesta",
    texto:
      "Revisamos tu cotización y la seguimos contigo hasta dejar todo listo.",
  },
];

export default async function Inicio({
  searchParams,
}: {
  searchParams: Promise<{
    categoria?: string;
    fecha?: string;
    utm_source?: string;
  }>;
}) {
  const { tenant, datos, contenido, lista } = await cargarPlaneador();
  const parametros = await searchParams;
  const hoy = hoyEnMexico();
  const [anio, mes] = hoy.split("-").map(Number);
  const ocupadas = await fechasOcupadas(
    tenant,
    new Date(Date.UTC(anio, mes - 1, 1)).toISOString(),
    new Date(Date.UTC(anio, mes, 0)).toISOString(),
  ).catch(() => [] as string[]);

  const portada = urlSegura(contenido.heroImageUrl);
  const whatsapp = linkWhatsapp(contenido);
  const nombres = [...new Set(lista.map((c) => c.name))];
  const algunaFoto = lista.some((c) => urlSegura(c.imageUrl));
  const fechaInicial =
    parametros.fecha &&
    /^\d{4}-\d{2}-\d{2}$/.test(parametros.fecha) &&
    parametros.fecha >= hoy
      ? parametros.fecha
      : undefined;
  const categoriaInicial = nombres.includes(parametros.categoria ?? "")
    ? parametros.categoria
    : undefined;

  const estructurado = {
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    name: datos.tenantName,
    description: contenido.subheadline,
    url: await origenDelSitio(),
    image: portada,
    telephone: contenido.phone,
    email: contenido.email,
    address: contenido.address,
    sameAs: [
      contenido.instagram && linkDeRed("instagram", contenido.instagram),
      contenido.facebook && linkDeRed("facebook", contenido.facebook),
    ].filter(Boolean),
    ...(contenido.rating && contenido.reviews.length > 0
      ? {
          aggregateRating: {
            "@type": "AggregateRating",
            ratingValue: contenido.rating,
            reviewCount: contenido.reviews.length,
          },
        }
      : {}),
  };

  const contacto = "flex min-h-14 items-center gap-3 text-zinc-800";
  const icono = "text-acento-texto";

  return (
    <Marco datos={datos} contenido={contenido} lista={lista}>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          // Sin "<" crudo: el texto del planeador no puede cerrar este script.
          __html: JSON.stringify(estructurado).replace(/</g, "\\u003c"),
        }}
      />

      {/* W1 · Portada */}
      <section
        id="inicio"
        className="relative overflow-hidden bg-negro text-white"
      >
        {portada ? (
          <>
            <Image
              src={portada}
              alt=""
              fill
              priority
              unoptimized
              sizes="100vw"
              className="object-cover"
            />
            <div className="absolute inset-0 bg-gradient-to-b from-black/70 via-black/60 to-black/85" />
          </>
        ) : (
          <Cintas />
        )}
        <div className="relative mx-auto flex max-w-4xl flex-col items-center px-4 py-20 text-center sm:py-32">
          {contenido.eventTypes.length > 0 ? (
            <p className="text-xs font-bold uppercase leading-relaxed tracking-[0.2em] text-acento-oscuro sm:text-sm">
              {contenido.eventTypes.map(nombreTipoEvento).join(" · ")}
            </p>
          ) : null}
          <h1 className="mt-4 text-4xl font-extrabold leading-[1.1] tracking-tight sm:text-6xl">
            {contenido.headline ?? "El evento que imaginas, con precio claro"}
          </h1>
          <p className="mt-6 max-w-2xl text-lg leading-relaxed text-zinc-200 sm:text-xl">
            {contenido.subheadline ??
              `Arma tu cotización por categorías, ve cada precio y recibe tu propuesta de ${datos.tenantName}.`}
          </p>
          <div className="mt-10 flex w-full flex-col justify-center gap-3 sm:w-auto sm:flex-row">
            <a
              href="#registro"
              className="inline-flex min-h-13 items-center justify-center gap-2 rounded-full bg-acento-oscuro px-9 py-3 font-bold text-sobre-acento shadow-lg transition hover:brightness-110 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
            >
              Cotiza tu evento <IconoFlecha />
            </a>
            <a
              href="#disponibilidad"
              className="inline-flex min-h-13 items-center justify-center gap-2 rounded-full border border-white/40 px-9 py-3 font-semibold text-white transition-colors hover:bg-white/10 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
            >
              <IconoCalendario /> Revisar mi fecha
            </a>
          </div>
          {contenido.eventsDone || contenido.rating ? (
            <dl className="mt-14 flex justify-center gap-12 text-sm text-zinc-300">
              {contenido.eventsDone ? (
                <div className="flex flex-col-reverse gap-1">
                  <dt>Eventos realizados</dt>
                  <dd className="text-3xl font-extrabold text-acento-oscuro">
                    {contenido.eventsDone.toLocaleString("es-MX")}
                  </dd>
                </div>
              ) : null}
              {contenido.rating ? (
                <div className="flex flex-col-reverse gap-1">
                  <dt>Calificación</dt>
                  <dd className="flex items-center justify-center gap-1 text-3xl font-extrabold text-acento-oscuro">
                    {contenido.rating.toFixed(1)}
                    <IconoEstrella className="size-5" />
                  </dd>
                </div>
              ) : null}
            </dl>
          ) : null}
        </div>
      </section>

      {/* Cómo funciona */}
      <section className="bg-[#fdfdfd] py-20">
        <div className="mx-auto max-w-6xl px-4">
          <Titulo
            centrado
            antes="Cómo funciona"
            texto="Tu cotización en tres pasos"
          />
          <ol className="mt-12 grid gap-8 md:grid-cols-3">
            {PASOS.map((p, i) => (
              <li key={p.titulo} className="text-center">
                <span className="mx-auto flex size-14 items-center justify-center rounded-full border border-acento text-xl font-extrabold text-acento-texto">
                  {i + 1}
                </span>
                <h3 className="mt-4 text-xl font-bold">{p.titulo}</h3>
                <p className="mx-auto mt-2 max-w-xs leading-relaxed text-zinc-600">
                  {p.texto}
                </p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      {/* W2 · Qué cotizar */}
      {lista.length > 0 ? (
        <section id="cotizar" className="scroll-mt-20 py-20">
          <div className="mx-auto max-w-6xl px-4">
            <Titulo
              antes="Servicios"
              texto="¿Qué quieres cotizar?"
              apoyo="Elige una categoría para ver sus opciones. Precios antes de IVA."
            />
            <ul className="mt-10 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
              {lista.map((c, i) => {
                const foto = urlSegura(c.imageUrl);
                return (
                  <li key={`${c.name}-${i}`}>
                    <Link
                      href={`/servicios/${slug(c.name)}`}
                      className={`${tarjeta} group flex h-full flex-col overflow-hidden transition-shadow hover:shadow-lg focus-visible:outline-2 focus-visible:outline-acento-texto`}
                    >
                      {foto ? (
                        <div className="relative aspect-[4/3] overflow-hidden bg-zinc-200">
                          <Image
                            src={foto}
                            alt=""
                            fill
                            unoptimized
                            loading="lazy"
                            sizes="(min-width: 1024px) 33vw, (min-width: 640px) 50vw, 100vw"
                            className="object-cover transition-transform duration-300 motion-safe:group-hover:scale-105"
                          />
                        </div>
                      ) : algunaFoto ? (
                        // Sin foto entre tarjetas con foto: mismo alto, sin hueco.
                        <div className="flex aspect-[4/3] items-center justify-center bg-negro text-acento-oscuro">
                          <IconoDestello className="size-10" />
                        </div>
                      ) : null}
                      <div className="flex flex-1 flex-col p-6">
                        {foto || algunaFoto ? null : (
                          <IconoDestello className="mb-3 size-7 text-acento-texto" />
                        )}
                        <h3 className="text-xl font-bold">{c.name}</h3>
                        <p className="mt-1 flex-1 text-sm leading-relaxed text-zinc-600">
                          {c.examples.join(" · ")}
                        </p>
                        <div className="mt-5 flex items-end justify-between gap-3">
                          <p className="text-sm text-zinc-600">
                            {c.fromPrice ? (
                              <>
                                Desde{" "}
                                <strong className="text-lg font-extrabold text-acento-texto">
                                  {pesos(c.fromPrice)}
                                </strong>
                              </>
                            ) : (
                              `${c.optionCount} opciones`
                            )}
                          </p>
                          <span className="flex items-center gap-1 text-sm font-semibold">
                            Ver opciones <IconoFlecha className="size-4" />
                          </span>
                        </div>
                      </div>
                    </Link>
                  </li>
                );
              })}
            </ul>
          </div>
        </section>
      ) : null}

      {/* W5 · Galería */}
      {contenido.gallery.length > 0 ? (
        <section id="galeria" className="scroll-mt-20 bg-[#fdfdfd] py-20">
          <div className="mx-auto max-w-6xl px-4">
            <Titulo antes="Galería" texto="Eventos que hemos hecho realidad" />
            <Galeria
              planeador={datos.tenantName}
              fotos={contenido.gallery.filter((f) => urlSegura(f.url))}
            />
          </div>
        </section>
      ) : null}

      {/* W1 · Reseñas */}
      {contenido.reviews.length > 0 ? (
        <section className="bg-negro py-20">
          <div className="mx-auto max-w-6xl px-4">
            <Titulo
              centrado
              oscuro
              antes="Reseñas"
              texto="Lo que dicen nuestros clientes"
            />
            <ul className="mt-12 grid gap-5 md:grid-cols-2 lg:grid-cols-3">
              {contenido.reviews.map((r) => (
                <li
                  key={`${r.author}-${r.text.slice(0, 20)}`}
                  className="flex flex-col rounded-3xl border border-acento/40 bg-white/5 p-7"
                >
                  <blockquote className="flex-1 text-lg leading-relaxed text-zinc-100">
                    “{r.text}”
                  </blockquote>
                  <p className="mt-5 font-bold text-white">{r.author}</p>
                  {r.eventLabel ? (
                    <p className="text-sm text-acento-oscuro">{r.eventLabel}</p>
                  ) : null}
                </li>
              ))}
            </ul>
          </div>
        </section>
      ) : null}

      {/* Sobre nosotros + W3 · Disponibilidad */}
      <section id="disponibilidad" className="scroll-mt-20 py-20">
        <div className="mx-auto grid max-w-6xl items-center gap-12 px-4 lg:grid-cols-2">
          <div>
            {contenido.about ? (
              <div className="mb-10">
                <Titulo
                  antes={`Sobre ${datos.tenantName}`}
                  texto="Tu evento en buenas manos"
                  apoyo={contenido.about}
                />
              </div>
            ) : null}
            <Titulo
              antes="Disponibilidad"
              texto="¿Tu fecha está libre?"
              apoyo="Revisa el calendario y elige un día libre para empezar a cotizar."
            />
          </div>
          <div className={`${tarjeta} p-5 sm:p-8`}>
            <Calendario
              hoy={hoy}
              ocupadasIniciales={ocupadas.map((f) => f.slice(0, 10))}
            />
          </div>
        </div>
      </section>

      {/* W4 · Registro */}
      <section
        id="registro"
        className="relative scroll-mt-20 overflow-hidden bg-negro px-4 py-20"
      >
        <Cintas />
        <div
          className={`${tarjeta} relative mx-auto max-w-2xl p-6 shadow-2xl sm:p-10`}
        >
          <h2 className="text-center text-3xl font-extrabold tracking-tight sm:text-4xl">
            Cotiza tu evento
          </h2>
          <p className="mb-8 mt-2 text-center text-zinc-600">
            Déjanos tus datos y entra directo a armar tu cotización. Toma un
            minuto.
          </p>
          <FormularioRegistro
            key={`${fechaInicial}-${categoriaInicial}`}
            planeador={datos.tenantName}
            avisoUrl={urlSegura(datos.privacyNoticeUrl)}
            hoy={hoy}
            categorias={nombres}
            categoriaInicial={categoriaInicial}
            fechaInicial={fechaInicial}
            origen={parametros.utm_source?.slice(0, 60)}
          />
        </div>
      </section>

      {/* W5 · Preguntas */}
      {contenido.faq.length > 0 ? (
        <section id="preguntas" className="scroll-mt-20 py-20">
          <div className="mx-auto max-w-3xl px-4">
            <Titulo
              centrado
              antes="Preguntas"
              texto="Lo que más nos preguntan"
            />
            <div className="mt-10 grid gap-3">
              {contenido.faq.map((f) => (
                <details
                  key={f.question}
                  className={`${tarjeta} group px-6 py-3`}
                >
                  <summary className="flex min-h-12 cursor-pointer list-none items-center font-semibold">
                    <span
                      aria-hidden="true"
                      className="mr-3 text-xl leading-none text-acento-texto transition group-open:rotate-45"
                    >
                      +
                    </span>
                    {f.question}
                  </summary>
                  <p className="pb-3 pl-7 pt-1 leading-relaxed text-zinc-700">
                    {f.answer}
                  </p>
                </details>
              ))}
            </div>
          </div>
        </section>
      ) : null}

      {/* W6 · Mi evento y W5 · Contacto */}
      <section className="bg-[#fdfdfd] py-20">
        <div
          className={`mx-auto grid gap-12 px-4 ${hayContacto(contenido) ? "max-w-6xl lg:grid-cols-2" : "max-w-xl"}`}
        >
          <div id="mi-evento" className="scroll-mt-24">
            <Titulo
              antes="Mi evento"
              texto="¿Ya eres cliente?"
              apoyo="Te mandamos por WhatsApp el link para entrar a tu evento."
            />
            <div className="mt-6">
              <MiEvento />
            </div>
          </div>
          {hayContacto(contenido) ? (
            <div id="contacto" className="scroll-mt-24">
              <Titulo antes="Contacto" texto="Hablemos de tu evento" />
              <ul className="mt-6 divide-y divide-zinc-200">
                {contenido.phone ? (
                  <li className="flex items-center justify-between gap-2">
                    <a href={`tel:${contenido.phone}`} className={contacto}>
                      <IconoTelefono className={`size-5 ${icono}`} />
                      {contenido.phone}
                    </a>
                    <BotonCopiar texto={contenido.phone} que="teléfono" />
                  </li>
                ) : null}
                {contenido.email ? (
                  <li className="flex items-center justify-between gap-2">
                    <a
                      href={`mailto:${contenido.email}`}
                      className={`${contacto} min-w-0 break-all`}
                    >
                      <IconoCorreo className={`size-5 ${icono}`} />
                      {contenido.email}
                    </a>
                    <BotonCopiar texto={contenido.email} que="correo" />
                  </li>
                ) : null}
                {contenido.address ? (
                  <li>
                    <a
                      href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(contenido.address)}`}
                      target="_blank"
                      rel="noopener noreferrer"
                      className={contacto}
                    >
                      <IconoUbicacion className={`size-5 ${icono}`} />
                      {contenido.address}
                    </a>
                  </li>
                ) : null}
                {contenido.instagram ? (
                  <li>
                    <a
                      href={linkDeRed("instagram", contenido.instagram)}
                      target="_blank"
                      rel="noopener noreferrer"
                      className={contacto}
                    >
                      <IconoInstagram className={`size-5 ${icono}`} />
                      {contenido.instagram}
                    </a>
                  </li>
                ) : null}
                {contenido.facebook ? (
                  <li>
                    <a
                      href={linkDeRed("facebook", contenido.facebook)}
                      target="_blank"
                      rel="noopener noreferrer"
                      className={contacto}
                    >
                      <IconoFacebook className={`size-5 ${icono}`} />
                      {contenido.facebook}
                    </a>
                  </li>
                ) : null}
              </ul>
              {whatsapp ? (
                <a
                  href={whatsapp}
                  target="_blank"
                  rel="noopener noreferrer"
                  className={`${botonPrincipal} mt-6 w-full gap-2 sm:w-auto`}
                >
                  <IconoMensaje /> Escríbenos por WhatsApp
                </a>
              ) : null}
            </div>
          ) : null}
        </div>
      </section>
    </Marco>
  );
}
