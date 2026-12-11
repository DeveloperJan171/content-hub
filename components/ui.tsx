// Small building blocks used on several screens.
"use client";
import { useEffect, useState } from "react";
import { STATUS_DOT, themeStyle } from "@/lib/types";

/** The Keys On Fire Publishing logo. */
export const Logo = ({ size = 40 }: { size?: number }) => (
  // eslint-disable-next-line @next/next/no-img-element
  <img src={size > 56 ? "/logo.png" : "/logo-small.png"} width={size} height={size} alt="Keys On Fire Publishing"
    className="shrink-0 rounded-full" />
);

const Sun = () => (
  <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden>
    <circle cx="12" cy="12" r="4" fill="currentColor" />
    <path d="M12 2v2M12 20v2M2 12h2M20 12h2M4.900 4.900l1.400 1.400M17.700 17.700l1.400 1.400M4.900 19.100l1.400-1.400M17.700 6.300l1.400-1.400" />
  </svg>
);
const Moon = () => (
  <svg viewBox="0 0 24 24" className="h-4 w-4" fill="currentColor" aria-hidden>
    <path d="M21 14.500A9 9 0 0 1 9.500 3a9 9 0 1 0 11.500 11.500Z" />
  </svg>
);

/** Sun / moon switch between light and dark. Remembers the choice on this device. */
export function ThemeToggle() {
  const [dark, setDark] = useState(false);
  const [ready, setReady] = useState(false); // no sliding animation on first load
  useEffect(() => {
    setDark(document.documentElement.classList.contains("dark"));
    const t = setTimeout(() => setReady(true), 50);
    return () => clearTimeout(t);
  }, []);
  function flip() {
    const next = document.documentElement.classList.toggle("dark");
    setDark(next);
    try { localStorage.setItem("theme", next ? "dark" : "light"); } catch {}
  }
  return (
    <button onClick={flip} role="switch" aria-checked={dark} aria-label={dark ? "Switch to light mode" : "Switch to dark mode"}
      title={dark ? "Switch to light mode" : "Switch to dark mode"}
      className="relative flex h-9 w-[4.25rem] shrink-0 items-center justify-between rounded-full border border-line bg-card px-2.5">
      <span className={dark ? "text-muted" : "text-flame"}><Sun /></span>
      <span className={dark ? "text-flame" : "text-muted"}><Moon /></span>
      <span aria-hidden className={`pointer-events-none absolute top-0.5 grid h-7 w-7 place-items-center rounded-full bg-gold shadow ${ready ? "transition-all" : ""}
        ${dark ? "left-[calc(100%-1.875rem)]" : "left-0.5"}`}>
        <span className="text-flame">{dark ? <Moon /> : <Sun />}</span>
      </span>
    </button>
  );
}

export const VideoIcon = ({ className = "h-3.5 w-3.5" }) => (
  <svg viewBox="0 0 24 24" className={`shrink-0 ${className}`} fill="currentColor" aria-label="Reel">
    <rect x="2" y="5" width="14" height="14" rx="3" /><path d="m17 10 5-3v10l-5-3z" />
  </svg>
);

export const StatusDot = ({ status }: { status: string }) => (
  <span title={status} className={`inline-block h-2 w-2 shrink-0 rounded-full ${STATUS_DOT[status]}`} />
);

export const ThemeTag = ({ theme }: { theme: string | null }) =>
  theme ? <span className={`rounded-full px-2.5 py-0.5 text-xs font-medium ${themeStyle(theme).chip}`}>{theme}</span> : null;

export const ApprovalBadge = ({ approval }: { approval: string }) => {
  const style = approval === "Approved" ? "bg-emerald-100 text-emerald-900 dark:bg-emerald-950 dark:text-emerald-200"
    : approval === "Changes requested" ? "bg-rose-100 text-rose-900 dark:bg-rose-950 dark:text-rose-200"
    : "border border-line text-muted";
  const label = approval === "Approved" ? "✓ Approved" : approval === "Pending" ? "Awaiting approval" : approval;
  return <span className={`whitespace-nowrap rounded-full px-2.5 py-0.5 text-xs font-medium ${style}`}>{label}</span>;
};

/** A panel that slides in from the right (full screen on phones). */
export function SidePanel({ title, onClose, children, status, footer }: {
  title: string; onClose: () => void; children: React.ReactNode; status?: React.ReactNode; footer?: React.ReactNode;
}) {
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && onClose();
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [onClose]);
  return (
    <div className="fixed inset-0 z-30 flex justify-end bg-black/30" onClick={onClose}>
      <aside role="dialog" aria-label={title} onClick={(e) => e.stopPropagation()}
        className="h-full w-full overflow-y-auto bg-cream shadow-2xl sm:max-w-xl">
        <header className="sticky top-0 z-10 flex items-center justify-between gap-3 border-b border-line bg-cream px-5 py-3">
          <h2 className="mr-auto font-semibold">{title}</h2>{status}
          <button className="btn" onClick={onClose}>Close</button>
        </header>
        <div className="space-y-4 p-5">{children}</div>
        {footer && <div className="sticky bottom-0 border-t border-line bg-cream p-3">{footer}</div>}
      </aside>
    </div>
  );
}
