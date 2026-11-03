"use client";

import Image from "next/image";
import { useState } from "react";
import type { Sitio } from "@/lib/api";

/** W5 · Galería: fotos de eventos realizados, filtrables por tipo de evento. */
export function Galeria({
  fotos,
  planeador,
}: {
  fotos: Sitio["gallery"];
  planeador: string;
}) {
  const tipos = [
    ...new Set(fotos.flatMap((f) => (f.eventLabel ? [f.eventLabel] : []))),
  ];
  const [tipo, setTipo] = useState<string | null>(null);
  const visibles = tipo ? fotos.filter((f) => f.eventLabel === tipo) : fotos;
  const chip =
    "min-h-11 cursor-pointer rounded-full border px-5 text-sm font-semibold transition-colors";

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
      <ul className="mt-8 grid grid-cols-2 gap-3 md:grid-cols-3 lg:grid-cols-4">
        {visibles.map((f, i) => (
          <li
            key={`${f.url}-${i}`}
            className="group relative aspect-square overflow-hidden rounded-3xl bg-zinc-200"
          >
            <Image
              src={f.url}
              alt={
                f.caption ??
                `${f.eventLabel ?? "Evento"} organizado por ${planeador}`
              }
              fill
              unoptimized
              loading="lazy"
              sizes="(min-width: 1024px) 25vw, (min-width: 768px) 33vw, 50vw"
              className="object-cover transition-transform duration-300 motion-safe:group-hover:scale-105"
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
