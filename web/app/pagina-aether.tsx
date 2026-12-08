import type { Metadata } from "next";
import type { ReactNode } from "react";
import { botonPrincipal } from "./estilos";
import {
  IconoCalendario,
  IconoCorreo,
  IconoDocumento,
  IconoDestello,
  IconoFlecha,
  IconoInvitados,
  IconoMensaje,
  IconoTarjeta,
} from "./iconos";

/**
 * Sitio de Aether en el dominio principal (y www): vende la plataforma a
 * planeadores. Cada planeador tiene su propia página en su subdominio. El
 * contacto sale de AETHER_CORREO y AETHER_WHATSAPP; sin ellos no se muestra.
 */
export const metadataAether: Metadata = {
  title: "Aether Eventos · Plataforma para planeadores de eventos",
  description:
    "Tu página web, cotizador por categorías, portal para tus clientes, invitados por WhatsApp y check-in con QR, con tu marca.",
};

const funciones: { icono: ReactNode; titulo: string; texto: string }[] = [
  {
    icono: <IconoDestello className="size-6" />,
    titulo: "Tu página con tu marca",
    texto:
      "Tu propio subdominio con tus fotos, servicios, fechas disponibles y registro de prospectos.",
  },
  {
    icono: <IconoDocumento className="size-6" />,
    titulo: "Cotizador por categorías",
    texto:
      "Tus clientes eligen opciones con foto y ven su precio al momento; tú apruebas cada cambio.",
  },
  {
    icono: <IconoTarjeta className="size-6" />,
    titulo: "Pagos y rentabilidad",
    texto:
      "Plan de pagos, recibos y recordatorios, con el margen de cada evento a la vista.",
  },
  {
    icono: <IconoInvitados className="size-6" />,
    titulo: "Invitados y check-in",
    texto:
      "Confirmación por WhatsApp, pase con QR y entrada el día del evento, aun sin señal.",
  },
  {
    icono: <IconoCalendario className="size-6" />,
    titulo: "Agenda y calendario",
    texto:
      "Citas, degustaciones y juntas con recordatorio, junto a tus eventos del mes.",
  },
  {
    icono: <IconoMensaje className="size-6" />,
    titulo: "Portal para tu cliente",
    texto:
      "Un link por evento, sin contraseñas: cotización, pagos, avisos e invitados en su celular.",
  },
];

export function PaginaAether() {
  const correo = process.env.AETHER_CORREO;
  const whatsapp = process.env.AETHER_WHATSAPP?.replace(/\D/g, "");
  const contacto = whatsapp
    ? `https://wa.me/${whatsapp}?text=${encodeURIComponent("Hola, me interesa Aether Eventos para mi negocio.")}`
    : correo
      ? `mailto:${correo}?subject=${encodeURIComponent("Aether Eventos")}`
      : null;

  return (
    <main className="flex flex-1 flex-col">
      <section className="bg-negro px-4 pb-20 pt-24 text-center text-white sm:pb-28 sm:pt-32">
        <div className="mx-auto flex max-w-3xl flex-col items-center">
          <p className="text-xs font-bold uppercase tracking-[0.2em] text-acento-oscuro sm:text-sm">
            Aether Eventos
          </p>
          <h1 className="mt-5 font-titulo text-4xl leading-[1.2] sm:text-5xl lg:text-6xl">
            Todo tu negocio de eventos, con tu marca
          </h1>
          <p className="mt-6 max-w-2xl text-lg leading-relaxed text-zinc-200">
            La plataforma para planeadores de bodas, XV años, bautizos,
            empresariales y renta de mobiliario: de la primera cotización al
            check-in del día del evento.
          </p>
          {contacto ? (
            <a
              href={contacto}
              className="group mt-10 inline-flex min-h-13 items-center justify-center gap-2 rounded-full bg-acento-oscuro px-9 py-3 font-bold text-sobre-acento shadow-lg transition hover:brightness-110 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
            >
              Quiero conocerla
              <IconoFlecha className="size-5 transition-transform motion-safe:group-hover:translate-x-1" />
            </a>
          ) : null}
        </div>
      </section>

      <section className="px-4 py-20">
        <div className="mx-auto max-w-6xl">
          <h2 className="text-center font-titulo text-3xl sm:text-4xl">
            Lo que incluye
          </h2>
          <ul className="mt-12 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {funciones.map((f) => (
              <li
                key={f.titulo}
                className="rounded-3xl border border-acento/70 bg-[#fdfdfd] p-7 shadow-sm"
              >
                <span className="flex size-12 items-center justify-center rounded-full bg-negro text-acento-oscuro">
                  {f.icono}
                </span>
                <h3 className="mt-5 text-lg font-bold">{f.titulo}</h3>
                <p className="mt-2 leading-relaxed text-zinc-600">{f.texto}</p>
              </li>
            ))}
          </ul>
        </div>
      </section>

      <section className="bg-negro px-4 py-20 text-center text-white">
        <div className="mx-auto max-w-2xl">
          <h2 className="font-titulo text-3xl sm:text-4xl">
            Tu marca al frente, siempre
          </h2>
          <p className="mt-5 leading-relaxed text-zinc-300">
            Tus clientes ven tu logo y tus colores en tu página, en su portal,
            en sus invitaciones y en cada mensaje. Aether trabaja detrás.
          </p>
          {correo ? (
            <a
              href={`mailto:${correo}`}
              className={`${botonPrincipal} mt-10 gap-2 border-acento-oscuro`}
            >
              <IconoCorreo className="size-5" />
              {correo}
            </a>
          ) : null}
        </div>
      </section>

      <footer className="px-4 py-8 text-center text-sm text-zinc-500">
        © {new Date().getFullYear()} Aether Software Solutions
      </footer>
    </main>
  );
}
