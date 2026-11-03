"use client";

import { useState } from "react";
import type { Sitio } from "@/lib/api";
import { EspacioImagen } from "./espacio-imagen";

const TAMANOS = "(min-width: 1024px) 25vw, (min-width: 768px) 33vw, 50vw";

/** Cinco espacios llenan el mosaico sin huecos en cualquier ancho. */
const ESPACIOS = 5;
const RELLENO = [
  "Bodas",
  "XV años",
  "Bautizos",
  "Primeras comuniones",
  "Eventos empresariales",
];

/**
 * W5 · Galería: fotos de eventos, filtrables por tipo. Sin fotos todavía,
 * muestra los espacios con los tipos de evento que organiza el planeador.
 */
export function Galeria({
  fotos,
  planeador,
  tipos: tiposDelPlaneador,
}: {
  fotos: Sitio["gallery"];
  planeador: string;
  tipos: string[];
}) {
  const tipos = [
    ...new Set(fotos.flatMap((f) => (f.eventLabel ? [f.eventLabel] : []))),
  ];
  const [tipo, setTipo] = useState<string | null>(null);
  const visibles = tipo ? fotos.filter((f) => f.eventLabel === tipo) : fotos;
  const chip =
    "min-h-11 cursor-pointer rounded-full border px-5 text-sm font-semibold transition-colors";
  // La primera de cada seis va en grande para que se vea como un mosaico.
  const celda = (i: number) =>
    `group relative overflow-hidden rounded-3xl ${i % 6 === 0 ? "col-span-2 row-span-2" : ""}`;
  const malla =
    "mt-8 grid grid-flow-dense grid-cols-2 gap-3 md:grid-cols-3 lg:grid-cols-4";

  if (fotos.length === 0) {
    return (
      <ul className={malla}>
        {[...new Set([...tiposDelPlaneador, ...RELLENO])]
          .slice(0, ESPACIOS)
          .map((t, i) => (
            <li key={t} className={celda(i)}>
              <EspacioImagen
                sizes={TAMANOS}
                variante={i}
                etiqueta={t}
                acercar
                className="aspect-square h-full w-full"
              />
            </li>
          ))}
      </ul>
    );
  }

  return (
    <>
      {tipos.length > 1 ? (
        <div className="mt-6 flex flex-wrap gap-2">
          {[null, ...tipos].map((t) => (
            <button
              key={t ?? "todos"}
              type="button"
              onClick={() => setTipo(t)}
              aria-pressed={tipo === t}
              className={`${chip} ${tipo === t ? "border-acento bg-acento/20 text-zinc-900" : "border-zinc-300 bg-white text-zinc-700 hover:border-acento"}`}
            >
              {t ?? "Todos"}
            </button>
          ))}
        </div>
      ) : null}
      <ul className={malla}>
        {visibles.map((f, i) => (
          <li key={`${f.url}-${i}`} className={celda(i)}>
            <EspacioImagen
              src={f.url}
              alt={
                f.caption ??
                `${f.eventLabel ?? "Evento"} organizado por ${planeador}`
              }
              sizes={TAMANOS}
              acercar
              className="aspect-square h-full w-full"
            />
            {f.caption ? (
              <span className="absolute inset-x-0 bottom-0 bg-gradient-to-t from-black/80 to-transparent p-3 pt-8 text-sm font-medium text-white">
                {f.caption}
              </span>
            ) : null}
          </li>
        ))}
      </ul>
    </>
  );
}
