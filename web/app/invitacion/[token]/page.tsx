import type { Metadata } from "next";
import Image from "next/image";
import { notFound } from "next/navigation";
import { cache } from "react";
import { ErrorApi, invitacion } from "@/lib/api";
import { variablesDeMarca } from "@/lib/colores";
import { hoyEnMexico, tenantDelHost, urlSegura } from "@/lib/tenant";
import { Cintas } from "../../cintas";
import { tarjeta } from "../../estilos";
import { MarcarAbierta, Respuesta } from "./respuesta";

/**
 * Invitación de un invitado, en el sitio de su planeador
 * (`<subdominio>/invitacion/<token>`): personalizada con su nombre, sus
 * lugares y el texto que le escribió el anfitrión. Guarda cuándo la abre y
 * cuándo responde.
 */

const cargar = cache(async (token: string) => {
  try {
    return await invitacion(token);
  } catch (e) {
    if (e instanceof ErrorApi && e.code === "invalid_link") return null;
    throw e;
  }
});

/** Solo en el sitio de su planeador: en otro subdominio no existe. */
async function deEsteSitio(token: string) {
  const inv = await cargar(token);
  const sitio = await tenantDelHost();
  if (!inv || !sitio || inv.tenantSubdomain !== sitio) notFound();
  return inv;
}

export async function generateMetadata({
  params,
}: { params: Promise<{ token: string }> }): Promise<Metadata> {
  const { token } = await params;
  const inv = await cargar(token);
  if (!inv) return { title: "Invitación", robots: { index: false } };
  const titulo = `${inv.guestName}, te invitamos`;
  const imagen = urlSegura(inv.heroImageUrl);
  return {
    title: `${titulo} · ${inv.tenantName}`,
    description: `${tipo(inv)} · ${fechaLarga(inv.date)}`,
    // Es personal: no se indexa.
    robots: { index: false, follow: false },
    openGraph: {
      title: titulo,
      description: `${tipo(inv)} · ${fechaLarga(inv.date)}`,
      images: imagen ? [imagen] : undefined,
    },
  };
}

const tipo = (inv: { eventTypeName?: string; eventType: string }) =>
  inv.eventTypeName ?? inv.eventType;

/** "sábado, 12 de diciembre de 2026" (la fecha del evento viaja en UTC). */
function fechaLarga(iso: string) {
  return new Intl.DateTimeFormat("es-MX", {
    weekday: "long",
    day: "numeric",
    month: "long",
    year: "numeric",
    timeZone: "UTC",
  }).format(new Date(iso));
}

function diasQueFaltan(iso: string) {
  const hoy = new Date(`${hoyEnMexico()}T00:00:00Z`).getTime();
  const dia = new Date(iso.slice(0, 10) + "T00:00:00Z").getTime();
  return Math.round((dia - hoy) / 86_400_000);
}

function textoDias(n: number) {
  if (n > 1) return `Faltan ${n} días`;
  if (n === 1) return "¡Es mañana!";
  if (n === 0) return "¡Es hoy!";
  return "Ya fue";
}

const hora = (minutos: number) =>
  `${String(Math.floor(minutos / 60)).padStart(2, "0")}:${String(minutos % 60).padStart(2, "0")}`;

/** Agregar a Google Calendar como evento de todo el día. */
function linkCalendario(inv: {
  date: string;
  place?: string;
  tenantName: string;
  eventTypeName?: string;
  eventType: string;
}) {
  const dia = inv.date.slice(0, 10).replaceAll("-", "");
  const siguiente = new Date(inv.date.slice(0, 10) + "T00:00:00Z");
  siguiente.setUTCDate(siguiente.getUTCDate() + 1);
  const fin = siguiente.toISOString().slice(0, 10).replaceAll("-", "");
  const p = new URLSearchParams({
    action: "TEMPLATE",
    text: `${tipo(inv)} · ${inv.tenantName}`,
    dates: `${dia}/${fin}`,
    ...(inv.place ? { location: inv.place } : {}),
  });
  return `https://calendar.google.com/calendar/render?${p}`;
}

