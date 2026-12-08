"use client";

import Image from "next/image";
import { useRef, useState } from "react";
import type { Sitio } from "@/lib/api";
import { Aparece } from "./animaciones";
import { EspacioImagen } from "./espacio-imagen";
import {
  IconoAtras,
  IconoCerrar,
  IconoFlecha,
  IconoReproducir,
} from "./iconos";

const TAMANOS = "(min-width: 768px) 25vw, 50vw";

/** Cinco espacios llenan el mosaico sin huecos en cualquier ancho. */
const ESPACIOS = 5;
const RELLENO = [
  "Bodas",
  "XV años",
  "Bautizos",
  "Primeras comuniones",
  "Eventos empresariales",
];

type Foto = Sitio["gallery"][number];
/** Un cuadro de la galería: una publicación con una o varias fotos o videos. */
type Cuadro = { clave: string; fotos: Foto[]; tipo?: string };

const esVideo = (url: string) => /\.(mp4|webm|mov)(\?|#|$)/i.test(url);

/** Junta las fotos de la misma publicación en un cuadro, en el orden en que aparecen. */
function agrupar(fotos: Foto[]): Cuadro[] {
  const cuadros: Cuadro[] = [];
  const porAlbum = new Map<string, Cuadro>();
  fotos.forEach((f, i) => {
    const existente = f.album ? porAlbum.get(f.album) : undefined;
    if (existente) {
      existente.fotos.push(f);
      existente.tipo ??= f.eventLabel;
      return;
    }
    const nuevo = {
      clave: f.album ?? `${f.url}-${i}`,
      fotos: [f],
      tipo: f.eventLabel,
    };
    if (f.album) porAlbum.set(f.album, nuevo);
    cuadros.push(nuevo);
  });
  return cuadros;
}

/** Portada que acompaña a un video: `video.mp4` → `video.poster.jpg`. */
const portadaDeVideo = (url: string) =>
  url.replace(/\.(mp4|webm|mov)((\?|#).*)?$/i, ".poster.jpg");

/**
 * Qué cuadros van en grande (2×2). Se arman bloques que llenan filas
 * completas en 4 columnas (y en 2), para que nunca quede uno suelto al final:
 * 5 cuadros (uno grande y cuatro chicos), 2 (los dos grandes) o 4 (una fila).
 */
function cuadrosGrandes(n: number) {
  const k = Math.floor(n / 5);
  const bloques =
    n % 5 === 0
      ? Array<number>(k).fill(5)
      : n % 5 === 4
        ? [...Array<number>(k).fill(5), 4]
        : n % 5 === 2
          ? [...Array<number>(k).fill(5), 2]
          : n % 5 === 1 && n >= 6
            ? [...Array<number>(k - 1).fill(5), 2, 4]
            : n % 5 === 3 && n >= 8
              ? [...Array<number>(k - 1).fill(5), 4, 4]
              : [n];
  const grandes = new Set<number>();
  let inicio = 0;
  let cincos = 0;
  for (const b of bloques) {
    // El grande de los bloques de cinco va a la izquierda y a la derecha, alternado.
    if (b === 5) grandes.add(inicio + (cincos++ % 2 === 0 ? 0 : 2));
    if (b === 2) [inicio, inicio + 1].forEach((i) => grandes.add(i));
    inicio += b;
  }
  return grandes;
}

/** Portada del cuadro: la primera foto, o la portada del video si no hay fotos. */
function Portada({ cuadro, alt }: { cuadro: Cuadro; alt: string }) {
  const foto = cuadro.fotos.find((f) => !esVideo(f.url));
  return (
    <EspacioImagen
      src={foto?.url ?? portadaDeVideo(cuadro.fotos[0].url)}
      alt={alt}
      sizes={TAMANOS}
      acercar
      className="aspect-square h-full w-full"
    />
  );
}

/**
 * W5 · Galería: un cuadro por publicación, filtrable por tipo. Al abrirlo se
 * recorren sus fotos y videos en carrusel. Sin fotos todavía, muestra los
 * espacios con los tipos de evento que organiza el planeador.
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
  const cuadros = agrupar(fotos);
  const tipos = [...new Set(cuadros.flatMap((c) => (c.tipo ? [c.tipo] : [])))];
  const [tipo, setTipo] = useState<string | null>(null);
  const [abierto, setAbierto] = useState(0);
  const [indice, setIndice] = useState(0);
  const visor = useRef<HTMLDialogElement>(null);
  const toque = useRef(0);
  const visibles = tipo ? cuadros.filter((c) => c.tipo === tipo) : cuadros;
  const grandes = cuadrosGrandes(visibles.length);
  const chip =
    "min-h-11 cursor-pointer rounded-full border px-5 text-sm font-semibold transition-colors";
  const celda = (i: number, grandes: Set<number>) =>
    `group relative overflow-hidden rounded-3xl ${grandes.has(i) ? "col-span-2 row-span-2" : ""}`;
  const malla = "mt-8 grid grid-flow-dense grid-cols-2 gap-3 md:grid-cols-4";

  const cuadro = visibles[abierto];
  const total = cuadro?.fotos.length ?? 0;
  const actual = cuadro?.fotos[indice];
  const descripcion = (c: Cuadro) =>
    c.fotos.find((f) => f.caption)?.caption ??
    `${c.tipo ?? "Evento"} organizado por ${planeador}`;

  const abrir = (i: number) => {
    setAbierto(i);
    setIndice(0);
    document.documentElement.classList.add("overflow-hidden");
    visor.current?.showModal();
  };
  const mover = (paso: number) => {
    if (total > 1) setIndice((x) => (x + paso + total) % total);
  };
  const botonVisor =
    "absolute z-10 flex size-12 cursor-pointer items-center justify-center rounded-full bg-black/60 text-white transition-colors hover:bg-black focus-visible:outline-2 focus-visible:outline-white";

  if (fotos.length === 0) {
    return (
      <ul className={malla}>
        {[...new Set([...tiposDelPlaneador, ...RELLENO])]
          .slice(0, ESPACIOS)
          .map((t, i) => (
            <li key={t} className={celda(i, cuadrosGrandes(ESPACIOS))}>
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
        {visibles.map((c, i) => {
          const videos = c.fotos.filter((f) => esVideo(f.url)).length;
          return (
            <Aparece
              as="li"
              efecto="cortina"
              retardo={(i % 4) * 90}
              key={c.clave}
              className={celda(i, grandes)}
            >
              <button
                type="button"
                onClick={() => abrir(i)}
                aria-label={`Ver ${c.fotos.length > 1 ? `las ${c.fotos.length} fotos` : "en grande"}: ${descripcion(c)}`}
                className="relative block h-full w-full cursor-zoom-in focus-visible:outline-2 focus-visible:-outline-offset-4 focus-visible:outline-white"
              >
                <Portada cuadro={c} alt={descripcion(c)} />
                {c.fotos.length > 1 || videos > 0 ? (
                  <span className="pointer-events-none absolute right-3 top-3 flex items-center gap-1.5 rounded-full bg-black/60 px-3 py-1.5 text-xs font-semibold text-white backdrop-blur-sm">
                    {videos > 0 ? (
                      <IconoReproducir className="size-3.5" />
                    ) : (
                      <IconoVarias />
                    )}
                    {c.fotos.length > 1 ? c.fotos.length : null}
                  </span>
                ) : null}
              </button>
            </Aparece>
          );
        })}
      </ul>
      <dialog
        ref={visor}
        aria-label={cuadro ? descripcion(cuadro) : "Galería"}
        onClose={() =>
          document.documentElement.classList.remove("overflow-hidden")
        }
        onClick={(e) => {
          if (e.target === e.currentTarget) visor.current?.close();
        }}
        onKeyDown={(e) => {
          if (e.key === "ArrowRight") mover(1);
          if (e.key === "ArrowLeft") mover(-1);
        }}
        onTouchStart={(e) => {
          toque.current = e.touches[0].clientX;
        }}
        onTouchEnd={(e) => {
          const recorrido = e.changedTouches[0].clientX - toque.current;
          if (Math.abs(recorrido) > 50) mover(recorrido < 0 ? 1 : -1);
        }}
        className="m-auto max-h-none max-w-none overflow-visible bg-transparent backdrop:bg-black/90"
      >
        {actual ? (
          esVideo(actual.url) ? (
            <video
              key={actual.url}
              src={actual.url}
              poster={portadaDeVideo(actual.url)}
              controls
              autoPlay
              playsInline
              aria-label={actual.caption ?? `Video de ${planeador}`}
              className="h-auto max-h-[82dvh] w-auto max-w-[94vw] rounded-2xl bg-black motion-safe:animate-desplegar"
            />
          ) : (
            <Image
              key={actual.url}
              src={actual.url}
              alt={actual.caption ?? `Foto de ${planeador}`}
              width={1080}
              height={1440}
              unoptimized
              className="h-auto max-h-[82dvh] w-auto max-w-[94vw] rounded-2xl object-contain motion-safe:animate-desplegar"
            />
          )
        ) : null}
        {total > 1 ? (
          <div className="mt-4 flex items-center justify-center gap-1.5">
            {cuadro?.fotos.map((f, i) => (
              <button
                key={`${f.url}-${i}`}
                type="button"
                onClick={() => setIndice(i)}
                aria-label={`Ver ${i + 1} de ${total}`}
                aria-current={i === indice}
                className={`h-2 cursor-pointer rounded-full transition-all ${i === indice ? "w-6 bg-white" : "w-2 bg-white/40 hover:bg-white/70"}`}
              />
            ))}
          </div>
        ) : null}
        <button
          type="button"
          onClick={() => visor.current?.close()}
          aria-label="Cerrar"
          className={`${botonVisor} right-3 top-3`}
        >
          <IconoCerrar />
        </button>
        {total > 1 ? (
          <>
            <button
              type="button"
              onClick={() => mover(-1)}
              aria-label="Anterior"
              className={`${botonVisor} left-3 top-[calc(50%-1rem)] -translate-y-1/2`}
            >
              <IconoAtras />
            </button>
            <button
              type="button"
              onClick={() => mover(1)}
              aria-label="Siguiente"
              className={`${botonVisor} right-3 top-[calc(50%-1rem)] -translate-y-1/2`}
            >
              <IconoFlecha />
            </button>
          </>
        ) : null}
      </dialog>
    </>
  );
}

/** Dos cuadros encimados: la publicación tiene varias fotos. */
function IconoVarias() {
  return (
    <svg
      aria-hidden="true"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinejoin="round"
      className="size-3.5 shrink-0"
    >
      <rect x="8" y="8" width="13" height="13" rx="2" />
      <path d="M16 8V5a2 2 0 0 0-2-2H5a2 2 0 0 0-2 2v9a2 2 0 0 0 2 2h3" />
    </svg>
  );
}
