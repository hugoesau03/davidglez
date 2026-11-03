"use client";

import { useState } from "react";
import { IconoCopiar, IconoPalomita } from "./iconos";

/** Copia un dato de contacto y confirma con una palomita. */
export function BotonCopiar({ texto, que }: { texto: string; que: string }) {
  const [listo, setListo] = useState(false);
  return (
    <button
      type="button"
      aria-label={listo ? `${que} copiado` : `Copiar ${que}`}
      onClick={async () => {
        try {
          await navigator.clipboard.writeText(texto);
          setListo(true);
          setTimeout(() => setListo(false), 2000);
        } catch {
          // Sin permiso del navegador: el texto sigue visible para copiarlo.
        }
      }}
      className="flex size-11 shrink-0 cursor-pointer items-center justify-center rounded-full text-zinc-500 transition-colors hover:bg-zinc-100 hover:text-zinc-900"
    >
      {listo ? <IconoPalomita /> : <IconoCopiar />}
    </button>
  );
}