export default async function PaginaInvitacion({
  params,
}: { params: Promise<{ token: string }> }) {
  const { token } = await params;
  const inv = await deEsteSitio(token);
  const portada = urlSegura(inv.heroImageUrl);
  const logo = urlSegura(inv.logoUrl);
  const dias = diasQueFaltan(inv.date);
  const respondio = inv.rsvp === "confirmado" || inv.rsvp === "noAsistira";
  const regalos = inv.giftLinks
    .map((l) => urlSegura(l))
    .filter((l): l is string => Boolean(l));

  return (
    <main
      style={variablesDeMarca(inv.primaryColor, inv.secondaryColor)}
      className="flex flex-1 flex-col bg-[#f7f5f0] text-zinc-900"
    >
      <MarcarAbierta token={token} />

      {/* Portada: la foto del planeador (o sus cintas) y el saludo. */}
      <section className="relative isolate overflow-hidden bg-negro px-4 pb-16 pt-14 text-center text-white sm:pb-24 sm:pt-20">
        {portada ? (
          <>
            <Image
              src={portada}
              alt=""
              fill
              unoptimized
              priority
              sizes="100vw"
              className="-z-10 object-cover"
            />
            <div className="absolute inset-0 -z-10 bg-gradient-to-b from-black/70 via-black/55 to-black/85" />
          </>
        ) : (
          <Cintas />
        )}
        <div className="mx-auto flex max-w-2xl flex-col items-center gap-4">
          {logo ? (
            <div className="relative h-16 w-48">
              <Image
                src={logo}
                alt={inv.tenantName}
                fill
                unoptimized
                sizes="192px"
                className="object-contain"
              />
            </div>
          ) : (
            <p className="text-sm font-bold uppercase tracking-[0.25em] text-acento-oscuro">
              {inv.tenantName}
            </p>
          )}
          <p className="mt-6 text-sm font-semibold uppercase tracking-[0.2em] text-acento-oscuro">
            Estás invitado
          </p>
          <h1 className="font-titulo text-5xl leading-[1.25] text-shadow-lg/40 sm:text-6xl motion-safe:animate-entrar">
            {inv.guestName}
          </h1>
          <p className="text-lg text-zinc-200">
            {inv.seatsAssigned > 1
              ? `Tu invitación es para ${inv.seatsAssigned} personas`
              : "Tu invitación es personal"}
          </p>
        </div>
      </section>

      <div className="relative z-10 mx-auto -mt-8 grid w-full max-w-2xl gap-5 px-4 pb-16">
        {/* Lo que el anfitrión le escribió solo a esta persona. */}
        {inv.personalMessage ? (
          <section className={`${tarjeta} p-6 text-center sm:p-8`}>
            <p className="font-titulo text-2xl leading-relaxed text-acento-texto sm:text-3xl">
              “{inv.personalMessage}”
            </p>
          </section>
        ) : null}

        <section className={`${tarjeta} grid gap-4 p-6 text-center sm:p-8`}>
          <p className="text-sm font-semibold uppercase tracking-[0.2em] text-acento-texto">
            {tipo(inv)}
          </p>
          <h2 className="font-titulo text-3xl first-letter:uppercase sm:text-4xl">
            {fechaLarga(inv.date)}
          </h2>
          <p className="text-lg font-bold">{textoDias(dias)}</p>
          {inv.place ? <p className="text-zinc-700">{inv.place}</p> : null}
          <div className="flex flex-wrap justify-center gap-3">
            {inv.place ? (
              <a
                href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(inv.place)}`}
                target="_blank"
                rel="noopener noreferrer"
                className="rounded-full border border-zinc-400 bg-white px-5 py-2.5 text-sm font-semibold hover:bg-zinc-100"
              >
                Cómo llegar
              </a>
            ) : null}
            {dias >= 0 ? (
              <a
                href={linkCalendario(inv)}
                target="_blank"
                rel="noopener noreferrer"
                className="rounded-full border border-zinc-400 bg-white px-5 py-2.5 text-sm font-semibold hover:bg-zinc-100"
              >
                Agregar al calendario
              </a>
            ) : null}
          </div>
          {inv.tableLabel ? (
            <p className="text-sm text-zinc-600">Tu mesa: {inv.tableLabel}</p>
          ) : null}
        </section>

        {inv.message ? (
          <section className={`${tarjeta} p-6 text-center sm:p-8`}>
            <p className="whitespace-pre-line text-lg leading-relaxed text-zinc-800">
              {inv.message}
            </p>
          </section>
        ) : null}

        {inv.program.length > 0 ? (
          <section className={`${tarjeta} p-6 sm:p-8`}>
            <h2 className="mb-5 text-center font-titulo text-3xl">Programa</h2>
            <ol className="grid gap-4">
              {inv.program.map((p) => (
                <li key={`${p.minuteOfDay}-${p.title}`} className="flex gap-4">
                  <span className="w-14 shrink-0 font-bold text-acento-texto">
                    {hora(p.minuteOfDay)}
                  </span>
                  <span>
                    <span className="font-semibold">{p.title}</span>
                    {p.notes ? (
                      <span className="block text-sm text-zinc-600">
                        {p.notes}
                      </span>
                    ) : null}
                  </span>
                </li>
              ))}
            </ol>
          </section>
        ) : null}

        {inv.dressCode || regalos.length > 0 ? (
          <section className={`${tarjeta} grid gap-6 p-6 text-center sm:p-8`}>
            {inv.dressCode ? (
              <div>
                <h2 className="font-titulo text-3xl">Código de vestimenta</h2>
                <p className="mt-2 text-zinc-800">{inv.dressCode}</p>
              </div>
            ) : null}
            {regalos.length > 0 ? (
              <div>
                <h2 className="font-titulo text-3xl">Mesa de regalos</h2>
                <div className="mt-3 flex flex-wrap justify-center gap-3">
                  {regalos.map((l, i) => (
                    <a
                      key={l}
                      href={l}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="rounded-full border border-zinc-400 bg-white px-5 py-2.5 text-sm font-semibold hover:bg-zinc-100"
                    >
                      {regalos.length === 1
                        ? "Ver mesa de regalos"
                        : `Mesa ${i + 1}`}
                    </a>
                  ))}
                </div>
              </div>
            ) : null}
          </section>
        ) : null}

        {/* Confirmar asistencia. */}
        <section id="confirmar" className={`${tarjeta} grid gap-5 p-6 sm:p-8`}>
          <h2 className="text-center font-titulo text-3xl">
            {respondio ? "Tu respuesta" : "¿Nos acompañas?"}
          </h2>
          {dias < 0 ? (
            <p className="text-center text-zinc-700">
              Esta celebración ya pasó. ¡Gracias por acompañarnos!
            </p>
          ) : (
            <Respuesta
              token={token}
              lugares={inv.seatsAssigned}
              pase={`/app/invitado/${token}`}
              inicial={
                respondio
                  ? {
                      asistira: inv.rsvp === "confirmado",
                      personas: inv.seatsConfirmed ?? 0,
                    }
                  : {}
              }
            />
          )}
        </section>

        <p className="pt-4 text-center text-sm text-zinc-500">
          {inv.tenantName}
        </p>
      </div>
    </main>
  );
}
