// Genera una muestra estática del diseño completo para hosting sin Node.js (p. ej. public_html).
// No cambia el sitio normal: trabaja sobre una copia y falla si el código ya no coincide.
//
//   node scripts/sitio-estatico.mjs [--dominio https://suempresa.com]
//
// Necesita el servidor de datos encendido: textos, fotos y fechas se leen al generar.
// Es solo para mostrar: el formulario y "Mi evento" responden, pero no envían nada a ningún lado.
import { spawnSync } from "node:child_process";
import { cpSync, existsSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { homedir } from "node:os";
import { join, resolve } from "node:path";
import { parseArgs } from "node:util";

const { values: args } = parseArgs({
  options: {
    dominio: { type: "string" },
    salida: { type: "string" },
  },
});
const dominio = args.dominio?.replace(/\/$/, "");
if (dominio && !/^https?:\/\/[^/]+$/.test(dominio)) throw new Error("--dominio: https://suempresa.com");
const salida = resolve(args.salida ?? join(homedir(), "Downloads", "aether-web-estatica"));

// Fechas ocupadas de los meses que deja recorrer el calendario.
const ahora = new Date();
const ocupadas = [];
for (let i = 0; i <= 24; i++) {
  const respuesta = await fetch(`${process.env.API_URL ?? "http://localhost:8080"}/registro`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      method: "fechasOcupadas",
      tenant: process.env.DEFAULT_TENANT ?? "demo",
      desde: new Date(Date.UTC(ahora.getUTCFullYear(), ahora.getUTCMonth() + i, 1)).toISOString(),
      hasta: new Date(Date.UTC(ahora.getUTCFullYear(), ahora.getUTCMonth() + i + 1, 0)).toISOString(),
    }),
  });
  if (!respuesta.ok) throw new Error(`El servidor de datos respondió ${respuesta.status}: ${await respuesta.text()}`);
  ocupadas.push(...(await respuesta.json()).map((f) => f.slice(0, 10)));
}

const web = resolve(import.meta.dirname, "..");
const obra = join(web, ".estatico");
rmSync(obra, { recursive: true, force: true });
mkdirSync(obra);
for (const c of ["app", "lib"]) cpSync(join(web, c), join(obra, c), { recursive: true });
for (const a of ["tsconfig.json", "package.json", "postcss.config.mjs"]) {
  if (existsSync(join(web, a))) cpSync(join(web, a), join(obra, a));
}
mkdirSync(join(obra, "public"));
cpSync(join(web, "public", "img"), join(obra, "public", "img"), {
  recursive: true,
  filter: (o) => !o.endsWith("Reel WP HD 1.mp4"),
});
writeFileSync(
  join(obra, "public", ".htaccess"),
  "ErrorDocument 404 /404.html\nOptions -Indexes\n",
);

function parchar(archivo, cambios) {
  const ruta = join(obra, archivo);
  let s = readFileSync(ruta, "utf8").replace(/\r\n/g, "\n");
  for (const [de, a] of cambios) {
    const antes = s;
    s = s.replace(de, typeof a === "function" ? a : () => a);
    if (s === antes) throw new Error(`${archivo}: ya no coincide ${String(de).slice(0, 70)}`);
  }
  writeFileSync(ruta, s);
}

writeFileSync(
  join(obra, "next.config.ts"),
  `import type { NextConfig } from "next";
const nextConfig: NextConfig = {
  output: "export",
  trailingSlash: true,
  images: { unoptimized: true },
  turbopack: {
    root: ${JSON.stringify(web)},
    rules: { "*.css": { loaders: ["@tailwindcss/turbopack"], as: "*.css" } },
  },
};
export default nextConfig;
`,
);

