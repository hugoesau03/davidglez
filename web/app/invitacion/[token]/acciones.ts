"use server";

import {
  ErrorApi,
  marcarInvitacionAbierta,
  responderInvitacion,
} from "@/lib/api";

/** Guarda que el invitado abrió su invitación; si falla no se le dice nada. */
export async function marcarAbierta(token: string) {
  try {
    await marcarInvitacionAbierta(token);
  } catch {
    // El seguimiento es secundario: la invitación se sigue viendo igual.
  }
}

export type EstadoRespuesta = {
  error?: string;
  /** Lo que quedó guardado. */
  asistira?: boolean;
  personas?: number;
};

/** El invitado confirma cuántos van o avisa que no podrá ir. */
export async function responder(
  token: string,
  _anterior: EstadoRespuesta,
  datos: FormData,
): Promise<EstadoRespuesta> {
  const asistira = datos.get("asistira") === "si";
  const personas = Number(datos.get("personas") ?? 1);
  if (asistira && (!Number.isInteger(personas) || personas < 1)) {
    return { error: "Elige cuántas personas asistirán." };
  }
  try {
    const r = await responderInvitacion(
      token,
      asistira,
      asistira ? personas : 0,
    );
    return {
      asistira: r.rsvp === "confirmado",
      personas: r.seatsConfirmed ?? 0,
    };
  } catch (e) {
    return {
      error:
        e instanceof ErrorApi
          ? e.message
          : "No pudimos guardar tu respuesta. Intenta de nuevo.",
    };
  }
}
