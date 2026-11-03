"use client";

import { useActionState } from "react";
import { enviarRegistro, type EstadoRegistro } from "./actions";

const TIPOS = [
  ["boda", "Boda"],
  ["xv_anos", "XV años"],
  ["bautizo", "Bautizo"],
  ["primera_comunion", "Primera comunión"],
  ["empresarial", "Evento empresarial"],
  ["renta", "Renta de mobiliario"],
] as const;

const campo =
  "w-full rounded-lg border border-zinc-300 bg-white px-3 py-2 text-zinc-900 focus:outline-2 focus:outline-[var(--marca)]";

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
      <label className="grid gap-1 text-sm font-medium">
        Nombre
        <input name="name" required autoComplete="name" className={campo} />
      </label>
      <label className="grid gap-1 text-sm font-medium">
        WhatsApp (10 dígitos)
        <input
          name="phone"
          required
          type="tel"
          inputMode="numeric"
          autoComplete="tel-national"
          className={campo}
        />
      </label>
      <label className="grid gap-1 text-sm font-medium">
        Correo (opcional)
        <input
          name="email"
          type="email"
          autoComplete="email"
          className={campo}
        />
      </label>
      <div className="grid gap-4 sm:grid-cols-2">
        <label className="grid gap-1 text-sm font-medium">
          Tipo de evento
          <select name="type" required defaultValue="" className={campo}>
            <option value="" disabled>
              Elige uno
            </option>
            {TIPOS.map(([valor, etiqueta]) => (
              <option key={valor} value={valor}>
                {etiqueta}
              </option>
            ))}
          </select>
        </label>
        <label className="grid gap-1 text-sm font-medium">
          Fecha tentativa
          <input name="date" required type="date" min={hoy} className={campo} />
        </label>
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        <label className="grid gap-1 text-sm font-medium">
          Invitados aproximados
          <input name="guests" type="number" min={1} className={campo} />
        </label>
        <label className="grid gap-1 text-sm font-medium">
          Lugar (si ya lo tienes)
          <input name="place" className={campo} />
        </label>
      </div>
      <label className="grid gap-1 text-sm font-medium">
        Comentarios
        <textarea name="comments" rows={3} className={campo} />
      </label>
      {avisoUrl ? (
        <p className="text-sm text-zinc-600">
          Al enviar aceptas el{" "}
          <a
            href={avisoUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="font-semibold underline"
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
        <p role="alert" className="text-sm font-medium text-red-700">
          {estado.error}
        </p>
      ) : null}
      <button
        type="submit"
        disabled={enviando}
        className="rounded-full bg-[var(--marca)] px-6 py-3 font-semibold text-white disabled:opacity-60"
      >
        {enviando ? "Enviando…" : "Enviar y cotizar mi evento"}
      </button>
    </form>
  );
}
