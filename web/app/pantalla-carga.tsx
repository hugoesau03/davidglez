"use client";

import Image from "next/image";
import { useEffect, useState } from "react";

/** Mínimo en pantalla, contado desde que se pidió la página. */
const MINIMO_MS = 2000;
const SALIDA_MS = 500;

// Solo al abrir el sitio: cambiar de página dentro de él no la repite.
let mostrada = false;

/**
 * Pantalla de carga con la marca del planeador. Se retira al terminar de cargar
 * la página; si algo fallara, una animación la quita sola a los pocos segundos.
 */
export function PantallaCarga({
  nombre,
  logoUrl,
}: {
  nombre: string;
  logoUrl?: string;
}) {
  const [fase, setFase] = useState(mostrada ? "fuera" : "activa");

  useEffect(() => {
    if (mostrada) return;
    let espera = 0;
    let salida = 0;
    const retirar = () => {
      espera = window.setTimeout(
        () => {
          setFase("saliendo");
          salida = window.setTimeout(() => {
            mostrada = true;
            setFase("fuera");
          }, SALIDA_MS);
        },
        Math.max(0, MINIMO_MS - performance.now()),
      );
    };
    if (document.readyState === "complete") retirar();
    else addEventListener("load", retirar, { once: true });
    return () => {
      removeEventListener("load", retirar);
      clearTimeout(espera);
      clearTimeout(salida);
    };
  }, []);

  if (fase === "fuera") return null;

  return (
    <div
      id="pantalla-carga"
      aria-hidden="true"
      data-saliendo={fase === "saliendo" ? "" : undefined}
      className={`fixed inset-0 z-50 flex animate-retirar flex-col items-center justify-center gap-6 bg-negro text-white transition-opacity duration-500 ${fase === "saliendo" ? "pointer-events-none opacity-0" : ""}`}
    >
      {/* Sin JavaScript no hace falta esperar a nada. */}
      <noscript>
        <style>{"#pantalla-carga{display:none}"}</style>
      </noscript>
      {logoUrl ? (
        <Image
          src={logoUrl}
          alt=""
          width={224}
          height={84}
          priority
          unoptimized
          className="h-20 w-auto object-contain motion-safe:animate-entrar sm:h-24"
        />
      ) : (
        <span className="px-6 text-center font-titulo text-3xl motion-safe:animate-entrar">
          {nombre}
        </span>
      )}
      <span className="h-px w-32 overflow-hidden bg-white/20">
        <span className="block h-full w-full bg-acento-oscuro motion-safe:animate-avance" />
      </span>
    </div>
  );
}
