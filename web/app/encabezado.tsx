"use client";

import Image from "next/image";
import Link from "next/link";
import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { IconoCerrar, IconoMenu } from "./iconos";

export type EnlaceMenu = { href: string; texto: string };

/**
 * Barra fija: logo o nombre, menú (plegado en celular), Mi evento y Comenzar.
 * Es transparente sobre la portada; al bajar se encoge en una píldora flotante
 * de vidrio oscuro con una pastilla dorada que se desliza a la sección donde
 * está la persona. Se oculta al seguir bajando y vuelve al subir.
 */
export function Encabezado({
  nombre,
  logoUrl,
  enlaces,
}: {
  nombre: string;
  logoUrl?: string;
  enlaces: EnlaceMenu[];
}) {
  const [abierto, setAbierto] = useState(false);
  const cerrar = () => setAbierto(false);
  const [arriba, setArriba] = useState(true);
  const [oculto, setOculto] = useState(false);
  const [activo, setActivo] = useState<string | null>(null);
  const secciones = enlaces.map((e) => e.href.split("#")[1]).join(" ");

  useEffect(() => {
    let previo = scrollY;
    let cuadro = requestAnimationFrame(medir);
    function medir() {
      cuadro = 0;
      const y = Math.max(scrollY, 0);
      setArriba(y < 24);
      // Un margen evita que parpadee con movimientos mínimos del dedo.
      if (Math.abs(y - previo) > 6) {
        setOculto(y > previo && y > 400);
        previo = y;
      }
    }
    const alMover = () => {
      if (!cuadro) cuadro = requestAnimationFrame(medir);
    };
    addEventListener("scroll", alMover, { passive: true });
    return () => {
      removeEventListener("scroll", alMover);
      cancelAnimationFrame(cuadro);
    };
  }, []);

  useEffect(() => {
    const vista = new IntersectionObserver(
      (entradas) => {
        for (const e of entradas) {
          if (e.isIntersecting) setActivo(e.target.id);
        }
      },
      { rootMargin: "-40% 0px -55% 0px" },
    );
    for (const id of secciones.split(" ")) {
      const seccion = document.getElementById(id);
      if (seccion) vista.observe(seccion);
    }
    return () => vista.disconnect();
  }, [secciones]);

  const amplio = arriba && !abierto;
  const lista = useRef<HTMLUListElement>(null);
  const [pastilla, setPastilla] = useState<{ x: number; ancho: number } | null>(
    null,
  );

  useLayoutEffect(() => {
    const medir = () => {
      const actual =
        lista.current?.querySelector<HTMLElement>("[aria-current]");
      setPastilla(
        actual ? { x: actual.offsetLeft, ancho: actual.offsetWidth } : null,
      );
    };
    medir();
    addEventListener("resize", medir);
    return () => removeEventListener("resize", medir);
  }, [activo, arriba]);

  return (
    <header
      className={`fixed inset-x-0 top-0 z-30 transition-[translate] duration-500 ease-out motion-reduce:transition-none ${oculto && !abierto ? "motion-safe:not-focus-within:-translate-y-[150%]" : ""}`}
    >
      {/* Sin JavaScript no se sabe si hay scroll: la barra se queda sólida. */}
      <noscript>
        <style>{"header>div{background:#0e0e0e}"}</style>
      </noscript>
      <div
        className={`relative mx-auto overflow-hidden border transition-[width,max-width,margin,border-radius,background-color,border-color,box-shadow] duration-500 ease-out motion-reduce:transition-none ${amplio ? "mt-0 w-full max-w-6xl rounded-none border-transparent" : `mt-3 w-[calc(100%-1.5rem)] max-w-5xl border-acento/40 shadow-[0_12px_40px_-12px_rgb(0_0_0/0.7)] backdrop-blur-xl ${abierto ? "rounded-3xl bg-negro/95" : "rounded-full bg-negro/85"}`}`}
      >
        {/* Avance de lectura, dentro de la píldora. */}
        <div
          aria-hidden="true"
          className={`absolute inset-x-6 bottom-0 hidden h-px origin-left bg-acento-oscuro transition-opacity duration-300 motion-safe:supports-[animation-timeline:scroll()]:block motion-safe:supports-[animation-timeline:scroll()]:animate-progreso motion-safe:supports-[animation-timeline:scroll()]:[animation-timeline:scroll(root)]! ${amplio || abierto ? "opacity-0" : "opacity-100"}`}
        />
        <nav
          aria-label="Principal"
          className={`flex items-center justify-between gap-3 transition-[padding] duration-500 ease-out motion-reduce:transition-none ${amplio ? "px-4 py-4" : "py-1 pl-5 pr-1.5"}`}
        >
          <Link
            href="/"
            onClick={cerrar}
            className="flex min-h-12 min-w-0 items-center font-titulo text-lg text-white sm:text-xl"
          >
            {logoUrl ? (
              <Image
                src={logoUrl}
                alt={nombre}
                width={128}
                height={48}
                unoptimized
                className={`w-auto object-contain transition-[height] duration-500 ${amplio ? "h-14" : "h-10"}`}
              />
            ) : (
              <span className="truncate">{nombre}</span>
            )}
          </Link>
          <ul
            ref={lista}
            className="relative hidden items-center gap-1 text-sm font-medium text-zinc-300 lg:flex"
          >
            {/* Pastilla dorada que se desliza a la sección actual. */}
            <li
              aria-hidden="true"
              className={`pointer-events-none absolute inset-y-1.5 left-0 rounded-full bg-acento-oscuro transition-[translate,width,opacity] duration-500 ease-[cubic-bezier(.3,1.3,.5,1)] motion-reduce:transition-none ${pastilla ? "opacity-100" : "opacity-0"}`}
              style={{
                width: pastilla?.ancho ?? 0,
                translate: `${pastilla?.x ?? 0}px 0`,
              }}
            />
            {enlaces.map((e) => {
              const actual = !arriba && e.href === `/#${activo}`;
              return (
                <li key={e.href}>
                  <Link
                    href={e.href}
                    aria-current={actual ? "location" : undefined}
                    className={`relative flex min-h-10 items-center rounded-full px-3.5 transition-colors duration-300 ${actual ? "text-sobre-acento" : "hover:bg-white/10 hover:text-white"}`}
                  >
                    {e.texto}
                  </Link>
                </li>
              );
            })}
          </ul>
          <div className="flex shrink-0 items-center gap-1">
            <Link
              href="/#mi-evento"
              className="hidden min-h-12 items-center px-3 text-sm font-semibold text-acento-oscuro sm:flex"
            >
              Mi evento
            </Link>
            <Link
              href="/#registro"
              onClick={cerrar}
              className="flex min-h-11 items-center rounded-full bg-acento-oscuro px-5 text-sm font-bold text-sobre-acento transition hover:brightness-110"
            >
              Comenzar
            </Link>
            <button
              type="button"
              onClick={() => setAbierto(!abierto)}
              aria-expanded={abierto}
              aria-controls="menu-movil"
              aria-label={abierto ? "Cerrar menú" : "Abrir menú"}
              className="flex size-12 cursor-pointer items-center justify-center text-white lg:hidden"
            >
              {abierto ? <IconoCerrar /> : <IconoMenu />}
            </button>
          </div>
        </nav>
        {abierto ? (
          <ul
            id="menu-movil"
            className="border-t border-white/10 px-4 pb-3 pt-1 font-medium text-zinc-200 lg:hidden"
          >
            {[...enlaces, { href: "/#mi-evento", texto: "Mi evento" }].map(
              (e) => (
                <li key={e.href}>
                  <Link
                    href={e.href}
                    onClick={cerrar}
                    className="flex min-h-12 items-center"
                  >
                    {e.texto}
                  </Link>
                </li>
              ),
            )}
          </ul>
        ) : null}
      </div>
    </header>
  );
}
