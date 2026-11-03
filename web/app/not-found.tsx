import Link from "next/link";
import { botonPrincipal } from "./estilos";

export default function NoEncontrada() {
  return (
    <main className="flex flex-1 flex-col items-center justify-center gap-4 p-8 text-center">
      <h1 className="text-2xl font-extrabold">No encontramos esta página</h1>
      <p className="max-w-md text-zinc-600">
        Puede que el link haya cambiado. Desde el inicio puedes ver todo lo que
        ofrecemos.
      </p>
      <Link href="/" className={botonPrincipal}>
        Ir al inicio
      </Link>
    </main>
  );
}
