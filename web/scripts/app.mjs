// Compila la app Flutter para publicarla en /app del sitio de cada planeador
// (davidgonzalez.aethereventos.mx/app/...) y la copia a public/app, de donde
// Next.js la sirve. Uso: npm run app
//
// Variables opcionales (se pasan a la app con --dart-define):
//   DOMINIO_BASE   dominio de los planeadores; igual que BASE_DOMAIN del sitio.
//   SITE_TENANT    un solo planeador en cualquier dominio (davidgonzalez); igual que en el sitio.
//   SERVER_URL     dirección del servidor Serverpod en producción.
//   DEMO_LOGIN     habilita los accesos de demostración en desarrollo.
import { execSync } from "node:child_process";
import { cpSync, existsSync, rmSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const web = join(dirname(fileURLToPath(import.meta.url)), "..");
const app = join(web, "..", "app");
const destino = join(web, "public", "app");

const defines = ["APP_BASE_PATH=/app"];
const dominio = process.env.DOMINIO_BASE ?? process.env.BASE_DOMAIN;
if (dominio) defines.push(`DOMINIO_BASE=${dominio}`);
if (process.env.SITE_TENANT)
  defines.push(`SITE_TENANT=${process.env.SITE_TENANT}`);
if (process.env.SERVER_URL)
  defines.push(`SERVER_URL=${process.env.SERVER_URL}`);
if (process.env.DEMO_LOGIN === "true") defines.push("DEMO_LOGIN=true");

execSync(
  [
    // Sin CDN: el motor de dibujo (CanvasKit) y las fuentes van con la app,
    // así no depende de los servidores de Google para abrir.
    "flutter build web --release --base-href /app/ --no-web-resources-cdn",
    ...defines.map((d) => `--dart-define=${d}`),
  ].join(" "),
  { cwd: app, stdio: "inherit" },
);

const build = join(app, "build", "web");
if (!existsSync(join(build, "index.html"))) {
  throw new Error("No se generó app/build/web/index.html");
}
rmSync(destino, { recursive: true, force: true });
cpSync(build, destino, { recursive: true });
console.log(`App copiada a ${destino}`);
