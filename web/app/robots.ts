import type { MetadataRoute } from "next";
import { origenDelSitio } from "@/lib/tenant";

export default async function robots(): Promise<MetadataRoute.Robots> {
  return {
    rules: { userAgent: "*", allow: "/" },
    sitemap: `${await origenDelSitio()}/sitemap.xml`,
  };
}
