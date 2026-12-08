import { tarjeta } from "./estilos";

/** Bloque gris que late mientras carga (quieto con "reducir movimiento"). */
function Bloque({ className }: { className: string }) {
  return (
    <div
      className={`rounded-full bg-zinc-200 motion-safe:animate-pulse ${className}`}
    />
  );
}

/** Tarjeta de carga con la forma de las tarjetas reales. */
function TarjetaCarga() {
  return (
    <li className={`${tarjeta} overflow-hidden`}>
      <div className="aspect-4/3 bg-zinc-200 motion-safe:animate-pulse" />
      <div className="grid gap-3 p-6">
        <Bloque className="h-5 w-2/3" />
        <Bloque className="h-3 w-1/2" />
      </div>
    </li>
  );
}

/**
 * Esqueleto de una página del planeador: portada oscura con su título y
 * botones, y una sección de tarjetas. Se anuncia como "Cargando".
 */
export function EsqueletoPagina({ portada = true }: { portada?: boolean }) {
  return (
    <main className="flex flex-1 flex-col" aria-busy="true">
      <p className="sr-only" role="status">
        Cargando
      </p>
      {portada ? (
        <section className="bg-negro px-4 pb-20 pt-32 sm:pb-32 sm:pt-44">
          <div className="mx-auto flex max-w-4xl flex-col items-center gap-5">
            <div className="h-3 w-56 rounded-full bg-white/15 motion-safe:animate-pulse" />
            <div className="h-10 w-full max-w-xl rounded-full bg-white/15 motion-safe:animate-pulse sm:h-14" />
            <div className="h-10 w-4/5 max-w-md rounded-full bg-white/15 motion-safe:animate-pulse sm:h-14" />
            <div className="mt-4 h-4 w-full max-w-lg rounded-full bg-white/10 motion-safe:animate-pulse" />
            <div className="mt-6 flex w-full flex-col justify-center gap-3 sm:w-auto sm:flex-row">
              <div className="h-13 rounded-full bg-acento-oscuro/40 motion-safe:animate-pulse sm:w-56" />
              <div className="h-13 rounded-full border border-white/20 sm:w-56" />
            </div>
          </div>
        </section>
      ) : null}
      <section className="px-4 py-20">
        <div className="mx-auto max-w-6xl">
          <Bloque className="h-3 w-24" />
          <Bloque className="mt-5 h-9 w-full max-w-sm" />
          <Bloque className="mt-4 h-4 w-full max-w-lg" />
          <ul className="mt-12 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            <TarjetaCarga />
            <TarjetaCarga />
            <TarjetaCarga />
          </ul>
        </div>
      </section>
    </main>
  );
}
