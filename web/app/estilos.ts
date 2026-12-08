// Clases compartidas de formularios y botones (mismo diseño que la app).

export const campo =
  "w-full min-h-14 rounded-[22px] border border-zinc-300 bg-white px-5 py-3 text-base font-normal text-zinc-900 placeholder:text-zinc-500 focus:border-acento focus:outline-2 focus:outline-acento";

export const etiqueta = "grid gap-1.5 text-sm font-semibold";

/** Destello que cruza un botón al pasar el cursor. */
export const brillo =
  "relative overflow-hidden after:absolute after:inset-y-0 after:-left-1/3 after:w-1/4 after:-skew-x-12 after:bg-white/40 motion-safe:hover:after:translate-x-[650%] motion-safe:hover:after:transition-transform motion-safe:hover:after:duration-700";

/** Foto que se desplaza más lento que la página; su contenedor recorta lo que sobra. */
export const paralaje =
  "motion-safe:supports-[animation-timeline:view()]:animate-paralaje motion-safe:supports-[animation-timeline:view()]:[animation-timeline:view()]!";

/** Crece mientras entra a la pantalla al hacer scroll. */
export const crecer =
  "motion-safe:supports-[animation-timeline:view()]:animate-crecer motion-safe:supports-[animation-timeline:view()]:[animation-timeline:view()]! motion-safe:supports-[animation-timeline:view()]:[animation-range:entry_0%_cover_40%]!";

/** Línea que se dibuja conforme se recorre su sección. */
export const trazar =
  "motion-safe:supports-[animation-timeline:view()]:animate-trazar motion-safe:supports-[animation-timeline:view()]:[animation-timeline:view()]! motion-safe:supports-[animation-timeline:view()]:[animation-range:entry_60%_cover_55%]!";

export const botonPrincipal = `${brillo} inline-flex min-h-13 items-center justify-center rounded-full border-[1.5px] border-acento bg-marca px-8 py-3 font-bold text-sobre-marca shadow-md transition hover:brightness-125 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-acento-texto disabled:opacity-60`;

export const botonSecundario =
  "inline-flex min-h-13 items-center justify-center rounded-full border border-zinc-400 bg-white px-8 py-3 font-semibold text-zinc-900 transition hover:bg-zinc-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-acento-texto disabled:opacity-60";

export const tarjeta =
  "rounded-3xl border border-acento/70 bg-[#fdfdfd] shadow-sm";
