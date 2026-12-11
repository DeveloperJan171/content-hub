// Small building blocks used on several screens.
"use client";
import { useEffect } from "react";
import { STATUS_DOT, themeStyle } from "@/lib/types";

export const Flame = ({ className = "h-6 w-6" }) => (
  <svg viewBox="0 0 24 24" className={`text-flame ${className}`} fill="currentColor" aria-hidden>
    <path d="M13 2c1 4-1 5.500-3 8-1.300 1.600-3 3.300-3 6a5.500 5.500 0 0 0 11 0c0-2-1-3.500-2-4.500 0 1.500-.700 2.500-1.700 3C15 10.500 16 5.500 13 2Z" />
  </svg>
);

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
