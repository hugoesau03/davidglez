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
  fromPrice?: number;
  examples: string[];
  options: {
    name: string;
    photoUrl?: string;
    price: number;
    unit: string;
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
  instagram?: string;
  facebook?: string;
  eventsDone?: number;
  rating?: number;
  faq: { question: string; answer: string }[];
  about?: string;
  heroImageUrl?: string;
  aboutImageUrl?: string;
  bannerImageUrl?: string;
  reviews: { author: string; text: string; eventLabel?: string }[];
  gallery: { url: string; eventLabel?: string; caption?: string }[];
  eventTypes: string[];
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
    next: { revalidate },
  });
  const texto = await respuesta.text();
  if (!respuesta.ok) {
    let codigo = "error";
    let mensaje = "No pudimos completar la solicitud.";
    try {
      const cuerpo = JSON.parse(texto) as { code?: string; message?: string };
      codigo = cuerpo.code ?? codigo;
      mensaje = cuerpo.message ?? mensaje;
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
