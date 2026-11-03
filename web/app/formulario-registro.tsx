"use client";

import { useActionState, useState, useTransition } from "react";
import { enviarRegistro, revisarFecha, type EstadoRegistro } from "./actions";
import { botonPrincipal, campo, etiqueta } from "./estilos";
import { IconoPalomita } from "./iconos";

const TIPOS = [
  ["boda", "Boda"],
  ["xv_anos", "XV años"],
  ["bautizo", "Bautizo"],
  ["primera_comunion", "Primera comunión"],
  ["empresarial", "Evento empresarial"],
  ["renta", "Renta de mobiliario"],
] as const;

/** Error debajo del campo que lo causó. */
function ErrorCampo({
  id,
  estado,
  de,
}: {
  id: string;
  estado: EstadoRegistro;
  de: string;
}) {
  if (estado.campo !== de) return null;
  return (
    <span id={id} role="alert" className="text-sm font-semibold text-red-700">
      {estado.error}
    </span>
  );
}

export function FormularioRegistro({
  planeador,
  avisoUrl,
  hoy,
  categorias,
  categoriaInicial,
  fechaInicial,
  origen,
}: {
  planeador: string;
  avisoUrl?: string;
  /** AAAA-MM-DD en México. */
  hoy: string;
  categorias: string[];
  categoriaInicial?: string;
  fechaInicial?: string;
  /** utm_source con el que llegó el visitante. */
  origen?: string;
}) {
  const [estado, accion, enviando] = useActionState<EstadoRegistro, FormData>(
    enviarRegistro,
    {},
  );
  const [ocupada, setOcupada] = useState<boolean | null>(null);
  const [, iniciar] = useTransition();

  const v = estado.valores ?? {};
  const valor = (nombre: string) => {
    const x = v[nombre];
    return typeof x === "string" ? x : undefined;
  };
  const elegidas = Array.isArray(v.categories)
    ? v.categories
    : categoriaInicial
      ? [categoriaInicial]
      : [];
  const hayOpcional = Boolean(
    valor("guests") || valor("place") || valor("comments"),
  );
  const invalido = (de: string) =>
    estado.campo === de
      ? { "aria-invalid": true, "aria-describedby": `error-${de}` }
      : {};

  function alCambiarFecha(fecha: string) {
    setOcupada(null);
    if (!fecha) return;
    iniciar(async () => setOcupada(await revisarFecha(fecha)));
  }

  return (
    <form action={accion} className="grid gap-5" noValidate>
      {origen ? <input type="hidden" name="source" value={origen} /> : null}
      <label className={etiqueta}>
        Tu nombre
        <input
          name="name"
          required
          autoComplete="name"
          defaultValue={valor("name")}
          className={campo}
          {...invalido("name")}
        />
        <ErrorCampo id="error-name" estado={estado} de="name" />
      </label>
      <label className={etiqueta}>
        WhatsApp (10 dígitos)
        <input
          name="phone"
          required
          type="tel"
          inputMode="numeric"
          autoComplete="tel-national"
          placeholder="55 1234 5678"
          defaultValue={valor("phone")}
          className={campo}
          {...invalido("phone")}
        />
        <ErrorCampo id="error-phone" estado={estado} de="phone" />
      </label>
      <label className={etiqueta}>
        Correo (opcional)
        <input
          name="email"
          type="email"
          autoComplete="email"
          defaultValue={valor("email")}
          className={campo}
        />
      </label>
      <div className="grid gap-5 sm:grid-cols-2">
        <label className={etiqueta}>
          Tipo de evento
          <select
            name="type"
            required
            defaultValue={valor("type") ?? ""}
            className={`${campo} cursor-pointer`}
            {...invalido("type")}
          >
            <option value="" disabled>
              Elige uno
            </option>
            {TIPOS.map(([clave, nombre]) => (
              <option key={clave} value={clave}>
                {nombre}
              </option>
            ))}
          </select>
          <ErrorCampo id="error-type" estado={estado} de="type" />
        </label>
        <label className={etiqueta}>
          Fecha tentativa
          <input
            name="date"
            required
            type="date"
            min={hoy}
            defaultValue={valor("date") ?? fechaInicial}
            onChange={(e) => alCambiarFecha(e.target.value)}
            className={campo}
            {...invalido("date")}
          />
          <ErrorCampo id="error-date" estado={estado} de="date" />
          {ocupada === true && estado.campo !== "date" ? (
            <span role="status" className="text-sm font-semibold text-red-700">
              Esa fecha ya está ocupada.{" "}
              <a href="#disponibilidad" className="underline">
                Ver fechas libres
              </a>
            </span>
          ) : null}
          {ocupada === false ? (
            <span
              role="status"
              className="flex items-center gap-1 text-sm font-semibold text-green-800"
            >
              <IconoPalomita className="size-4" /> Esa fecha está libre
            </span>
          ) : null}
        </label>
      </div>
      {categorias.length > 0 ? (
        <fieldset className="grid gap-2">
          <legend className="text-sm font-semibold">
            ¿Qué quieres cotizar? (opcional)
          </legend>
          <div className="mt-1 flex flex-wrap gap-2">
            {categorias.map((c) => (
              <label
                key={c}
                className="flex min-h-11 cursor-pointer items-center rounded-full border border-zinc-300 bg-white px-4 text-sm font-medium transition-colors hover:border-acento has-checked:border-acento has-checked:bg-acento/20 has-checked:font-semibold has-focus-visible:outline-2 has-focus-visible:outline-acento-texto"
              >
                <input
                  type="checkbox"
                  name="categories"
                  value={c}
                  defaultChecked={elegidas.includes(c)}
                  className="mr-2 size-4 accent-[var(--marca)]"
                />
                {c}
              </label>
            ))}
          </div>
        </fieldset>
      ) : null}
      {/* Lo opcional va plegado para que el formulario se vea corto; lo que
          se escriba aquí se envía aunque se vuelva a plegar. */}
      <details className="group" open={hayOpcional}>
        <summary className="flex min-h-12 cursor-pointer list-none items-center font-semibold text-zinc-800">
          <span
            aria-hidden="true"
            className="mr-2 text-xl leading-none text-acento-texto transition group-open:rotate-45"
          >
            +
          </span>
          Agregar invitados, lugar o comentarios
        </summary>
        <div className="mt-2 grid gap-5">
          <div className="grid gap-5 sm:grid-cols-2">
            <label className={etiqueta}>
              Invitados aproximados
              <input
                name="guests"
                type="number"
                min={1}
                defaultValue={valor("guests")}
                className={campo}
              />
            </label>
            <label className={etiqueta}>
              Lugar (si ya lo tienes)
              <input
                name="place"
                defaultValue={valor("place")}
                className={campo}
              />
            </label>
          </div>
          <label className={etiqueta}>
            Comentarios
            <textarea
              name="comments"
              rows={3}
              defaultValue={valor("comments")}
              className={campo}
            />
          </label>
        </div>
      </details>
      {avisoUrl ? (
        <p className="text-sm text-zinc-600">
          Al enviar aceptas el{" "}
          <a
            href={avisoUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="font-semibold text-acento-texto underline"
          >
            aviso de privacidad
          </a>{" "}
          de {planeador}.
        </p>
      ) : (
        <p className="text-sm text-zinc-600">
          Al enviar, compartes tus datos con {planeador} para cotizar tu evento.
        </p>
      )}
      {estado.error && !estado.campo ? (
        <p role="alert" className="text-sm font-semibold text-red-700">
          {estado.error}
        </p>
      ) : null}
      <button
        type="submit"
        disabled={enviando}
        className={`${botonPrincipal} cursor-pointer`}
      >
        {enviando ? "Enviando…" : "Enviar y cotizar mi evento"}
      </button>
    </form>
  );
}
