import type { MetadataRoute } from "next";
import { cargarPlaneador, origenDelSitio, slug } from "@/lib/tenant";

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const origen = await origenDelSitio();
  const { lista } = await cargarPlaneador().catch(() => ({
    lista: [] as Awaited<ReturnType<typeof cargarPlaneador>>["lista"],
  }));
  return [
    { url: `${origen}/`, changeFrequency: "weekly", priority: 1 },
    ...lista.map((c) => ({
      url: `${origen}/servicios/${slug(c.name)}`,
      changeFrequency: "weekly" as const,
      priority: 0.7,
    })),
  ];
}
