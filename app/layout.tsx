import "@fontsource-variable/inter";
import "./globals.css";
import type { Metadata, Viewport } from "next";

export const metadata: Metadata = {
  title: "Content Hub · Keys On Fire Publishing",
  robots: { index: false, follow: false }, // keep it out of search engines
};
export const viewport: Viewport = { width: "device-width", initialScale: 1 };

// Apply the saved light/dark choice before the page is drawn.
const themeScript = `try{var t=localStorage.getItem("theme");
if(t==="dark"||(!t&&matchMedia("(prefers-color-scheme: dark)").matches))document.documentElement.classList.add("dark")}catch(e){}`;

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" suppressHydrationWarning>
      <head><script dangerouslySetInnerHTML={{ __html: themeScript }} /></head>
      <body>{children}</body>
    </html>
  );
}
