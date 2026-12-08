// Cliente HTTP de los endpoints públicos de Serverpod. La página web no tiene
// lógica de negocio: solo lee datos públicos y envía el registro.

const API_URL = process.env.API_URL ?? "http://localhost:8080";

export type Marca = {
  tenantName: string;
  logoUrl?: string;
  primaryColor?: string;
  secondaryColor?: string;
  privacyNoticeUrl?: string;
};

export type CategoriaPublica = {
  name: string;
  imageUrl?: string;
  optionCount: number;
  examples: string[];
  options: {
    name: string;
    photoUrl?: string;
  }[];
};

export type Sitio = {
  tenantName: string;
  headline?: string;
  subheadline?: string;
  whatsapp?: string;
  phone?: string;
  email?: string;
  address?: string;
  /** Pin del mapa de contacto: "latitud,longitud". */
  mapCoords?: string;
  instagram?: string;
  facebook?: string;
  eventsDone?: number;
  rating?: number;
  faq: { question: string; answer: string }[];
  about?: string;
  heroImageUrl?: string;
  heroVideoUrl?: string;
  reelUrl?: string;
  aboutImageUrl?: string;
  bannerImageUrl?: string;
  reviews: { author: string; text: string; eventLabel?: string }[];
  /** `album`: las fotos con el mismo valor van en un solo cuadro (carrusel). */
  gallery: {
    url: string;
    eventLabel?: string;
    caption?: string;
    album?: string;
  }[];
  celebrations: { url: string; eventLabel?: string; caption?: string }[];
  process: { title: string; text: string }[];
  values: { title: string; text: string }[];
  eventTypes: string[];
  /** Nombre de cada tipo como lo llama el planeador (clave → nombre). */
  eventTypeNames?: Record<string, string>;
  /** Tipos activos para el formulario de registro, en su orden. */
  eventTypeOptions?: { key: string; name: string }[];
};

export type Registro = {
  name: string;
  phone: string;
  email?: string;
  type: string;
  date: string;
  guests?: number;
  place?: string;
  comments?: string;
  categories?: string[];
  source?: string;
};

export class ErrorApi extends Error {
  constructor(
    public code: string,
    message: string,
  ) {
    super(message);
  }
}

async function llamar<T>(
  endpoint: string,
  method: string,
  params: Record<string, unknown>,
  revalidate = 60,
): Promise<T> {
  const respuesta = await fetch(`${API_URL}/${endpoint}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ method, ...params }),
    // Etiquetado por planeador: al guardar en el panel, el servidor renueva
    // solo su caché (app/api/revalidar).
    next: {
      revalidate,
      tags:
        typeof params.tenant === "string"
          ? [`planeador:${params.tenant}`]
          : undefined,
    },
  });
  const texto = await respuesta.text();
  if (!respuesta.ok) {
    let codigo = "error";
    let mensaje = "No pudimos completar la solicitud.";
    try {
      // Serverpod manda la excepción dentro de `data`.
      const cuerpo = JSON.parse(texto) as {
        code?: string;
        message?: string;
        data?: { code?: string; message?: string };
      };
      codigo = cuerpo.data?.code ?? cuerpo.code ?? codigo;
      mensaje = cuerpo.data?.message ?? cuerpo.message ?? mensaje;
    } catch {
      // Respuesta que no es JSON: se queda el mensaje genérico.
    }
    throw new ErrorApi(codigo, mensaje);
  }
  return (texto ? JSON.parse(texto) : null) as T;
}

export const marca = (tenant: string) =>
  llamar<Marca>("registro", "marca", { tenant });

export const categorias = (tenant: string) =>
  llamar<CategoriaPublica[]>("registro", "categorias", { tenant });

export const sitio = (tenant: string) =>
  llamar<Sitio>("registro", "sitio", { tenant });

export const enviarLinkDelPortal = (tenant: string, phone: string) =>
  llamar<null>("registro", "enviarLinkDelPortal", { tenant, phone }, 0);

export const fechaOcupada = (tenant: string, fecha: string) =>
  llamar<boolean>("registro", "fechaOcupada", { tenant, fecha }, 0);

export const fechasOcupadas = (tenant: string, desde: string, hasta: string) =>
  llamar<string[]>("registro", "fechasOcupadas", { tenant, desde, hasta }, 60);

export const registrar = (tenant: string, datos: Registro) =>
  llamar<{ token: string }>("registro", "registrar", { tenant, datos }, 0);

/** Lo que ve un invitado en su invitación (personalizada para él). */
export type Invitacion = {
  guestName: string;
  tenantName: string;
  tenantSubdomain?: string;
  logoUrl?: string;
  logoOnLightUrl?: string;
  primaryColor?: string;
  secondaryColor?: string;
  heroImageUrl?: string;
  eventType: string;
  eventTypeName?: string;
  date: string;
  place?: string;
  seatsAssigned: number;
  rsvp: "pendiente" | "enviado" | "confirmado" | "noAsistira" | "sinRespuesta";
  seatsConfirmed?: number;
  tableLabel?: string;
  personalMessage?: string;
  message?: string;
  dressCode?: string;
  giftLinks: string[];
  program: { minuteOfDay: number; title: string; notes?: string }[];
  token: string;
};

/** Sin caché: cada invitado ve su estado al momento. */
export const invitacion = (token: string) =>
  llamar<Invitacion>("rsvp", "invitacion", { token }, 0);

/** El invitado abrió su invitación (desde el navegador). */
export const marcarInvitacionAbierta = (token: string) =>
  llamar<null>("rsvp", "marcarAbierta", { token }, 0);

export const responderInvitacion = (
  token: string,
  asistira: boolean,
  personas: number,
) => llamar<Invitacion>("rsvp", "responder", { token, asistira, personas }, 0);
