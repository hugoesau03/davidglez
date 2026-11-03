"use server";

import { redirect } from "next/navigation";
import {
  enviarLinkDelPortal,
  ErrorApi,
  fechaOcupada,
  fechasOcupadas,
  registrar,
} from "@/lib/api";
import { resolverTenant } from "@/lib/tenant";

/** Lo que escribió la persona: un error nunca le borra el formulario. */
export type ValoresRegistro = Record<string, string | string[] | undefined>;

export type EstadoRegistro = {
  error?: string;
  /** Campo con el problema, para mostrar el error junto a él. */
  campo?: string;
  valores?: ValoresRegistro;
};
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

/** W3: fechas ocupadas de un mes (AAAA-MM-DD); nulo si no se pudo revisar. */
export async function ocupadasDelMes(
  anio: number,
  mes: number,
): Promise<string[] | null> {
  if (
    !Number.isInteger(anio) ||
    !Number.isInteger(mes) ||
    mes < 1 ||
    mes > 12
  ) {
    return null;
  }
  const desde = new Date(Date.UTC(anio, mes - 1, 1)).toISOString();
  const hasta = new Date(Date.UTC(anio, mes, 0)).toISOString();
  try {
    const fechas = await fechasOcupadas(await resolverTenant(), desde, hasta);
    return fechas.map((f) => f.slice(0, 10));
  } catch {
    return null;
  }
}

/** W4: aviso en vivo al elegir la fecha; nulo si no se pudo revisar. */
export async function revisarFecha(fecha: string): Promise<boolean | null> {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(fecha)) return null;
  try {
    return await fechaOcupada(await resolverTenant(), `${fecha}T00:00:00.000Z`);
  } catch {
    return null;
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
  const categorias = datos
    .getAll("categories")
    .filter((c): c is string => typeof c === "string");

  const valores: ValoresRegistro = {
    name: nombre,
    phone: texto(datos, "phone"),
    email: texto(datos, "email"),
    type: tipo,
    date: fecha,
    guests: texto(datos, "guests"),
    place: texto(datos, "place"),
    comments: texto(datos, "comments"),
    categories: categorias,
  };
  const falla = (campo: string, error: string): EstadoRegistro => ({
    campo,
    error,
    valores,
  });

  if (!nombre) return falla("name", "Escribe tu nombre.");
  if (telefono.length !== 10) {
    return falla("phone", "Tu WhatsApp debe tener 10 dígitos.");
  }
  if (!TIPOS.includes(tipo)) return falla("type", "Elige el tipo de evento.");
  if (!/^\d{4}-\d{2}-\d{2}$/.test(fecha)) {
    return falla("date", "Elige la fecha de tu evento.");
  }
  const fechaUtc = `${fecha}T00:00:00.000Z`;

  let token: string;
  try {
    if (await fechaOcupada(tenant, fechaUtc)) {
      return falla("date", "Esa fecha ya está ocupada. Elige otra, por favor.");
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
      categories: categorias.length > 0 ? categorias : undefined,
      source: texto(datos, "source") || undefined,
    });
    token = enlace.token;
  } catch (e) {
    return {
      valores,
      error:
        e instanceof ErrorApi
          ? e.message
          : "No pudimos enviar tu registro. Revisa tu conexión e intenta de nuevo; tus datos siguen aquí.",
    };
  }
  const app = process.env.APP_URL ?? "http://localhost:5000";
  redirect(`${app}/mi-evento/${encodeURIComponent(token)}/cotizar`);
}
