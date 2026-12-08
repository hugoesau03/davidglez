import Image from "next/image";
import Link from "next/link";
import type { ReactNode } from "react";
import type { CategoriaPublica, Marca, Sitio } from "@/lib/api";
import { variablesDeMarca } from "@/lib/colores";
import { linkDeRed, urlSegura } from "@/lib/tenant";
import { Animaciones } from "./animaciones";
import { PantallaCarga } from "./pantalla-carga";
import { Encabezado, type EnlaceMenu } from "./encabezado";
import { IconoFacebook, IconoInstagram, IconoWhatsapp } from "./iconos";

/** Link de WhatsApp del planeador con un mensaje listo; nulo si no tiene. */
export function linkWhatsapp(contenido: Sitio) {
  const numero = contenido.whatsapp?.replace(/\D/g, "");
  if (!numero || numero.length < 10) return undefined;
  const mensaje = `Hola ${contenido.tenantName}, me gustaría platicar sobre lo que imagino.`;
  return `https://wa.me/52${numero.slice(-10)}?text=${encodeURIComponent(mensaje)}`;
}

export const hayContacto = (c: Sitio) =>
  Boolean(
    c.whatsapp || c.phone || c.email || c.address || c.instagram || c.facebook,
  );

/** Encabezado, pie y WhatsApp flotante, con los colores del planeador. */
export function Marco({
  datos,
  contenido,
  children,
}: {
  datos: Marca;
  contenido: Sitio;
  lista: CategoriaPublica[];
  children: ReactNode;
}) {
  const logo = urlSegura(datos.logoUrl);
  const enlaces: EnlaceMenu[] = [
    ...(contenido.about || contenido.aboutImageUrl
      ? [{ href: "/#nosotros", texto: "Nosotros" }]
      : []),
    { href: "/#galeria", texto: "Galería" },
    { href: "/#portal", texto: "Tu portal" },
    ...(contenido.faq.length > 0
      ? [{ href: "/#preguntas", texto: "Preguntas" }]
      : []),
    ...(hayContacto(contenido)
      ? [{ href: "/#contacto", texto: "Contacto" }]
      : []),
  ];
  const whatsapp = linkWhatsapp(contenido);
  const aviso = urlSegura(datos.privacyNoticeUrl);

  return (
    <div
      style={variablesDeMarca(datos.primaryColor, datos.secondaryColor)}
      className="flex flex-1 flex-col"
    >
      <PantallaCarga nombre={datos.tenantName} logoUrl={logo} />
      <Animaciones />
      <Encabezado nombre={datos.tenantName} logoUrl={logo} enlaces={enlaces} />
      <main className="flex-1 overflow-x-clip">{children}</main>
      <footer className="border-t border-acento/40 bg-negro text-zinc-300">
        <div className="mx-auto grid max-w-6xl gap-8 px-4 py-12 sm:grid-cols-2">
          <div>
            {logo ? (
              <Image
                src={logo}
                alt={datos.tenantName}
                width={192}
                height={72}
                unoptimized
                className="h-18 w-auto object-contain"
              />
            ) : (
              <p className="font-titulo text-xl text-white">
                {datos.tenantName}
              </p>
            )}
            {contenido.address ? (
              <p className="mt-2 text-sm">{contenido.address}</p>
            ) : null}
            <div className="mt-3 flex gap-1">
              {contenido.instagram ? (
                <a
                  href={linkDeRed("instagram", contenido.instagram)}
                  aria-label="Instagram"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="-ml-3 flex size-12 items-center justify-center transition-colors hover:text-white"
                >
                  <IconoInstagram />
                </a>
              ) : null}
              {contenido.facebook ? (
                <a
                  href={linkDeRed("facebook", contenido.facebook)}
                  aria-label="Facebook"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="flex size-12 items-center justify-center transition-colors hover:text-white"
                >
                  <IconoFacebook />
                </a>
              ) : null}
            </div>
          </div>
          <ul className="grid grid-cols-2 content-start gap-x-6 text-sm sm:justify-self-end">
            {[
              ...enlaces,
              { href: "/#registro", texto: "Comenzar" },
              { href: "/#mi-evento", texto: "Mi evento" },
            ].map((e) => (
              <li key={e.href}>
                <Link
                  href={e.href}
                  className="flex min-h-11 items-center transition-colors hover:text-white"
                >
                  {e.texto}
                </Link>
              </li>
            ))}
            {aviso ? (
              <li>
                <a
                  href={aviso}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="flex min-h-11 items-center transition-colors hover:text-white"
                >
                  Aviso de privacidad
                </a>
              </li>
            ) : null}
          </ul>
        </div>
        <p className="border-t border-white/10 py-5 text-center text-sm text-zinc-400">
          © {new Date().getFullYear()} {datos.tenantName}
        </p>
      </footer>
      {whatsapp ? (
        <a
          href={whatsapp}
          target="_blank"
          rel="noopener noreferrer"
          aria-label={`Escribir a ${datos.tenantName} por WhatsApp`}
          className="group fixed bottom-4 right-4 z-20 flex size-14 items-center justify-center rounded-full border border-acento bg-negro text-acento-oscuro shadow-xl transition hover:brightness-150"
        >
          <span
            aria-hidden="true"
            className="absolute inset-0 rounded-full border border-acento motion-safe:animate-onda"
          />
          <IconoWhatsapp className="size-6 transition-transform motion-safe:group-hover:scale-110" />
        </a>
      ) : null}
    </div>
  );
}
