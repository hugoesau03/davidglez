"use client";

import Link from "next/link";
import { useState, useTransition } from "react";
import { ocupadasDelMes } from "./actions";
import { IconoAtras, IconoFlecha } from "./iconos";

const DIAS = ["Dom", "Lun", "Mar", "Mié", "Jue", "Vie", "Sáb"];
const MESES = [
  "enero",
  "febrero",
  "marzo",
  "abril",
  "mayo",
  "junio",
  "julio",
  "agosto",
  "septiembre",
  "octubre",
  "noviembre",
  "diciembre",
];
const MESES_ADELANTE = 24;

const dosDigitos = (n: number) => String(n).padStart(2, "0");

/** "2027-05-20" → "20 de mayo de 2027". */
export function fechaLarga(fecha: string) {
  const [anio, mes, dia] = fecha.split("-").map(Number);
  return `${dia} de ${MESES[mes - 1]} de ${anio}`;
}

/**
 * W3 · Disponibilidad: días ocupados tachados y pasados apagados. Tocar un día
 * libre lo elige para el registro. Nunca muestra quién ocupa una fecha.
 */
export function Calendario({
  hoy,
  ocupadasIniciales,
  seleccionada,
  alElegir,
}: {
  /** AAAA-MM-DD en México. */
  hoy: string;
  ocupadasIniciales: string[];
  seleccionada: string;
  alElegir: (fecha: string) => void;
}) {
  const [anioHoy, mesHoy] = hoy.split("-").map(Number);
  const [vista, setVista] = useState({ anio: anioHoy, mes: mesHoy });
  const [ocupadas, setOcupadas] = useState(ocupadasIniciales);
  const [fallo, setFallo] = useState(false);
  const [cargando, iniciar] = useTransition();

  const adelanto = (vista.anio - anioHoy) * 12 + vista.mes - mesHoy;

  function ir(anio: number, mes: number) {
    setVista({ anio, mes });
    setFallo(false);
    iniciar(async () => {
      const r = await ocupadasDelMes(anio, mes);
      if (r === null) setFallo(true);
      else setOcupadas(r);
    });
  }

  function mover(delta: number) {
    const total = vista.anio * 12 + (vista.mes - 1) + delta;
    ir(Math.floor(total / 12), (total % 12) + 1);
  }

  const inicio = new Date(Date.UTC(vista.anio, vista.mes - 1, 1)).getUTCDay();
  const dias = new Date(Date.UTC(vista.anio, vista.mes, 0)).getUTCDate();
  const prefijo = `${vista.anio}-${dosDigitos(vista.mes)}`;
  const flecha =
    "flex size-12 cursor-pointer items-center justify-center rounded-full transition-colors hover:bg-zinc-100 disabled:cursor-default disabled:opacity-30 disabled:hover:bg-transparent";

  return (
    <div>
      <div className="flex items-center justify-between">
        <button
          type="button"
          onClick={() => mover(-1)}
          disabled={adelanto <= 0}
          aria-label="Mes anterior"
          className={flecha}
        >
          <IconoAtras />
        </button>
        <h3 className="text-lg font-bold capitalize" aria-live="polite">
          {MESES[vista.mes - 1]} {vista.anio}
        </h3>
        <button
          type="button"
          onClick={() => mover(1)}
          disabled={adelanto >= MESES_ADELANTE}
          aria-label="Mes siguiente"
          className={flecha}
        >
          <IconoFlecha />
        </button>
      </div>

      <div
        className={`mt-3 grid grid-cols-7 gap-1 text-center transition-opacity ${cargando ? "opacity-50" : ""}`}
        aria-busy={cargando}
      >
        {DIAS.map((d) => (
          <div
            key={d}
            className="py-2 text-xs font-semibold uppercase tracking-wide text-zinc-500"
          >
            {d}
          </div>
        ))}
        {Array.from({ length: inicio }, (_, i) => (
          <div key={`vacio-${i}`} />
        ))}
        {Array.from({ length: dias }, (_, i) => {
          const dia = i + 1;
          const fecha = `${prefijo}-${dosDigitos(dia)}`;
          const nombre = `${dia} de ${MESES[vista.mes - 1]}`;
          const base =
            "flex aspect-square min-h-11 items-center justify-center rounded-full text-sm";
          if (fecha < hoy) {
            return (
              <span
                key={fecha}
                aria-label={`${nombre}, ya pasó`}
                className={`${base} text-zinc-300`}
              >
                {dia}
              </span>
            );
          }
          if (ocupadas.includes(fecha)) {
            return (
              <span
                key={fecha}
                aria-label={`${nombre}, ocupada`}
                className={`${base} bg-zinc-100 text-zinc-500 line-through`}
              >
                {dia}
              </span>
            );
          }
          return (
            <Link
              key={fecha}
              href={`/?fecha=${fecha}#registro`}
              prefetch={false}
              scroll={false}
              onClick={(e) => {
                e.preventDefault();
                alElegir(fecha);
              }}
              aria-label={`${nombre}, libre. Elegir esta fecha`}
              aria-current={fecha === seleccionada ? "date" : undefined}
              className={`${base} border font-semibold transition-colors focus-visible:outline-2 focus-visible:outline-acento-texto ${fecha === seleccionada ? "border-acento-oscuro bg-acento-oscuro text-sobre-acento" : `hover:border-acento hover:bg-acento/15 ${fecha === hoy ? "border-zinc-300" : "border-transparent"}`}`}
            >
              {dia}
            </Link>
          );
        })}
      </div>

      {fallo ? (
        <p role="alert" className="mt-3 text-sm font-semibold text-red-700">
          No pudimos revisar este mes.{" "}
          <button
            type="button"
            onClick={() => ir(vista.anio, vista.mes)}
            className="cursor-pointer underline"
          >
            Intentar de nuevo
          </button>
        </p>
      ) : null}

      <ul className="mt-4 flex flex-wrap gap-x-5 gap-y-1 text-sm text-zinc-600">
        <li className="flex items-center gap-2">
          <span
            aria-hidden="true"
            className="flex size-6 items-center justify-center rounded-full border border-acento text-xs font-semibold text-zinc-900"
          >
            8
          </span>
          Libre
        </li>
        <li className="flex items-center gap-2">
          <span
            aria-hidden="true"
            className="flex size-6 items-center justify-center rounded-full bg-acento-oscuro text-xs font-semibold text-sobre-acento"
          >
            8
          </span>
          Elegida
        </li>
        <li className="flex items-center gap-2">
          <span
            aria-hidden="true"
            className="flex size-6 items-center justify-center rounded-full bg-zinc-100 text-xs text-zinc-500 line-through"
          >
            8
          </span>
          Ocupada
        </li>
      </ul>
    </div>
  );
}
