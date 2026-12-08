import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Las fotos públicas (/img) se pueden mostrar desde la app del planeador
  // aunque esté en otro subdominio: Flutter web las descarga con fetch y el
  // navegador exige permiso CORS.
  async headers() {
    return [
      {
        source: "/img/:archivo*",
        headers: [{ key: "Access-Control-Allow-Origin", value: "*" }],
      },
    ];
  },
  // La app Flutter vive en /app del mismo sitio (public/app, ver
  // scripts/app.mjs). Sus rutas profundas (/app/login, /app/mi-evento/…) no
  // son archivos: se sirven con su index.html y la app las resuelve.
  async rewrites() {
    return {
      beforeFiles: [],
      afterFiles: [],
      fallback: [
        { source: "/app", destination: "/app/index.html" },
        { source: "/app/:ruta*", destination: "/app/index.html" },
        // La administración de Aether: la misma app, en /admin del dominio
        // principal, sin cambiar la dirección.
        { source: "/admin", destination: "/app/index.html" },
        { source: "/admin/:ruta*", destination: "/app/index.html" },
      ],
    };
  },
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
