import { EsqueletoPagina } from "../../esqueleto";

/** Mientras carga la página de un servicio: sin portada, solo sus opciones. */
export default function Cargando() {
  return <EsqueletoPagina portada={false} />;
}
