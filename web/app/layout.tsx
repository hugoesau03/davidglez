import type { Metadata } from "next";
import { Plus_Jakarta_Sans, Rochester } from "next/font/google";
import "./globals.css";

const fuente = Plus_Jakarta_Sans({
  variable: "--font-marca",
  subsets: ["latin"],
});

const cursiva = Rochester({
  variable: "--font-cursiva",
  weight: "400",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Aether Eventos",
  description: "Cotiza tu evento",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html
      lang="es-MX"
      className={`${fuente.variable} ${cursiva.variable} h-full scroll-smooth antialiased`}
    >
      <body className="min-h-full flex flex-col">{children}</body>
    </html>
  );
}
