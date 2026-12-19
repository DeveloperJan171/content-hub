// Phone navigation: the main places in one bar, within thumb reach. Hidden on larger screens.
"use client";
import Link from "next/link";
import type { ReactNode } from "react";

type View = "calendar" | "board" | "list";
const Svg = ({ children }: { children: ReactNode }) => (
  <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden>{children}</svg>
);
const ICON: Record<string, ReactNode> = {
  calendar: <Svg><rect x="3.500" y="5" width="17" height="15" rx="2.500" /><path d="M3.500 10h17M8 3v4M16 3v4" /></Svg>,
  board: <Svg><rect x="3.500" y="4" width="5" height="16" rx="1.500" /><rect x="10" y="4" width="5" height="10" rx="1.500" /><rect x="16.500" y="4" width="4" height="13" rx="1.500" /></Svg>,
  list: <Svg><path d="M8 6h12M8 12h12M8 18h12" /><circle cx="4" cy="6" r="1" fill="currentColor" /><circle cx="4" cy="12" r="1" fill="currentColor" /><circle cx="4" cy="18" r="1" fill="currentColor" /></Svg>,
  performance: <Svg><path d="M4 20V10M10 20V4M16 20v-7M21 20H3" /></Svg>,
  more: <Svg><circle cx="5" cy="12" r="1.200" fill="currentColor" /><circle cx="12" cy="12" r="1.200" fill="currentColor" /><circle cx="19" cy="12" r="1.200" fill="currentColor" /></Svg>,
};

const base = "flex min-w-0 flex-1 flex-col items-center gap-0.5 rounded-xl px-1 py-1.5 text-[0.7rem] font-medium";
const cls = (on: boolean) => `${base} ${on ? "text-[var(--primary)] dark:text-[var(--flame)]" : "text-muted"}`;

export default function BottomNav({ page, view, onView, onMore }: {
  page: "content" | "performance"; view?: View; onView?: (v: View) => void; onMore?: () => void;
}) {
  const views: [View, string][] = [["calendar", "Calendar"], ["board", "Board"], ["list", "List"]];
  return (
    <nav aria-label="Main" className="safe-bottom fixed inset-x-0 bottom-0 z-20 flex gap-1 border-t border-line bg-card px-2 pt-1 shadow-[0_-6px_18px_rgba(8,20,50,0.12)] sm:hidden">
      {views.map(([v, label]) => onView ? (
        <button key={v} aria-pressed={page === "content" && view === v} onClick={() => onView(v)} className={cls(page === "content" && view === v)}>{ICON[v]}{label}</button>
      ) : (
        <Link key={v} href={`/?view=${v}`} className={cls(false)}>{ICON[v]}{label}</Link>
      ))}
      {page === "performance"
        ? <span aria-current="page" className={cls(true)}>{ICON.performance}Performance</span>
        : <Link href="/performance" className={cls(false)}>{ICON.performance}Performance</Link>}
      {onMore && <button onClick={onMore} className={cls(false)}>{ICON.more}More</button>}
    </nav>
  );
}
