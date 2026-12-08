import type { Metadata } from "next";
import { Petit_Formal_Script, Plus_Jakarta_Sans } from "next/font/google";
import "./globals.css";

const fuente = Plus_Jakarta_Sans({
  variable: "--font-marca",
  subsets: ["latin"],
});

const cursiva = Petit_Formal_Script({
  variable: "--font-cursiva",
  weight: "400",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Aether Eventos",
  description: "Planeación de eventos",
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
