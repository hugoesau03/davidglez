import type { MetadataRoute } from "next";
import {
  cargarPlaneador,
  origenDelSitio,
  slug,
  tenantDelHost,
} from "@/lib/tenant";

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const origen = await origenDelSitio();
  if (!(await tenantDelHost())) {
    return [{ url: `${origen}/`, changeFrequency: "monthly", priority: 1 }];
  }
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
