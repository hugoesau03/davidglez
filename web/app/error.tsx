"use client";

import { botonPrincipal } from "./estilos";

/** Si el servidor no responde: qué pasó y cómo seguir, sin jerga técnica. */
export default function ErrorDePagina({ reset }: { reset: () => void }) {
  return (
    <main className="flex flex-1 flex-col items-center justify-center gap-4 p-8 text-center">
      <h1 className="text-2xl font-extrabold">No pudimos cargar la página</h1>
      <p className="max-w-md text-zinc-600">
        Puede ser un problema momentáneo. Intenta de nuevo en unos segundos.
      </p>
      <button type="button" onClick={reset} className={botonPrincipal}>
        Reintentar
      </button>
    </main>
  );
}
