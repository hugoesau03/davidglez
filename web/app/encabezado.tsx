"use client";

import Image from "next/image";
import Link from "next/link";
import { useState } from "react";
import { IconoCerrar, IconoMenu } from "./iconos";

export type EnlaceMenu = { href: string; texto: string };

/** Barra fija: logo o nombre, menú (plegado en celular), Mi evento y Cotiza. */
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

  return (
    <header className="sticky top-0 z-30 border-b border-acento/40 bg-negro">
      <nav
        aria-label="Principal"
        className="mx-auto flex max-w-6xl items-center justify-between gap-3 px-4 py-2"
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
              width={160}
              height={40}
              unoptimized
              className="h-10 w-auto object-contain"
            />
          ) : (
            <span className="truncate">{nombre}</span>
          )}
        </Link>
        <ul className="hidden items-center gap-1 text-sm font-medium text-zinc-300 lg:flex">
          {enlaces.map((e) => (
            <li key={e.href}>
              <Link
                href={e.href}
                className="relative flex min-h-12 items-center px-3 transition-colors after:absolute after:inset-x-3 after:bottom-2.5 after:h-px after:origin-left after:scale-x-0 after:bg-acento-oscuro after:transition-transform after:duration-300 hover:text-white hover:after:scale-x-100"
              >
                {e.texto}
              </Link>
            </li>
          ))}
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
            Cotiza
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
    </header>
  );
}
