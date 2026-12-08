"use client";

import {
  startTransition,
  useActionState,
  useEffect,
  useRef,
  useState,
  type FormEvent,
} from "react";
import { enviarRegistro, type EstadoRegistro } from "./actions";
import { Calendario, fechaLarga } from "./calendario";
import { botonPrincipal, campo, etiqueta } from "./estilos";
import { IconoPalomita } from "./iconos";

/** Si el servidor aún no manda los tipos del planeador. */
const TIPOS_BASE = [
  { key: "boda", name: "Boda" },
  { key: "xv_anos", name: "XV años" },
  { key: "bautizo", name: "Bautizo" },
  { key: "primera_comunion", name: "Primera comunión" },
  { key: "empresarial", name: "Evento empresarial" },
  { key: "renta", name: "Renta de mobiliario" },
];

/** Error debajo del campo que lo causó. */
function ErrorCampo({
  id,
  estado,
  de,
}: {
  id: string;
  estado: EstadoRegistro;
  de: string;
}) {
  if (estado.campo !== de) return null;
  return (
    <span id={id} role="alert" className="text-sm font-semibold text-red-700">
      {estado.error}
    </span>
  );
}

/**
 * W3 y W4 · La fecha se elige en el calendario y los datos van a un lado. Al
 * enviarlos llegan como prospecto al panel: el planeador contacta a la persona
 * y le genera el link de su portal.
 */
