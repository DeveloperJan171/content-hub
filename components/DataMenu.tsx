// A small menu: export to Excel or CSV, and (admin only) import from Excel.
"use client";
import { useEffect, useRef, useState } from "react";
import type { Post, Reel } from "@/lib/types";
import { exportCsv, exportExcel } from "@/lib/export";

export default function DataMenu({ posts, reels, canEdit, onImport, list = false, onDone }: { posts: Post[]; reels: Reel[]; canEdit: boolean; onImport: () => void; list?: boolean; onDone?: () => void }) {
  const [open, setOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const box = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!open) return;
    const away = (e: MouseEvent) => !box.current?.contains(e.target as Node) && setOpen(false);
    const esc = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    document.addEventListener("mousedown", away); document.addEventListener("keydown", esc);
    return () => { document.removeEventListener("mousedown", away); document.removeEventListener("keydown", esc); };
  }, [open]);

  const item = list ? "btn block w-full !py-3 text-left" : "block w-full rounded-lg px-3 py-2 text-left text-sm hover:bg-gold/50 disabled:opacity-50";
  if (list) return (
    <div className="space-y-2">
      <button className={item} disabled={busy} onClick={async () => { setBusy(true); try { await exportExcel(posts, reels); } finally { setBusy(false); onDone?.(); } }}>Export to Excel (posts and reels)</button>
      <button className={item} onClick={() => { exportCsv(posts); onDone?.(); }}>Export posts to CSV</button>
      {canEdit && <button className={item} onClick={() => { onDone?.(); onImport(); }}>Import from Excel…</button>}
    </div>
  );
  return (
    <div ref={box} className="relative">
      <button className="btn" aria-haspopup="menu" aria-expanded={open} onClick={() => setOpen((v) => !v)}>Excel ▾</button>
      {open && (
        <div role="menu" className="absolute right-0 z-20 mt-1 w-56 rounded-xl border border-line bg-card p-1 shadow-lg">
          <button role="menuitem" className={item} disabled={busy} onClick={async () => { setBusy(true); try { await exportExcel(posts, reels); } finally { setBusy(false); setOpen(false); } }}>Export to Excel (posts and reels)</button>
          <button role="menuitem" className={item} onClick={() => { exportCsv(posts); setOpen(false); }}>Export posts to CSV</button>
          {canEdit && <button role="menuitem" className={item} onClick={() => { setOpen(false); onImport(); }}>Import from Excel…</button>}
        </div>
      )}
    </div>
  );
}
