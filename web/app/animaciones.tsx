"use client";

import {
  Fragment,
  useEffect,
  useRef,
  useState,
  type ElementType,
  type ReactNode,
} from "react";

/**
 * Revela al hacer scroll lo marcado con `data-aparece`. La clase `js-animar`
 * se pone aquí: sin JavaScript todo el contenido queda visible desde el inicio.
 */
export function Animaciones() {
  useEffect(() => {
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    document.documentElement.classList.add("js-animar");
    const vista = new IntersectionObserver(
      (entradas) => {
        for (const e of entradas) {
          if (e.isIntersecting) {
            e.target.setAttribute("data-visible", "");
            vista.unobserve(e.target);
          }
        }
      },
      { rootMargin: "0px 0px -8% 0px" },
    );
    const buscar = () =>
      document
        .querySelectorAll("[data-aparece]:not([data-visible])")
        .forEach((n) => vista.observe(n));
    buscar();
    // Lo que entra después (otra página, otro filtro) también se observa.
    const cambios = new MutationObserver(buscar);
    cambios.observe(document.body, { childList: true, subtree: true });
    return () => {
      vista.disconnect();
      cambios.disconnect();
    };
  }, []);
  return null;
}

const EFECTOS = {
  subir:
    "transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:translate-y-7 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  /** Para las palabras de un título. */
  palabra:
    "inline-block transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:translate-y-4 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  /** Entradas laterales, para bloques que van a un lado de la sección. */
  izquierda:
    "transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:-translate-x-12 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  derecha:
    "transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:translate-x-12 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  /** Para fotos: se descubre de arriba hacia abajo. */
  cortina:
    "[clip-path:inset(0_0_0_0)] transition-[clip-path,opacity] duration-1000 ease-out motion-safe:in-[.js-animar]:not-data-visible:[clip-path:inset(0_0_100%_0)] motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  /** Para líneas: se dibuja desde su origen. */
  linea:
    "transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:scale-x-0 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
  /** Para el marco de una foto: sale desde atrás de ella. */
  marco:
    "transition duration-700 ease-out motion-safe:in-[.js-animar]:not-data-visible:-translate-x-4 motion-safe:in-[.js-animar]:not-data-visible:-translate-y-4 motion-safe:in-[.js-animar]:not-data-visible:opacity-0",
};

/** Bloque que aparece al llegar a él; [retardo] escalona los de una fila. */
export function Aparece({
  as: Etiqueta = "div",
  retardo = 0,
  efecto = "subir",
  className = "",
  children,
}: {
  as?: ElementType;
  retardo?: number;
  efecto?: keyof typeof EFECTOS;
  className?: string;
  children?: ReactNode;
}) {
  return (
    <Etiqueta
      data-aparece=""
      style={retardo ? { transitionDelay: `${retardo}ms` } : undefined}
      className={`${EFECTOS[efecto]} ${className}`}
    >
      {children}
    </Etiqueta>
  );
}

/** Título cuyas palabras van apareciendo una tras otra. */
export function Palabras({ texto }: { texto: string }) {
  return texto.split(/\s+/).map((palabra, i) => (
    <Fragment key={`${palabra}-${i}`}>
      <Aparece as="span" efecto="palabra" retardo={150 + i * 70}>
        {palabra}
      </Aparece>{" "}
    </Fragment>
  ));
}

/** Cifra que cuenta hasta su valor. Sin movimiento, muestra el valor final. */
export function Contador({
  valor,
  decimales = 0,
}: {
  valor: number;
  decimales?: number;
}) {
  const [actual, setActual] = useState(valor);
  const nodo = useRef<HTMLSpanElement>(null);

  useEffect(() => {
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    let cuadro = 0;
    const vista = new IntersectionObserver(([e]) => {
      if (!e.isIntersecting) return;
      vista.disconnect();
      const inicio = performance.now();
      const paso = (ahora: number) => {
        const t = Math.min((ahora - inicio) / 1400, 1);
        setActual(valor * (1 - (1 - t) ** 3));
        if (t < 1) cuadro = requestAnimationFrame(paso);
      };
      cuadro = requestAnimationFrame(paso);
    });
    if (nodo.current) vista.observe(nodo.current);
    return () => {
      vista.disconnect();
      cancelAnimationFrame(cuadro);
    };
  }, [valor]);

  return (
    <span ref={nodo}>
      {actual.toLocaleString("es-MX", {
        minimumFractionDigits: decimales,
        maximumFractionDigits: decimales,
      })}
    </span>
  );
}
