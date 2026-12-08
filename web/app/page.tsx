import { Fragment, type ReactNode } from "react";
import Image from "next/image";
import type { Metadata } from "next";
import { fechasOcupadas } from "@/lib/api";
import {
  cargarPlaneador,
  tenantDelHost,
  hoyEnMexico,
  linkDeRed,
  nombreTipoEvento,
  origenDelSitio,
  urlSegura,
} from "@/lib/tenant";
import { Aparece, Contador, Palabras } from "./animaciones";
import { Cintas } from "./cintas";
import { EspacioImagen } from "./espacio-imagen";
import {
  botonPrincipal,
  brillo,
  crecer,
  paralaje,
  tarjeta,
  trazar,
} from "./estilos";
import { FormularioRegistro } from "./formulario-registro";
import { Galeria } from "./galeria";
import {
  IconoCorreo,
  IconoDestello,
  IconoEstrella,
  IconoFacebook,
  IconoFlecha,
  IconoInstagram,
  IconoWhatsapp,
  IconoTelefono,
  IconoUbicacion,
} from "./iconos";
import { hayContacto, linkWhatsapp, Marco } from "./marco";
import { MiEvento } from "./mi-evento";
import { metadataAether, PaginaAether } from "./pagina-aether";
import { SeccionPortal } from "./seccion-portal";
import { Reel, VideoPortada } from "./video";

export async function generateMetadata(): Promise<Metadata> {
  if (!(await tenantDelHost())) return metadataAether;
  const { datos, contenido } = await cargarPlaneador();
  const descripcion =
    contenido.subheadline ??
    `${datos.tenantName}: planeación de bodas, XV años y eventos a tu medida.`;
  const imagen = urlSegura(contenido.heroImageUrl);
  return {
    metadataBase: new URL(await origenDelSitio()),
    title: `${datos.tenantName} · Planeación de eventos`,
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

// Dos columnas desde escritorio; en celular se apilan con el título primero.
const textoYContenido =
  "mx-auto grid max-w-6xl gap-10 px-4 lg:grid-cols-[2fr_3fr] lg:gap-16";
const contenidoYTexto =
  "mx-auto grid max-w-6xl gap-10 px-4 lg:grid-cols-[3fr_2fr] lg:gap-16";
/** El título acompaña mientras se recorre la columna de al lado. */
const tituloFijo = "lg:sticky lg:top-28 lg:self-start";

/** Título de sección con antetítulo dorado. */
/**
 * Dirección como la entiende Google Maps: sin "Calle" ni "C.P.", que lo
 * confunden y lo hacen caer en el centro de la ciudad.
 */
function consultaMapa(direccion: string) {
  return `${direccion
    .replace(/C\.?\s?P\.?\s*\d{4,5},?\s*/i, "")
    .replace(/^\s*calle\s+/i, "")
    .trim()}, México`;
}

/** Tarjeta grande de un medio de contacto (WhatsApp, teléfono, Instagram). */
function TarjetaContacto({
  href,
  externo = false,
  destacada = false,
  icono,
  etiqueta,
  valor,
  accion,
}: {
  href: string;
  externo?: boolean;
  destacada?: boolean;
  icono: ReactNode;
  etiqueta: string;
  valor: string;
  accion: string;
}) {
  return (
    <a
      href={href}
      {...(externo ? { target: "_blank", rel: "noopener noreferrer" } : {})}
      className={`group flex h-full flex-col items-center rounded-3xl border p-8 text-center transition duration-300 motion-safe:hover:-translate-y-1 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white ${
        destacada
          ? "border-acento bg-marca text-sobre-marca shadow-2xl"
          : "border-white/15 bg-white/5 hover:border-acento hover:bg-white/10"
      }`}
    >
      <span
        className={`flex size-16 items-center justify-center rounded-full border ${
          destacada
            ? "border-current/30 bg-white/10"
            : "border-acento/60 text-acento-oscuro"
        }`}
      >
        {icono}
      </span>
      <span className="mt-5 text-xs font-bold uppercase tracking-[0.2em] opacity-80">
        {etiqueta}
      </span>
      <span className="mt-2 text-xl font-bold break-all sm:text-2xl">
        {valor}
      </span>
      <span className="mt-6 inline-flex min-h-11 items-center gap-2 rounded-full border border-current/40 px-6 text-sm font-semibold transition-colors group-hover:bg-white/10">
        {accion}
        <IconoFlecha className="size-4 transition-transform motion-safe:group-hover:translate-x-1" />
      </span>
    </a>
  );
}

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
    <Aparece
      className={centrado ? "mx-auto max-w-2xl text-center" : "max-w-2xl"}
    >
      <p
        className={`text-xs font-bold uppercase tracking-[0.2em] ${oscuro ? "text-acento-oscuro" : "text-acento-texto"}`}
      >
        {antes}
      </p>
      <Aparece
        efecto="linea"
        retardo={250}
        className={`mt-3 h-px w-14 bg-acento ${centrado ? "mx-auto" : "origin-left"}`}
      />
      <h2
        className={`mt-2 wrap-break-word font-titulo text-2xl leading-snug sm:text-4xl ${oscuro ? "text-white" : ""}`}
      >
        <Palabras texto={texto} />
      </h2>
      {apoyo ? (
        <p
          className={`mt-3 whitespace-pre-line text-lg leading-relaxed ${oscuro ? "text-zinc-300" : "text-zinc-600"}`}
        >
          {apoyo}
        </p>
      ) : null}
    </Aparece>
  );
}

