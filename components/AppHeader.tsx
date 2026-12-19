// The top bar shared by the Content Hub and the Performance page.
"use client";
import Link from "next/link";
import { Logo, ThemeToggle } from "./ui";

export function EditingSwitch({ editing, onClick }: { editing: boolean; onClick: () => void }) {
  return (
    <button role="switch" aria-checked={editing} className="btn flex shrink-0 items-center gap-2 !px-2.5 sm:!px-3.5" onClick={onClick}>
      Editing
      <span className={`flex h-5 w-9 rounded-full p-0.5 ${editing ? "justify-end bg-flame" : "justify-start bg-line"}`}>
        <span className="h-4 w-4 rounded-full bg-white shadow" /></span>
    </button>
  );
}

export default function AppHeader({ page, title, short, live, editing, onEditing }: {
  page: "content" | "performance"; title: string; short?: string; live?: boolean; editing: boolean; onEditing: () => void;
}) {
  const on = "rounded-lg bg-[var(--primary)] px-4 py-1.5 text-sm font-medium text-white";
  const off = "rounded-lg px-4 py-1.5 text-sm font-medium text-muted hover:text-ink";
  return (
    <header className="flex items-center gap-2 sm:gap-3">
      <span className="sm:hidden"><Logo size={40} /></span><span className="hidden sm:block"><Logo size={52} /></span>
      <div className="mr-auto min-w-0">
        <h1 className="truncate text-base font-semibold leading-tight sm:text-lg"><span className="sm:hidden">{short ?? title}</span><span className="hidden sm:inline">{title}</span></h1>
        <p className="truncate text-xs text-muted">Keys On Fire Publishing
          {live && <span className="ml-2 font-medium text-[var(--st-posted)]" title="Changes appear automatically">● Live</span>}</p>
      </div>
      {/* On phones the page links live in the bottom bar instead. */}
      <nav className="hidden rounded-xl border border-line bg-card p-1 sm:flex" aria-label="Pages">
        {page === "content" ? <span aria-current="page" className={on}>Content</span> : <Link href="/" className={off}>Content</Link>}
        {page === "performance" ? <span aria-current="page" className={on}>Performance</span> : <Link href="/performance" className={off}>Performance</Link>}
      </nav>
      <ThemeToggle />
      <EditingSwitch editing={editing} onClick={onEditing} />
    </header>
  );
}
