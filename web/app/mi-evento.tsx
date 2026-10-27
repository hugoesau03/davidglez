"use client";

import { useActionState } from "react";
import { pedirLink, type EstadoLink } from "./actions";

/** W6 · Mi evento: el cliente pide que le mandemos su link por WhatsApp. */
export function MiEvento() {
  const [estado, accion, enviando] = useActionState<EstadoLink, FormData>(
    pedirLink,
    {},
  );
  return (
    <form action={accion} className="grid gap-3" noValidate>
      <label className="grid gap-1 text-sm font-medium">
        Tu WhatsApp (10 dígitos)
        <input
          name="phone"
          type="tel"
          inputMode="numeric"
          autoComplete="tel-national"
          required
          className="w-full rounded-lg border border-zinc-300 bg-white px-3 py-2 text-zinc-900"
        />
      </label>
      {estado.error ? (
        <p role="alert" className="text-sm font-medium text-red-700">
          {estado.error}
        </p>
      ) : null}
      {estado.ok ? (
        <p role="status" className="text-sm font-medium text-green-800">
          Si tu número está registrado, te enviamos tu link por WhatsApp.
        </p>
      ) : null}
      <button
        type="submit"
        disabled={enviando}
        className="rounded-full border border-[var(--marca)] px-6 py-3 font-semibold text-[var(--marca)] disabled:opacity-60"
      >
        {enviando ? "Enviando…" : "Enviarme mi link"}
      </button>
    </form>
  );
}