export function FormularioRegistro({
  planeador,
  tipos,
  avisoUrl,
  hoy,
  ocupadas,
  categoriaInicial,
  fechaInicial,
  origen,
}: {
  planeador: string;
  /** Tipos activos del planeador (Configuración → Tipos de evento). */
  tipos?: { key: string; name: string }[];
  avisoUrl?: string;
  /** AAAA-MM-DD en México. */
  hoy: string;
  ocupadas: string[];
  /** Servicio desde el que llegó; el planeador lo ve en las notas del evento. */
  categoriaInicial?: string;
  fechaInicial?: string;
  /** utm_source con el que llegó el visitante. */
  origen?: string;
}) {
  const [estado, accion, enviando] = useActionState<EstadoRegistro, FormData>(
    enviarRegistro,
    {},
  );
  const [fecha, setFecha] = useState(fechaInicial ?? "");
  const datos = useRef<HTMLDivElement>(null);
  const gracias = useRef<HTMLDivElement>(null);

  // El formulario se encoge al enviarse: la confirmación debe quedar a la vista.
  useEffect(() => {
    if (estado.ok) gracias.current?.scrollIntoView({ block: "center" });
  }, [estado.ok]);

  function elegir(dia: string) {
    setFecha(dia);
    // En celular los datos quedan debajo del calendario.
    if (matchMedia("(max-width: 1023px)").matches) {
      datos.current?.scrollIntoView();
    }
  }

  // Por aquí no pasa el restablecimiento que React hace tras un `action`: un
  // envío rechazado no le borra nada a la persona. Sin JavaScript se usa `action`.
  function alEnviar(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const formulario = new FormData(e.currentTarget);
    startTransition(() => accion(formulario));
  }

  if (estado.ok) {
    return (
      <div
        ref={gracias}
        role="status"
        className="scroll-mt-24 py-8 text-center"
      >
        <span className="mx-auto flex size-16 items-center justify-center rounded-full border border-acento text-acento-texto motion-safe:animate-entrar">
          <IconoPalomita className="size-7" />
        </span>
        <h3 className="mt-5 font-titulo text-2xl sm:text-3xl">
          Gracias, {estado.nombre}
        </h3>
        <p className="mx-auto mt-3 max-w-md text-lg leading-relaxed text-zinc-600">
          Ya tenemos tus datos. {planeador} se pondrá en contacto contigo para
          platicar de lo que imaginas y preparar tu portal privado.
        </p>
      </div>
    );
  }

  const v = estado.valores ?? {};
  const valor = (nombre: string) => {
    const x = v[nombre];
    return typeof x === "string" ? x : undefined;
  };
  const hayOpcional = Boolean(
    valor("guests") || valor("place") || valor("comments"),
  );
  const invalido = (de: string) =>
    estado.campo === de
      ? { "aria-invalid": true, "aria-describedby": `error-${de}` }
      : {};

  return (
    <form
      action={accion}
      onSubmit={alEnviar}
      className="grid gap-10 lg:grid-cols-2 lg:gap-12"
      noValidate
    >
      {origen ? <input type="hidden" name="source" value={origen} /> : null}
      {categoriaInicial ? (
        <input type="hidden" name="categories" value={categoriaInicial} />
      ) : null}
      <input type="hidden" name="date" value={fecha} />

      <div id="disponibilidad" className="scroll-mt-24">
        <p className="mb-2 font-semibold">Elige tu fecha</p>
        <Calendario
          hoy={hoy}
          ocupadasIniciales={ocupadas}
          seleccionada={fecha}
          alElegir={elegir}
        />
        <p
          aria-live="polite"
          className={`mt-4 flex min-h-6 items-center gap-2 text-sm font-semibold ${fecha ? "text-green-800" : "text-zinc-600"}`}
        >
          {fecha ? (
            <>
              <IconoPalomita className="size-4" /> {fechaLarga(fecha)}
            </>
          ) : (
            "Toca un día libre en el calendario."
          )}
        </p>
        <ErrorCampo id="error-date" estado={estado} de="date" />
      </div>

      <div ref={datos} className="grid scroll-mt-24 content-start gap-5">
        <label className={etiqueta}>
          Tu nombre
          <input
            name="name"
            required
            autoComplete="name"
            defaultValue={valor("name")}
            className={campo}
            {...invalido("name")}
          />
          <ErrorCampo id="error-name" estado={estado} de="name" />
        </label>
        <label className={etiqueta}>
          WhatsApp (10 dígitos)
          <input
            name="phone"
            required
            type="tel"
            inputMode="numeric"
            autoComplete="tel-national"
            placeholder="55 1234 5678"
            defaultValue={valor("phone")}
            className={campo}
            {...invalido("phone")}
          />
          <ErrorCampo id="error-phone" estado={estado} de="phone" />
        </label>
        <label className={etiqueta}>
          Correo (opcional)
          <input
            name="email"
            type="email"
            autoComplete="email"
            defaultValue={valor("email")}
            className={campo}
          />
        </label>
        <label className={etiqueta}>
          Tipo de evento
          <select
            name="type"
            required
            defaultValue={valor("type") ?? ""}
            className={`${campo} cursor-pointer`}
            {...invalido("type")}
          >
            <option value="" disabled>
              Elige uno
            </option>
            {(tipos && tipos.length > 0 ? tipos : TIPOS_BASE).map((t) => (
              <option key={t.key} value={t.key}>
                {t.name}
              </option>
            ))}
          </select>
          <ErrorCampo id="error-type" estado={estado} de="type" />
        </label>
        {/* Lo opcional va plegado para que el formulario se vea corto; lo que
            se escriba aquí se envía aunque se vuelva a plegar. */}
        <details className="group" open={hayOpcional}>
          <summary className="flex min-h-12 cursor-pointer list-none items-center font-semibold text-zinc-800">
            <span
              aria-hidden="true"
              className="mr-2 text-xl leading-none text-acento-texto transition group-open:rotate-45"
            >
              +
            </span>
            Agregar invitados, lugar o comentarios
          </summary>
          <div className="mt-2 grid gap-5">
            <div className="grid gap-5 sm:grid-cols-2">
              <label className={etiqueta}>
                Invitados aproximados
                <input
                  name="guests"
                  type="number"
                  min={1}
                  defaultValue={valor("guests")}
                  className={campo}
                />
              </label>
              <label className={etiqueta}>
                Lugar (si ya lo tienes)
                <input
                  name="place"
                  defaultValue={valor("place")}
                  className={campo}
                />
              </label>
            </div>
            <label className={etiqueta}>
              Comentarios
              <textarea
                name="comments"
                rows={3}
                defaultValue={valor("comments")}
                className={campo}
              />
            </label>
          </div>
        </details>
        {avisoUrl ? (
          <p className="text-sm text-zinc-600">
            Al enviar aceptas el{" "}
            <a
              href={avisoUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="font-semibold text-acento-texto underline"
            >
              aviso de privacidad
            </a>{" "}
            de {planeador}.
          </p>
        ) : (
          <p className="text-sm text-zinc-600">
            Al enviar, compartes tus datos con {planeador} para que se ponga en
            contacto contigo.
          </p>
        )}
        {estado.error && !estado.campo ? (
          <p role="alert" className="text-sm font-semibold text-red-700">
            {estado.error}
          </p>
        ) : null}
        <button
          type="submit"
          disabled={enviando}
          className={`${botonPrincipal} cursor-pointer`}
        >
          {enviando ? "Enviando…" : "Enviar mis datos"}
        </button>
      </div>
    </form>
  );
}
