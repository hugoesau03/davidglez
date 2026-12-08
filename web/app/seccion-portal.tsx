import Image from "next/image";
import { Aparece, Palabras } from "./animaciones";
import { botonSecundario } from "./estilos";
import {
  IconoCalendario,
  IconoDocumento,
  IconoInvitados,
  IconoPalomita,
  IconoReloj,
  IconoTarjeta,
} from "./iconos";

const QUE_INCLUYE = [
  {
    icono: <IconoDocumento />,
    titulo: "Tu propuesta",
    texto: "Revísala, acéptala o pide un cambio, y guárdala en PDF.",
  },
  {
    icono: <IconoTarjeta />,
    titulo: "Tus pagos",
    texto: "Lo que llevas pagado, lo que sigue y tus recibos.",
  },
  {
    icono: <IconoInvitados />,
    titulo: "Tus invitados",
    texto: "Tu lista y quién ya confirmó, siempre al día.",
  },
  {
    icono: <IconoCalendario />,
    titulo: "Tus citas",
    texto: "Confirma con un toque o pide otra fecha.",
  },
  {
    icono: <IconoPalomita />,
    titulo: "Pendientes y avisos",
    texto: "Lo que falta por decidir y lo que queremos contarte.",
  },
  {
    icono: <IconoReloj />,
    titulo: "El programa del día",
    texto: "Cómo se vivirá cada momento, de principio a fin.",
  },
];

/** Portal del cliente, contado como parte del servicio del planeador. */
export function SeccionPortal({
  nombre,
  logoUrl,
}: {
  nombre: string;
  logoUrl?: string;
}) {
  return (
    <section id="portal" className="scroll-mt-20 py-20">
      <div className="mx-auto grid max-w-6xl items-center gap-12 px-4 lg:grid-cols-[minmax(0,1fr)_20rem]">
        <div>
          <Aparece className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-[0.2em] text-acento-texto">
              Tu portal privado
            </p>
            <h2 className="mt-5 wrap-break-word font-titulo text-2xl leading-snug sm:text-4xl">
              <Palabras texto="Todo a la mano, sin perseguir a nadie" />
            </h2>
            <p className="mt-3 text-lg leading-relaxed text-zinc-600">
              Al empezar a trabajar juntos recibes un link solo para ti y entras
              desde tu celular, sin contraseñas ni descargas. Ahí vive todo lo
              de tu celebración, y activamos lo que cada una necesita.
            </p>
          </Aparece>
          <ul className="mt-10 grid gap-x-8 gap-y-6 sm:grid-cols-2">
            {QUE_INCLUYE.map((q, i) => (
              <Aparece
                as="li"
                retardo={(i % 2) * 120}
                key={q.titulo}
                className="flex gap-4"
              >
                <span className="flex size-11 shrink-0 items-center justify-center rounded-full border border-acento text-acento-texto">
                  {q.icono}
                </span>
                <div>
                  <h3 className="font-bold">{q.titulo}</h3>
                  <p className="mt-1 text-sm leading-relaxed text-zinc-600">
                    {q.texto}
                  </p>
                </div>
              </Aparece>
            ))}
          </ul>
          <Aparece>
            <a href="#mi-evento" className={`${botonSecundario} mt-10`}>
              Ya tengo portal: pedir mi link
            </a>
          </Aparece>
        </div>

        {/* Vista ilustrativa: no son datos de ningún cliente. */}
        <Aparece
          efecto="derecha"
          retardo={200}
          className="mx-auto w-full max-w-72"
        >
          <div
            aria-hidden="true"
            className="rounded-[2.5rem] border-[6px] border-zinc-800 bg-negro p-4 text-white shadow-2xl motion-safe:animate-flotar"
          >
            <div className="flex h-12 items-center justify-center">
              {logoUrl ? (
                <Image
                  src={logoUrl}
                  alt=""
                  width={107}
                  height={40}
                  unoptimized
                  className="h-10 w-auto object-contain"
                />
              ) : (
                <span className="truncate font-titulo text-lg">{nombre}</span>
              )}
            </div>
            <p className="mt-3 font-titulo text-xl">Hola, bienvenidos</p>
            <div className="mt-4 rounded-2xl border border-acento/40 bg-white/5 p-4">
              <p className="text-xs font-bold text-acento-oscuro">
                Tu próxima cita
              </p>
              <p className="mt-1 text-sm font-semibold">Degustación</p>
              <p className="mt-3 rounded-full bg-acento-oscuro py-1.5 text-center text-xs font-bold text-sobre-acento">
                Confirmar
              </p>
            </div>
            <div className="mt-3 rounded-2xl border border-white/10 bg-white/5 p-4">
              <p className="text-xs font-bold text-acento-oscuro">Tus pagos</p>
              <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-white/15">
                <div className="h-full w-3/5 rounded-full bg-acento-oscuro" />
              </div>
            </div>
            <div className="mt-3 rounded-2xl border border-white/10 bg-white/5 p-4 text-sm">
              <p className="text-xs font-bold text-acento-oscuro">Pendientes</p>
              <p className="mt-2 flex items-center gap-2">
                <IconoPalomita className="size-4 text-acento-oscuro" /> Elegir
                menú
              </p>
              <p className="mt-1 flex items-center gap-2 text-zinc-400">
                <span className="ml-0.5 size-3 rounded-full border border-zinc-500" />
                Lista de invitados
              </p>
            </div>
            <div className="mt-4 flex justify-between px-1 text-[0.625rem] text-zinc-400">
              <span className="font-bold text-acento-oscuro">Inicio</span>
              <span>Cotización</span>
              <span>Pagos</span>
              <span>Avisos</span>
            </div>
          </div>
          <p className="mt-6 text-center text-xs text-zinc-500">
            Imagen ilustrativa
          </p>
        </Aparece>
      </div>
    </section>
  );
}