parchar("lib/tenant.ts", [
  [`import { headers } from "next/headers";\n`, ""],
  [/const host = \(\(await headers\(\)\)[\s\S]*?return process\.env\.DEFAULT_TENANT \?\? "demo";/, `return process.env.DEFAULT_TENANT ?? "demo";`],
  [
    `return { tenant, datos, contenido, lista };`,
    // Las fotos locales pasan a ser rutas del propio sitio.
    `return JSON.parse(
    JSON.stringify({ tenant, datos, contenido, lista }).replace(/https?:\\/\\/localhost:\\d+\\/img\\//g, "/img/"),
  ) as { tenant: string; datos: typeof datos; contenido: typeof contenido; lista: typeof lista };`,
  ],
  [/const host = \(await headers\(\)\)\.get\("host"\)[\s\S]*?return `\$\{protocolo\}:\/\/\$\{host\}`;/, `return ${JSON.stringify(dominio ?? "")};`],
  [`  if (!url) return undefined;\n`, `  if (!url) return undefined;\n  if (url.startsWith("/")) return url;\n`],
]);

// Sin servidor las acciones corren en el navegador: validan igual, pero no envían nada.
parchar("app/actions.ts", [
  [/^"use server";\n\n/, ""],
  [/import \{[\s\S]*?\} from "@\/lib\/api";\nimport \{ resolverTenant \} from "@\/lib\/tenant";\n/, `const OCUPADAS: string[] = ${JSON.stringify(ocupadas)};\n`],
  [/try \{\n\s*await enviarLinkDelPortal[\s\S]*?\n  \}\n\}/, `return { ok: true };\n}`],
  [/const desde = new Date[\s\S]*?\n  \} catch \{\n    return null;\n  \}/, "const prefijo = `${anio}-${String(mes).padStart(2, \"0\")}`;\n  return OCUPADAS.filter((f) => f.startsWith(prefijo));"],
  [`  const tenant = await resolverTenant();\n`, ""],
  [/const fechaUtc = [\s\S]*?\n  return \{ ok: true, nombre \};/, `if (OCUPADAS.includes(fecha)) {
    return falla("date", "Esa fecha ya está ocupada. Elige otra, por favor.");
  }
  return { ok: true, nombre };`],
]);

const metadatos = dominio
  ? []
  : [
      [`metadataBase: new URL(await origenDelSitio()),`, ""],
      [/\n\s*alternates: \{[^\n]*\},/, ""],
    ];

parchar("app/page.tsx", [
  ...metadatos,
  ...(dominio ? [] : [[`images: imagen ? [imagen] : undefined,`, ""], [`twitter: { card: imagen ? "summary_large_image" : "summary" },`, ""]]),
  [/export default async function Inicio\(\{[\s\S]*?\}\) \{\n/, "export default async function Inicio() {\n"],
  [
    `const parametros = await searchParams;`,
    `const parametros: { categoria?: string; fecha?: string; utm_source?: string } = {};`,
  ],
]);

parchar("app/servicios/[slug]/page.tsx", [
  ...metadatos,
  [
    `async function buscar(params`,
    `export async function generateStaticParams() {
  const { lista } = await cargarPlaneador();
  return lista.map((c) => ({ slug: slug(c.name) }));
}

async function buscar(params`,
  ],
]);

// La marca del sistema no aparece frente al cliente, tampoco en la página 404.
parchar("app/layout.tsx", [
  [`import "./globals.css";`, `import { cargarPlaneador } from "@/lib/tenant";\nimport "./globals.css";`],
  [
    /export const metadata: Metadata = \{[\s\S]*?\};/,
    `export async function generateMetadata(): Promise<Metadata> {
  const { datos } = await cargarPlaneador();
  return { title: datos.tenantName };
}`,
  ],
]);

if (dominio) {
  parchar("app/sitemap.ts", [[`export default async function`, `export const dynamic = "force-static";\nexport default async function`]]);
  parchar("app/robots.ts", [[`export default async function`, `export const dynamic = "force-static";\nexport default async function`]]);
} else {
  rmSync(join(obra, "app", "sitemap.ts"));
  rmSync(join(obra, "app", "robots.ts"));
}

/** La exportación anida `__next.x/$d$y/z.txt`, pero el navegador pide `__next.x.$d$y.z.txt`. */
function aplanar(carpeta) {
  for (const e of readdirSync(carpeta, { withFileTypes: true })) {
    if (!e.isDirectory()) continue;
    const ruta = join(carpeta, e.name);
    if (!e.name.startsWith("__next.")) {
      aplanar(ruta);
      continue;
    }
    const mover = (dir, prefijo) => {
      for (const h of readdirSync(dir, { withFileTypes: true })) {
        const nombre = `${prefijo}.${h.name}`;
        if (h.isDirectory()) mover(join(dir, h.name), nombre);
        else cpSync(join(dir, h.name), join(carpeta, nombre));
      }
    };
    mover(ruta, e.name);
    rmSync(ruta, { recursive: true });
  }
}

const next = join(web, "node_modules", "next", "dist", "bin", "next");
const r = spawnSync(process.execPath, [next, "build"], { cwd: obra, stdio: "inherit" });
if (r.status !== 0) process.exit(r.status ?? 1);

rmSync(salida, { recursive: true, force: true });
cpSync(join(obra, "out"), salida, { recursive: true });
aplanar(salida);
rmSync(obra, { recursive: true, force: true });
console.log(`Listo: ${salida}`);
