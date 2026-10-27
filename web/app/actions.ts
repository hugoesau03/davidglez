"use server";

import { redirect } from "next/navigation";
import {
  enviarLinkDelPortal,
  ErrorApi,
  fechaOcupada,
  registrar,
} from "@/lib/api";
import { resolverTenant } from "@/lib/tenant";

export type EstadoRegistro = { error?: string };
export type EstadoLink = { error?: string; ok?: boolean };

/** W6: manda al cliente su link por WhatsApp si el número es de un cliente. */
export async function pedirLink(
  _anterior: EstadoLink,
  datos: FormData,
): Promise<EstadoLink> {
  const telefono = texto(datos, "phone").replace(/\D/g, "");
  if (telefono.length !== 10) {
    return { error: "Tu WhatsApp debe tener 10 dígitos." };
  }
  try {
    await enviarLinkDelPortal(await resolverTenant(), telefono);
    return { ok: true };
  } catch (e) {
    return {
      error:
        e instanceof ErrorApi
          ? e.message
          : "No pudimos enviar tu link. Intenta de nuevo.",
    };
  }
}

const TIPOS = [
  "boda",
  "xv_anos",
  "bautizo",
  "primera_comunion",
  "empresarial",
  "renta",
];

function texto(datos: FormData, campo: string) {
  const valor = datos.get(campo);
  return typeof valor === "string" ? valor.trim() : "";
}

/**
 * Valida lo mínimo, revisa que la fecha esté libre, crea el prospecto en el
 * servidor y lleva al visitante a su portal, directo al cotizador.
 */
export async function enviarRegistro(
  _anterior: EstadoRegistro,
  datos: FormData,
): Promise<EstadoRegistro> {
  const tenant = await resolverTenant();
  const nombre = texto(datos, "name");
  const telefono = texto(datos, "phone").replace(/\D/g, "");
  const tipo = texto(datos, "type");
  const fecha = texto(datos, "date");
  const invitados = Number.parseInt(texto(datos, "guests"), 10);

  if (!nombre) return { error: "Escribe tu nombre." };
  if (telefono.length !== 10) {
    return { error: "Tu WhatsApp debe tener 10 dígitos." };
  }
  if (!TIPOS.includes(tipo)) return { error: "Elige el tipo de evento." };
  if (!/^\d{4}-\d{2}-\d{2}$/.test(fecha)) {
    return { error: "Elige la fecha de tu evento." };
  }
  const fechaUtc = `${fecha}T00:00:00.000Z`;

  let token: string;
  try {
    if (await fechaOcupada(tenant, fechaUtc)) {
      return { error: "Esa fecha ya está ocupada. Elige otra, por favor." };
    }
    const enlace = await registrar(tenant, {
      name: nombre,
      phone: telefono,
      email: texto(datos, "email") || undefined,
      type: tipo,
      date: fechaUtc,
      guests: Number.isFinite(invitados) ? invitados : undefined,
      place: texto(datos, "place") || undefined,
      comments: texto(datos, "comments") || undefined,
    });
    token = enlace.token;
  } catch (e) {
    return {
      error:
        e instanceof ErrorApi
          ? e.message
          : "No pudimos enviar tu registro. Intenta de nuevo.",
    };
  }
  const app = process.env.APP_URL ?? "http://localhost:5000";
  redirect(`${app}/mi-evento/${encodeURIComponent(token)}/cotizar`);
}
