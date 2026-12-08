"use client";

import { useEffect, useRef, useState, useSyncExternalStore } from "react";
import { IconoReproducir } from "./iconos";

/**
 * Video de fondo de la portada, sin sonido. No descarga nada si la persona
 * pidió reducir movimiento o ahorrar datos: ahí se queda la foto de portada.
 */
export function VideoPortada({ src }: { src: string }) {
  const nodo = useRef<HTMLVideoElement>(null);
  const [listo, setListo] = useState(false);

  useEffect(() => {
    const conexion = navigator as Navigator & {
      connection?: { saveData?: boolean };
    };
    if (
      matchMedia("(prefers-reduced-motion: reduce)").matches ||
      conexion.connection?.saveData
    ) {
      return;
    }
    // Si el navegador bloquea la reproducción, se queda la foto.
    nodo.current?.play().catch(() => {});
  }, []);

  return (
    <video
      ref={nodo}
      src={src}
      muted
      loop
      playsInline
      preload="none"
      aria-hidden="true"
      onPlaying={() => setListo(true)}
      className={`absolute inset-0 h-full w-full object-cover transition-opacity duration-1000 ${listo ? "opacity-100" : "opacity-0"}`}
    />
  );
}

const sinCambios = () => () => {};

/** Reel con sonido y controles: solo se descarga cuando la persona le da play. */
export function Reel({
  src,
  poster,
  titulo,
}: {
  src: string;
  poster?: string;
  titulo: string;
}) {
  const nodo = useRef<HTMLVideoElement>(null);
  const [iniciado, setIniciado] = useState(false);
  // Sin JavaScript el botón no serviría; quedan los controles del navegador.
  const hidratado = useSyncExternalStore(
    sinCambios,
    () => true,
    () => false,
  );

  return (
    <div className="relative aspect-[1920/870] overflow-hidden rounded-3xl border border-acento/40 bg-black shadow-2xl">
      <video
        ref={nodo}
        src={src}
        poster={poster}
        controls={iniciado || !hidratado}
        playsInline
        preload="none"
        aria-label={titulo}
        onPlay={() => setIniciado(true)}
        className="h-full w-full object-cover"
      />
      {hidratado && !iniciado ? (
        <button
          type="button"
          onClick={() => nodo.current?.play()}
          aria-label={`Reproducir: ${titulo}`}
          className="group absolute inset-0 flex cursor-pointer items-center justify-center bg-black/25 transition-colors hover:bg-black/10 focus-visible:outline-2 focus-visible:-outline-offset-4 focus-visible:outline-white"
        >
          <span className="relative flex size-16 items-center justify-center rounded-full bg-acento-oscuro text-sobre-acento shadow-lg transition-transform motion-safe:group-hover:scale-110 sm:size-20">
            <span
              aria-hidden="true"
              className="absolute inset-0 rounded-full border border-acento motion-safe:animate-onda"
            />
            <IconoReproducir className="size-7 sm:size-8" />
          </span>
        </button>
      ) : null}
    </div>
  );
}