export default async function Inicio({
  searchParams,
}: {
  searchParams: Promise<{
    categoria?: string;
    fecha?: string;
    utm_source?: string;
  }>;
}) {
  // El dominio principal (y www) es el sitio de Aether, no de un planeador.
  if (!(await tenantDelHost())) return <PaginaAether />;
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
  const videoPortada = urlSegura(contenido.heroVideoUrl);
  const reel = urlSegura(contenido.reelUrl);
  const sobreFoto = urlSegura(contenido.aboutImageUrl);
  const celebraciones = contenido.celebrations.filter((c) => urlSegura(c.url));
  const whatsapp = linkWhatsapp(contenido);
  const nombres = [...new Set(lista.map((c) => c.name))];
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

  const contacto =
    "flex min-h-12 items-center gap-3 transition-colors hover:text-white";
  const icono = "text-acento-oscuro";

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
        className="relative overflow-clip bg-negro text-white [.js-animar:has(#pantalla-carga:not([data-saliendo]))_&_*]:[animation-play-state:paused]"
      >
        {portada || videoPortada ? (
          <>
            <div className={`absolute inset-x-0 -inset-y-[15%] ${paralaje}`}>
              {portada ? (
                <Image
                  src={portada}
                  alt=""
                  fill
                  priority
                  unoptimized
                  sizes="100vw"
                  className="object-cover motion-safe:animate-acercar"
                />
              ) : null}
              {videoPortada ? <VideoPortada src={videoPortada} /> : null}
            </div>
            {videoPortada ? (
              <>
                {/* Con video se aclara el velo para que se vea, y la sombra se
                    concentra detrás del texto para no perder contraste. */}
                <div className="absolute inset-0 bg-gradient-to-b from-black/60 via-black/20 to-black/80" />
                <div className="absolute inset-0 bg-[radial-gradient(ellipse_60%_50%_at_50%_50%,rgb(0_0_0/0.5),transparent)]" />
              </>
            ) : (
              <div className="absolute inset-0 bg-gradient-to-b from-black/70 via-black/60 to-black/85" />
            )}
          </>
        ) : (
          <Cintas />
        )}
        <div className="relative mx-auto flex max-w-4xl flex-col items-center px-4 pb-20 pt-32 text-center sm:pb-32 sm:pt-44">
          {contenido.eventTypes.length > 0 ? (
            <p className="text-xs font-bold uppercase leading-relaxed tracking-[0.2em] text-acento-oscuro text-shadow-md/60 motion-safe:animate-entrar sm:text-sm">
              {contenido.eventTypes
                .map((t) => nombreTipoEvento(t, contenido.eventTypeNames))
                .join(" · ")}
            </p>
          ) : null}
          <h1 className="mt-4 wrap-break-word text-shadow-lg/40 font-titulo text-4xl leading-[1.2] sm:text-5xl lg:text-6xl">
            {(
              contenido.headline ??
              "Experiencias a la altura de lo que imaginas"
            )
              .split(/\s+/)
              .map((palabra, i) => (
                <Fragment key={`${palabra}-${i}`}>
                  <span
                    className="inline-block motion-safe:animate-entrar"
                    style={{ animationDelay: `${150 + i * 90}ms` }}
                  >
                    {palabra}
                  </span>{" "}
                </Fragment>
              ))}
          </h1>
          <p className="mt-6 max-w-2xl text-lg leading-relaxed text-zinc-100 text-shadow-md/50 [animation-delay:600ms] motion-safe:animate-entrar sm:text-xl">
            {contenido.subheadline ??
              `${datos.tenantName} cuida cada detalle para que tú solo vivas el momento.`}
          </p>
          <div className="mt-10 flex w-full flex-col justify-center gap-3 [animation-delay:750ms] motion-safe:animate-entrar sm:w-auto sm:flex-row">
            <a
              href="#registro"
              className={`${brillo} group inline-flex min-h-13 items-center justify-center gap-2 rounded-full bg-acento-oscuro px-9 py-3 font-bold text-sobre-acento shadow-lg transition hover:brightness-110 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white`}
            >
              Diseñemos la tuya{" "}
              <IconoFlecha className="size-5 transition-transform motion-safe:group-hover:translate-x-1" />
            </a>
            <a
              href="#galeria"
              className="inline-flex min-h-13 items-center justify-center gap-2 rounded-full border border-white/40 px-9 py-3 font-semibold text-white transition-colors hover:bg-white/10 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
            >
              Descubre nuestro trabajo
            </a>
          </div>
          {contenido.eventsDone || contenido.rating ? (
            <dl className="mt-14 flex justify-center gap-12 text-sm text-zinc-200 text-shadow-md/60 [animation-delay:900ms] motion-safe:animate-entrar">
              {contenido.eventsDone ? (
                <div className="flex flex-col-reverse gap-1">
                  <dt>Celebraciones creadas</dt>
                  <dd className="text-3xl font-extrabold text-acento-oscuro">
                    <Contador valor={contenido.eventsDone} />
                  </dd>
                </div>
              ) : null}
              {contenido.rating ? (
                <div className="flex flex-col-reverse gap-1">
                  <dt>Calificación</dt>
                  <dd className="flex items-center justify-center gap-1 text-3xl font-extrabold text-acento-oscuro">
                    <Contador valor={contenido.rating} decimales={1} />
                    <IconoEstrella className="size-5" />
                  </dd>
                </div>
              ) : null}
            </dl>
          ) : null}
        </div>
        <a
          href={contenido.about || sobreFoto ? "#nosotros" : "#galeria"}
          aria-label="Bajar a la siguiente sección"
          className="absolute bottom-2 left-1/2 flex min-h-14 min-w-11 -translate-x-1/2 justify-center [animation-delay:1200ms] motion-safe:animate-entrar"
        >
          <span className="h-12 w-px overflow-hidden bg-white/25">
            <span className="block h-full w-full bg-acento-oscuro motion-safe:animate-gotear" />
          </span>
        </a>
      </section>

      {/* Sobre nosotros */}
      {contenido.about || sobreFoto ? (
        <section id="nosotros" className="scroll-mt-20 bg-[#fdfdfd] py-20">
          <div className="mx-auto grid max-w-6xl items-center gap-12 px-4 md:grid-cols-2">
            <div className="relative mx-auto w-full max-w-md">
              <Aparece
                efecto="marco"
                retardo={500}
                className="absolute -bottom-4 -right-4 h-full w-full rounded-3xl border-2 border-acento"
              />
              <Aparece efecto="cortina" className="relative">
                <EspacioImagen
                  src={sobreFoto}
                  alt={`Equipo de ${datos.tenantName}`}
                  sizes="(min-width: 768px) 40vw, 100vw"
                  className="aspect-[4/5] rounded-3xl"
                />
              </Aparece>
            </div>
            <Titulo
              antes={`Sobre ${datos.tenantName}`}
              texto="Nada se deja al azar"
              apoyo={contenido.about}
            />
          </div>
        </section>
      ) : null}

      {/* Lo que distingue al planeador */}
      {contenido.values.length > 0 ? (
        <section className="bg-negro py-20 text-white">
          <div className="mx-auto max-w-6xl px-4">
            <Titulo
              centrado
              oscuro
              antes="Nuestra esencia"
              texto="Lo que nos distingue"
            />
            <ul className="mt-12 grid gap-5 sm:grid-cols-2 lg:grid-cols-4">
              {contenido.values.map((v, i) => (
                <Aparece
                  as="li"
                  retardo={(i % 4) * 120}
                  key={`${v.title}-${i}`}
                  className="rounded-3xl border border-acento/40 bg-white/5 p-7"
                >
                  <IconoDestello className="size-7 text-acento-oscuro" />
                  <h3 className="mt-4 font-titulo text-xl">{v.title}</h3>
                  <p className="mt-2 leading-relaxed text-zinc-300">{v.text}</p>
                </Aparece>
              ))}
            </ul>
          </div>
        </section>
      ) : null}

      {/* Lo que celebramos */}
      {celebraciones.length > 0 ? (
        <section className="bg-[#f3f3f3] py-20">
          <div className={contenidoYTexto}>
            <div className={`${tituloFijo} lg:order-2`}>
              <Titulo
                antes="Celebraciones"
                texto="Cada ocasión merece lo suyo"
                apoyo="Cada ocasión tiene su propio carácter, y así la diseñamos: con lo que la hace distinta y con lo que tú quieres que se recuerde de ella."
              />
            </div>
            <ul className="flex flex-wrap justify-center gap-3 sm:gap-5">
              {celebraciones.map((c, i) => (
                <Aparece
                  as="li"
                  efecto="cortina"
                  retardo={(i % 4) * 110}
                  key={`${c.url}-${i}`}
                  className="w-full min-[360px]:w-[calc(50%-0.375rem)] sm:w-[calc(50%-0.625rem)]"
                >
                  <a
                    href="#registro"
                    className={`${tarjeta} group flex h-full flex-col overflow-hidden transition duration-300 hover:shadow-xl motion-safe:hover:-translate-y-1 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-acento-texto`}
                  >
                    <EspacioImagen
                      src={urlSegura(c.url)}
                      sizes="(min-width: 1152px) 345px, 50vw"
                      acercar
                      className="aspect-[4/5]"
                    />
                    <span className="flex flex-1 flex-col p-4 sm:p-5">
                      <span className="font-titulo text-lg sm:text-2xl">
                        {c.eventLabel}
                      </span>
                      {c.caption ? (
                        <span className="mt-2 text-sm leading-relaxed text-zinc-600">
                          {c.caption}
                        </span>
                      ) : null}
                    </span>
                  </a>
                </Aparece>
              ))}
            </ul>
          </div>
        </section>
      ) : null}

      {/* Video de los eventos */}
      {reel ? (
        <section className="bg-negro py-20">
          <div className="mx-auto max-w-5xl px-4">
            <Titulo
              centrado
              oscuro
              antes="En movimiento"
              texto="Siéntelo antes de vivirlo"
              apoyo="Un minuto dice más que cualquier descripción: la luz, la música y la emoción de una celebración real."
            />
            <Aparece className="mt-10">
              <div className={crecer}>
                <Reel
                  src={reel}
                  poster={portada}
                  titulo={`Video de ${datos.tenantName}`}
                />
              </div>
            </Aparece>
          </div>
        </section>
      ) : null}

      {/* W5 · Galería */}
      <section id="galeria" className="scroll-mt-20 py-20">
        <div className="mx-auto max-w-6xl px-4">
          <Titulo
            antes="Galería"
            texto="Momentos que hablan por nosotros"
            apoyo="Cada montaje nace de una idea distinta y se construye a la medida de quien la imaginó. Toca cualquier foto para verla en grande."
          />
          <div>
            <Galeria
              planeador={datos.tenantName}
              fotos={contenido.gallery.filter((f) => urlSegura(f.url))}
              tipos={(contenido.eventTypes.length > 0
                ? contenido.eventTypes
                : ["boda", "xv_anos", "bautizo", "empresarial"]
              ).map((t) => nombreTipoEvento(t, contenido.eventTypeNames))}
            />
          </div>
          <Aparece className="mt-12 text-center">
            <p className="font-titulo text-xl sm:text-2xl">
              ¿Te imaginas algo así para ti?
            </p>
            <a href="#registro" className={`${botonPrincipal} mt-6`}>
              Cuéntanos qué imaginas
            </a>
          </Aparece>
        </div>
      </section>

      {/* Banda con foto */}
      <section className="relative overflow-clip bg-negro text-white">
        <div className={`absolute inset-x-0 -inset-y-[15%] ${paralaje}`}>
          <EspacioImagen
            src={urlSegura(contenido.bannerImageUrl)}
            sizes="100vw"
            variante={2}
            icono={<span />}
            className="h-full w-full"
          />
        </div>
        <div className="absolute inset-0 bg-black/55" />
        <Aparece className="relative mx-auto max-w-3xl px-4 py-24 text-center sm:py-32">
          <p className="font-titulo text-2xl leading-snug sm:text-4xl">
            <Palabras texto="Al final, lo que permanece es cómo te hizo sentir" />
          </p>
          <p className="mx-auto mt-5 max-w-xl text-lg leading-relaxed text-zinc-200">
            Por eso pensamos en cada momento: cómo llegan tus invitados, qué ven
            al entrar, qué suena de fondo y qué se llevan al irse.
          </p>
          <a
            href="#registro"
            className="mt-8 inline-flex min-h-13 items-center rounded-full border border-white/60 px-9 py-3 font-semibold transition-colors hover:bg-white hover:text-negro focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
          >
            Cuéntanos qué imaginas
          </a>
        </Aparece>
      </section>

      {/* Forma de trabajar */}
      {contenido.process.length > 0 ? (
        <section className="bg-[#fdfdfd] py-20">
          <div className={textoYContenido}>
            <div className={tituloFijo}>
              <Titulo
                antes="Nuestra forma de trabajar"
                texto="De la primera idea al último brindis"
                apoyo="Así se ve el camino contigo: claro, acompañado y sin que tengas que perseguir a nadie."
              />
            </div>
            <ol>
              {contenido.process.map((p, i) => (
                <Aparece
                  as="li"
                  retardo={100}
                  key={`${p.title}-${i}`}
                  className="relative flex gap-5 pb-10 last:pb-0 sm:gap-7"
                >
                  {i < contenido.process.length - 1 ? (
                    <div
                      aria-hidden="true"
                      className={`absolute bottom-0 left-[27.5px] top-14 w-px origin-top bg-acento ${trazar}`}
                    />
                  ) : null}
                  <span className="flex size-14 shrink-0 items-center justify-center rounded-full border border-acento bg-[#fdfdfd] font-titulo text-xl text-acento-texto">
                    {i + 1}
                  </span>
                  <div className="min-w-0 pt-3">
                    <h3 className="font-titulo text-xl">{p.title}</h3>
                    <p className="mt-2 leading-relaxed text-zinc-600">
                      {p.text}
                    </p>
                  </div>
                </Aparece>
              ))}
            </ol>
          </div>
        </section>
      ) : null}

      <SeccionPortal
        nombre={datos.tenantName}
        logoUrl={urlSegura(datos.logoUrl)}
      />

      {/* W1 · Reseñas */}
      {contenido.reviews.length > 0 ? (
        <section className="bg-negro py-20">
          <div className="mx-auto max-w-6xl px-4">
            <Titulo
              centrado
              oscuro
              antes="Reseñas"
              texto="En palabras de quienes lo vivieron"
              apoyo="Lo que más nos enorgullece es lo que nuestros clientes cuentan después."
            />
            <ul className="mt-12 flex flex-wrap justify-center gap-5">
              {contenido.reviews.map((r, i) => (
                <Aparece
                  as="li"
                  retardo={(i % 3) * 120}
                  key={`${r.author}-${r.text.slice(0, 20)}`}
                  className="flex w-full flex-col rounded-3xl border border-acento/40 bg-white/5 p-7 md:w-[calc(50%-0.625rem)] lg:w-[calc((100%-2.5rem)/3)]"
                >
                  <blockquote className="flex-1 text-lg leading-relaxed text-zinc-100">
                    “{r.text}”
                  </blockquote>
                  <p className="mt-5 font-bold text-white">{r.author}</p>
                  {r.eventLabel ? (
                    <p className="text-sm text-acento-oscuro">{r.eventLabel}</p>
                  ) : null}
                </Aparece>
              ))}
            </ul>
          </div>
        </section>
      ) : null}

      {/* W3 y W4 · Fecha y datos de contacto */}
      <section
        id="registro"
        className="relative scroll-mt-20 overflow-hidden bg-negro px-4 py-20"
      >
        <Cintas />
        <div className="relative mx-auto max-w-6xl">
          <Titulo
            centrado
            oscuro
            antes="Tu fecha"
            texto="Cuéntanos qué imaginas"
            apoyo="Elige el día y déjanos tus datos. Nos ponemos en contacto contigo para platicarlo y preparar tu portal privado."
          />
          <Aparece className={`${tarjeta} mt-10 p-5 shadow-2xl sm:p-10`}>
            <FormularioRegistro
              key={`${fechaInicial}-${categoriaInicial}`}
              planeador={datos.tenantName}
              tipos={contenido.eventTypeOptions}
              avisoUrl={urlSegura(datos.privacyNoticeUrl)}
              hoy={hoy}
              ocupadas={ocupadas.map((f) => f.slice(0, 10))}
              categoriaInicial={categoriaInicial}
              fechaInicial={fechaInicial}
              origen={parametros.utm_source?.slice(0, 60)}
            />
          </Aparece>
        </div>
      </section>

      {/* W5 · Preguntas */}
      {contenido.faq.length > 0 ? (
        <section id="preguntas" className="scroll-mt-20 py-20">
          <div className={textoYContenido}>
            <div className={tituloFijo}>
              <Titulo
                antes="Preguntas"
                texto="Antes de empezar"
                apoyo="Lo que suelen preguntarnos en la primera plática. Si te queda alguna duda, escríbenos y lo platicamos."
              />
            </div>
            <div className="grid content-start gap-3">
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
                  <p className="pb-3 pl-7 pt-1 leading-relaxed text-zinc-700 motion-safe:group-open:animate-desplegar">
                    {f.answer}
                  </p>
                </details>
              ))}
            </div>
          </div>
        </section>
      ) : null}

      {/* W5 · Contacto y W6 · Mi evento */}
      {hayContacto(contenido) ? (
        <section
          id="contacto"
          className="relative scroll-mt-20 overflow-clip bg-negro py-20 text-white sm:py-28"
        >
          <div
            aria-hidden="true"
            className="pointer-events-none absolute -top-40 left-1/2 size-[36rem] -translate-x-1/2 rounded-full bg-acento/20 blur-3xl"
          />
          <div className="relative mx-auto max-w-6xl px-4">
            <Titulo
              antes="Contacto"
              texto="Hablemos de lo que imaginas"
              apoyo="Escríbenos, llámanos o síguenos. Nos encanta escuchar ideas nuevas, sean para una reunión pequeña o para una gran producción."
              centrado
              oscuro
            />
            <ul className="mt-12 grid gap-5 md:grid-cols-3">
              {whatsapp ? (
                <Aparece as="li" className="md:order-2">
                  <TarjetaContacto
                    href={whatsapp}
                    externo
                    destacada
                    icono={<IconoWhatsapp className="size-7" />}
                    etiqueta="WhatsApp"
                    valor={contenido.whatsapp ?? ""}
                    accion="Escríbenos"
                  />
                </Aparece>
              ) : null}
              {contenido.phone ? (
                <Aparece as="li" retardo={120} className="md:order-1">
                  <TarjetaContacto
                    href={`tel:${contenido.phone.replace(/[^\d+]/g, "")}`}
                    icono={<IconoTelefono className="size-7" />}
                    etiqueta="Teléfono"
                    valor={contenido.phone}
                    accion="Llámanos"
                  />
                </Aparece>
              ) : null}
              {contenido.instagram ? (
                <Aparece as="li" retardo={240} className="md:order-3">
                  <TarjetaContacto
                    href={linkDeRed("instagram", contenido.instagram)}
                    externo
                    icono={<IconoInstagram className="size-7" />}
                    etiqueta="Instagram"
                    valor={contenido.instagram}
                    accion="Síguenos"
                  />
                </Aparece>
              ) : null}
            </ul>
            {contenido.address ? (
              <Aparece className="mt-12 overflow-hidden rounded-3xl border border-white/15 bg-white/5">
                <iframe
                  title={`Mapa: ${contenido.address}`}
                  src={`https://www.google.com/maps?q=${encodeURIComponent(contenido.mapCoords ?? consultaMapa(contenido.address))}&z=17&output=embed`}
                  loading="lazy"
                  referrerPolicy="no-referrer-when-downgrade"
                  className="block h-72 w-full border-0 sm:h-96"
                />
                <div className="flex flex-col items-start justify-between gap-4 p-6 sm:flex-row sm:items-center">
                  <p className="flex items-start gap-3 text-white/90">
                    <IconoUbicacion className={`mt-0.5 size-5 ${icono}`} />
                    {contenido.address}
                  </p>
                  <a
                    href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(contenido.mapCoords ?? consultaMapa(contenido.address))}`}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-flex min-h-11 shrink-0 items-center gap-2 rounded-full border border-white/40 px-6 text-sm font-semibold transition-colors hover:bg-white/10 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
                  >
                    Cómo llegar <IconoFlecha className="size-4" />
                  </a>
                </div>
              </Aparece>
            ) : null}
            {contenido.email || contenido.facebook ? (
              <Aparece className="mt-10 flex flex-wrap justify-center gap-x-8 gap-y-2 text-white/80">
                {contenido.email ? (
                  <a
                    href={`mailto:${contenido.email}`}
                    className={`${contacto} min-w-0 break-all`}
                  >
                    <IconoCorreo className={`size-5 ${icono}`} />
                    {contenido.email}
                  </a>
                ) : null}
                {contenido.facebook ? (
                  <a
                    href={linkDeRed("facebook", contenido.facebook)}
                    target="_blank"
                    rel="noopener noreferrer"
                    className={contacto}
                  >
                    <IconoFacebook className={`size-5 ${icono}`} />
                    {contenido.facebook}
                  </a>
                ) : null}
              </Aparece>
            ) : null}
          </div>
        </section>
      ) : null}
      <section
        id="mi-evento"
        className="scroll-mt-24 border-t border-zinc-200 bg-[#f3f3f3] py-10"
      >
        <div className="mx-auto grid max-w-6xl items-center gap-6 px-4 sm:grid-cols-2 lg:gap-16">
          <div>
            <h2 className="font-bold">¿Ya estás con nosotros?</h2>
            <p className="mt-1 text-sm leading-relaxed text-zinc-600">
              Te mandamos por WhatsApp el link de tu portal.
            </p>
          </div>
          <MiEvento />
        </div>
      </section>
    </Marco>
  );
}
