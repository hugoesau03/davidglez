import { spawn, spawnSync } from "node:child_process";
import { closeSync, existsSync, mkdirSync, openSync } from "node:fs";
import { request } from "node:http";
import { join } from "node:path";
import { setTimeout as esperar } from "node:timers/promises";
import { fileURLToPath } from "node:url";

const raiz = fileURLToPath(new URL(".", import.meta.url));
const web = join(raiz, "web");
const servidor = join(raiz, "server", "aether_server");
const logs = join(raiz, ".dart_tool", "demo");
const api = "http://localhost:8080";
const sitio = "http://demo.localhost:3000";
const acceso = "/app/login";
const env = {
  ...process.env,
  BASE_DOMAIN: "localhost",
  DOMINIO_BASE: "localhost",
  DEFAULT_TENANT: "demo",
  API_URL: api,
  SERVER_URL: `${api}/`,
  DEMO_LOGIN: "true",
};

function ejecutar(comando, cwd) {
  const resultado = spawnSync("cmd.exe", ["/d", "/c", comando], {
    cwd,
    env,
    stdio: "inherit",
  });
  if (resultado.error) throw resultado.error;
  if (resultado.status !== 0) throw new Error(`Fallo: ${comando}`);
}

function iniciar(nombre, comando, cwd) {
  mkdirSync(logs, { recursive: true });
  const archivo = openSync(join(logs, `${nombre}.log`), "w");
  try {
    const hijo = spawn("cmd.exe", ["/d", "/c", comando], {
      cwd,
      env,
      detached: true,
      windowsHide: true,
      stdio: ["ignore", archivo, archivo],
    });
    hijo.unref();
    return hijo;
  } finally {
    closeSync(archivo);
  }
}

async function esperarServicio(nombre, hijo, disponible) {
  const limite = Date.now() + 240_000;
  while (Date.now() < limite && hijo.exitCode === null) {
    if (await disponible()) return;
    await esperar(1500);
  }
  throw new Error(`No arranco ${nombre}. Revisa ${join(logs, `${nombre}.log`)}`);
}

function pagina(ruta) {
  return new Promise((resolve) => {
    // Chrome resuelve *.localhost por su cuenta. La comprobacion usa loopback
    // con el mismo encabezado Host para que Next.js seleccione el planeador.
    const peticion = request(
      `http://127.0.0.1:3000${ruta}`,
      { headers: { Host: "demo.localhost:3000" } },
      (respuesta) => {
        respuesta.setEncoding("utf8");
        let texto = "";
        respuesta.on("data", (parte) => { texto += parte; });
        respuesta.on("end", () => resolve({ estado: respuesta.statusCode, texto }));
        respuesta.on("error", () => resolve(null));
      },
    );
    peticion.setTimeout(12_000, () => peticion.destroy());
    peticion.on("error", () => resolve(null));
    peticion.end();
  });
}

async function apiDisponible() {
  try {
    const respuesta = await fetch(api, { signal: AbortSignal.timeout(2500) });
    return respuesta.ok && (await respuesta.text()).startsWith("OK");
  } catch {
    return false;
  }
}

async function llamar(endpoint, datos) {
  const respuesta = await fetch(`${api}/${endpoint}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(datos),
    signal: AbortSignal.timeout(30_000),
  });
  const cuerpo = await respuesta.json();
  if (respuesta.ok) return cuerpo;
  const error = new Error(`Serverpod devolvio HTTP ${respuesta.status} en ${endpoint}.`);
  error.code = cuerpo.data?.code ?? cuerpo.code;
  throw error;
}

async function prepararDemo() {
  const consulta = { method: "marca", tenant: "demo" };
  try {
    return await llamar("registro", consulta);
  } catch (error) {
    if (error.code !== "not_found") throw error;
    console.log("Creando los datos iniciales de demo...");
    await llamar("dev", { method: "entrarComoDemo" });
    return llamar("registro", consulta);
  }
}

async function arrancar() {
  const chrome = ["ProgramFiles", "ProgramFiles(x86)", "LOCALAPPDATA"]
    .map((variable) => process.env[variable])
    .filter(Boolean)
    .map((directorio) => join(directorio, "Google", "Chrome", "Application", "chrome.exe"))
    .find(existsSync);
  const sinChrome = process.argv.includes("--sin-chrome");
  if (!sinChrome && !chrome) {
    throw new Error("No encontre Chrome. Usa --sin-chrome para iniciar solo los servicios.");
  }

  console.log("Iniciando Postgres y Redis...");
  ejecutar("docker compose up -d postgres redis", servidor);

  if (!(await apiDisponible())) {
    console.log("Iniciando Serverpod y aplicando migraciones...");
    const hijo = iniciar("serverpod", "dart run bin/main.dart --apply-migrations", servidor);
    await esperarServicio("serverpod", hijo, apiDisponible);
  }
  await prepararDemo();

  if (!existsSync(join(web, "node_modules", "next", "package.json"))) {
    ejecutar("npm.cmd ci", web);
  }

  console.log("Compilando Flutter con CanvasKit local...");
  ejecutar("npm.cmd run app", web);

  const demoDisponible = async () => {
    const [inicio, panel] = await Promise.all([pagina("/"), pagina(acceso)]);
    return inicio?.estado === 200 && !inicio.texto.includes("NEXT_HTTP_ERROR_FALLBACK")
      && panel?.estado === 200 && panel.texto.includes("flutter_bootstrap.js");
  };
  if (!(await pagina("/"))) {
    console.log("Iniciando Next.js...");
    const hijo = iniciar("next", "npm.cmd run dev -- --hostname 127.0.0.1", web);
    await esperarServicio("next", hijo, demoDisponible);
  } else if (!(await demoDisponible())) {
    throw new Error("El puerto 3000 esta ocupado por un servidor que no sirve la demo.");
  }

  console.log(`Sitio: ${sitio}/\nPanel: ${sitio}${acceso}`);
  if (!sinChrome) {
    spawn(chrome, [`${sitio}/`, `${sitio}${acceso}`], {
      detached: true,
      stdio: "ignore",
    }).unref();
  }
}

arrancar().catch((error) => {
  console.error(error.message);
  process.exitCode = 1;
});
