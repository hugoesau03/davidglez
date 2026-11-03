"use client";

import { useActionState } from "react";
import { pedirLink, type EstadoLink } from "./actions";
import { botonSecundario, campo, etiqueta } from "./estilos";

/** W6 · Mi evento: el cliente pide que le mandemos su link por WhatsApp. */
export function MiEvento() {
  const [estado, accion, enviando] = useActionState<EstadoLink, FormData>(
    pedirLink,
    {},
  );
  return (
    <form action={accion} className="grid gap-4" noValidate>
      <label className={etiqueta}>
        Tu WhatsApp (10 dígitos)
        <input
          name="phone"
          type="tel"
          inputMode="numeric"
          autoComplete="tel-national"
          placeholder="55 1234 5678"
          required
          className={campo}
        />
      </label>
      {estado.error ? (
        <p role="alert" className="text-sm font-semibold text-red-700">
          {estado.error}
        </p>
      ) : null}
      {estado.ok ? (
        <p role="status" className="text-sm font-semibold text-green-800">
          Si tu número está registrado, te enviamos tu link por WhatsApp.
        </p>
      ) : null}
      <button
        type="submit"
        disabled={enviando}
        className={`${botonSecundario} cursor-pointer`}
      >
        {enviando ? "Enviando…" : "Enviarme mi link"}
      </button>
    </form>
  );
}
