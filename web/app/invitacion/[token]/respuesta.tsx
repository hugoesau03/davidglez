"use client";

import { useActionState, useEffect, useState } from "react";
import { botonPrincipal, botonSecundario, campo } from "../../estilos";
import { marcarAbierta, responder, type EstadoRespuesta } from "./acciones";

/** Avisa al servidor que el invitado abrió su invitación. Corre solo en el
 * navegador: la vista previa de WhatsApp no ejecuta JavaScript y no cuenta. */
export function MarcarAbierta({ token }: { token: string }) {
  useEffect(() => {
    void marcarAbierta(token);
  }, [token]);
  return null;
}

/**
 * Confirmar asistencia. Si la invitación es para varias personas, pregunta
 * cuántas irán (de 1 a sus lugares).
 */
export function Respuesta({
  token,
  lugares,
  inicial,
  pase,
}: {
  token: string;
  lugares: number;
  inicial: EstadoRespuesta;
  /** Link a su pase de entrada (QR) cuando confirma. */
  pase: string;
}) {
  const [estado, accion, enviando] = useActionState(
    responder.bind(null, token),
    inicial,
  );
  const [cambiar, setCambiar] = useState(false);
  const [personas, setPersonas] = useState(
    Math.min(Math.max(inicial.personas ?? lugares, 1), lugares),
  );
  const respondio = estado.asistira !== undefined && !estado.error;

  if (respondio && !cambiar) {
    return (
      <div className="grid gap-4 text-center" role="status">
        <p className="font-titulo text-3xl text-acento-texto">
          {estado.asistira ? "¡Te esperamos!" : "Gracias por avisarnos"}
        </p>
        <p className="text-zinc-700">
          {estado.asistira
            ? estado.personas === 1
              ? "Confirmaste tu asistencia."
              : `Confirmaste ${estado.personas} personas.`
            : "Registramos que no podrás asistir. Te vamos a extrañar."}
        </p>
        {estado.asistira ? (
          <a href={pase} className={botonPrincipal}>
            Ver mi pase de entrada
          </a>
        ) : null}
        <button
          type="button"
          onClick={() => setCambiar(true)}
          className="text-sm font-semibold underline underline-offset-4"
        >
          Cambiar mi respuesta
        </button>
      </div>
    );
  }

  return (
    <form
      action={(datos) => {
        setCambiar(false);
        return accion(datos);
      }}
      className="grid gap-5"
    >
      {lugares > 1 ? (
        <label className="grid gap-2 text-center">
          <span className="font-semibold">
            Tu invitación es para {lugares} personas. ¿Cuántas asistirán?
          </span>
          <div className="flex items-center justify-center gap-4">
            <button
              type="button"
              aria-label="Una persona menos"
              disabled={personas <= 1}
              onClick={() => setPersonas((n) => Math.max(1, n - 1))}
              className="size-12 rounded-full border border-zinc-400 text-2xl disabled:opacity-40"
            >
              −
            </button>
            <input
              name="personas"
              type="number"
              min={1}
              max={lugares}
              value={personas}
              onChange={(e) =>
                setPersonas(
                  Math.min(lugares, Math.max(1, Number(e.target.value) || 1)),
                )
              }
              className={`${campo} max-w-28 text-center text-2xl font-bold`}
            />
            <button
              type="button"
              aria-label="Una persona más"
              disabled={personas >= lugares}
              onClick={() => setPersonas((n) => Math.min(lugares, n + 1))}
              className="size-12 rounded-full border border-zinc-400 text-2xl disabled:opacity-40"
            >
              +
            </button>
          </div>
        </label>
      ) : (
        <input type="hidden" name="personas" value={1} />
      )}
      <div className="grid gap-3 sm:grid-cols-2">
        <button
          name="asistira"
          value="si"
          disabled={enviando}
          className={botonPrincipal}
        >
          {lugares > 1 && personas > 1
            ? `Sí, asistiremos ${personas}`
            : "Sí asistiré"}
        </button>
        <button
          name="asistira"
          value="no"
          disabled={enviando}
          className={botonSecundario}
        >
          No podré asistir
        </button>
      </div>
      {estado.error ? (
        <p
          role="alert"
          className="text-center text-sm font-semibold text-red-700"
        >
          {estado.error}
        </p>
      ) : null}
    </form>
  );
}
