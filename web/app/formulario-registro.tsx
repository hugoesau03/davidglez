"use client";

import { useActionState } from "react";
import { enviarRegistro, type EstadoRegistro } from "./actions";
import { botonPrincipal, campo, etiqueta } from "./estilos";

const TIPOS = [
  ["boda", "Boda"],
  ["xv_anos", "XV años"],
  ["bautizo", "Bautizo"],
  ["primera_comunion", "Primera comunión"],
  ["empresarial", "Evento empresarial"],
  ["renta", "Renta de mobiliario"],
] as const;

export function FormularioRegistro({
  planeador,
  avisoUrl,
}: {
  planeador: string;
  avisoUrl?: string;
}) {
  const [estado, accion, enviando] = useActionState<EstadoRegistro, FormData>(
    enviarRegistro,
    {},
  );
  const hoy = new Date().toISOString().slice(0, 10);

  return (
    <form action={accion} className="grid gap-4" noValidate>
      <label className={etiqueta}>
        Tu nombre
        <input name="name" required autoComplete="name" className={campo} />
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
          className={campo}
        />
      </label>
      <label className={etiqueta}>
        Correo (opcional)
        <input
          name="email"
          type="email"
          autoComplete="email"
          className={campo}
        />
      </label>
      <div className="grid gap-4 sm:grid-cols-2">
        <label className={etiqueta}>
          Tipo de evento
          <select name="type" required defaultValue="" className={campo}>
            <option value="" disabled>
              Elige uno
            </option>
            {TIPOS.map(([valor, nombre]) => (
              <option key={valor} value={valor}>
                {nombre}
              </option>
            ))}
          </select>
        </label>
        <label className={etiqueta}>
          Fecha tentativa
          <input name="date" required type="date" min={hoy} className={campo} />
        </label>
      </div>
      {/* Lo opcional va plegado para que el formulario se vea corto; lo que
          se escriba aquí se envía aunque se vuelva a plegar. */}
      <details className="group">
        <summary className="flex min-h-12 cursor-pointer list-none items-center font-semibold text-zinc-800">
          <span
            aria-hidden="true"
            className="mr-2 text-xl leading-none text-acento-texto transition group-open:rotate-45"
          >
            +
          </span>
          Agregar invitados, lugar o comentarios
        </summary>
        <div className="mt-2 grid gap-4">
          <div className="grid gap-4 sm:grid-cols-2">
            <label className={etiqueta}>
              Invitados aproximados
              <input name="guests" type="number" min={1} className={campo} />
            </label>
            <label className={etiqueta}>
              Lugar (si ya lo tienes)
              <input name="place" className={campo} />
            </label>
          </div>
          <label className={etiqueta}>
            Comentarios
            <textarea name="comments" rows={3} className={campo} />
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
      {estado.error ? (
        <p role="alert" className="text-sm font-semibold text-red-700">
          {estado.error}
        </p>
      ) : null}
      <button type="submit" disabled={enviando} className={botonPrincipal}>
        {enviando ? "Enviando…" : "Enviar y cotizar mi evento"}
      </button>
    </form>
  );
}
