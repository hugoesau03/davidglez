import Image from "next/image";
import type { ReactNode } from "react";
import { IconoDestello } from "./iconos";

const DEGRADADOS = [
  "bg-[radial-gradient(circle_at_20%_20%,color-mix(in_srgb,var(--acento)_32%,transparent),transparent_60%)]",
  "bg-[radial-gradient(circle_at_80%_30%,color-mix(in_srgb,var(--acento)_28%,transparent),transparent_60%)]",
  "bg-[radial-gradient(circle_at_50%_90%,color-mix(in_srgb,var(--acento)_30%,transparent),transparent_65%)]",
];

/**
 * Lugar para una foto. Sin foto se ve un panel decorativo con la marca (no un
 * hueco), y al cargar la foto en el panel la reemplaza sin tocar el diseño.
 * El tamaño lo da el contenedor por [className] (p. ej. un `aspect-*`).
 */
export function EspacioImagen({
  src,
  alt = "",
  sizes,
  className = "",
  variante = 0,
  icono,
  etiqueta,
  acercar = false,
}: {
  src?: string;
  alt?: string;
  sizes: string;
  className?: string;
  /** Cambia el degradado del panel para que no se vean todos iguales. */
  variante?: number;
  icono?: ReactNode;
  etiqueta?: string;
  /** Acerca la foto al pasar el cursor (el grupo lo pone el padre). */
  acercar?: boolean;
}) {
  return (
    <div className={`relative overflow-hidden bg-negro ${className}`}>
      {src ? (
        <Image
          src={src}
          alt={alt}
          fill
          unoptimized
          loading="lazy"
          sizes={sizes}
          className={`object-cover transition-transform duration-700 ease-out ${acercar ? "motion-safe:group-hover:scale-105" : ""}`}
        />
      ) : (
        <div
          aria-hidden="true"
          className={`absolute inset-0 flex flex-col items-center justify-center gap-2 text-center text-acento-oscuro ${DEGRADADOS[variante % DEGRADADOS.length]}`}
        >
          <span
            className={`transition-transform duration-700 ease-out ${acercar ? "motion-safe:group-hover:scale-125 motion-safe:group-hover:rotate-12" : ""}`}
          >
            {icono ?? <IconoDestello className="size-9" />}
          </span>
          {etiqueta ? (
            <span className="px-3 font-titulo text-lg text-white sm:text-xl">
              {etiqueta}
            </span>
          ) : null}
        </div>
      )}
    </div>
  );
}
