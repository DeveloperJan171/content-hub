// Import from Excel: adds posts that are not in the Hub yet. Posts that already exist are never changed.
"use client";
import { useState } from "react";
import { supabase } from "@/lib/supabase";
import type { Post } from "@/lib/types";
import type { ImportedPost } from "@/lib/excel-import";
import { SidePanel } from "./ui";

export default function ImportPanel({ posts, onClose, onDone }: { posts: Post[]; onClose: () => void; onDone: () => void }) {
  const [rows, setRows] = useState<ImportedPost[] | null>(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const [report, setReport] = useState<{ added: number; failed: string[] } | null>(null);

  const have = new Set(posts.map((p) => p.post_number));
  // A numbered post is skipped if that number exists. An unnumbered one is skipped if the same date, time and opening line exist.
  const same = new Set(posts.map((p) => `${p.post_date}|${p.time_slot}|${p.opening_line}`));
  const fresh = rows?.filter((r) => (r.post_number ? !have.has(r.post_number) : !same.has(`${r.post_date}|${r.time_slot}|${r.opening_line}`))) ?? [];
  const autoNumbered = fresh.filter((r) => !r.post_number).length;
  const skipped = (rows?.length ?? 0) - fresh.length;

  async function read(file: File) {
    setError(""); setRows(null); setReport(null);
    try {
      const [{ default: ExcelJS }, { readPlan }] = await Promise.all([import("exceljs"), import("@/lib/excel-import")]);
      const wb = new ExcelJS.Workbook();
      await wb.xlsx.load(await file.arrayBuffer());
      const plan = await readPlan(wb);
      if (!plan.length) return setError("No posts were found in the first sheet. It needs a heading row with a “Date” column.");
      setRows(plan);
    } catch (e) {
      const m = e instanceof Error ? e.message : "";
      setError(/needs a/.test(m) ? "The first sheet needs a heading row with “Post #” and “Date” columns." : /^Row \d+/.test(m) ? m : "That file couldn't be read. Please choose an Excel (.xlsx) file.");
    }
  }

  async function run() {
    setBusy(true); setError("");
    const db = supabase!; const failed: string[] = []; let added = 0;
    for (const p of fresh) {
      const ins = await db.from("posts").insert({
        ...(p.post_number ? { post_number: p.post_number } : {}), post_date: p.post_date, time_slot: p.time_slot, status: p.status, opening_line: p.opening_line,
        direction: p.direction, theme: p.theme, format: p.format, call_to_action: p.call_to_action, pathway: p.pathway, approval: p.approval,
      }).select("id");
      const id = ins.data?.[0]?.id;
      if (ins.error || !id) { failed.push(`Post ${p.post_number}`); continue; }
      for (const [platform, body] of Object.entries(p.captions)) await db.from("captions").update({ body }).eq("post_id", id).eq("platform", platform);
      if (p.materials.length) await db.from("materials").insert(p.materials.map((m, i) => ({ post_id: id, label: m.label, url: m.url, position: i })));
      added++;
    }
    setBusy(false); setReport({ added, failed }); onDone();
  }

  return (
    <SidePanel title="Import from Excel" onClose={onClose}>
      <p className="text-sm">Choose an Excel file in the same layout as your plan (or one exported from here). Only posts whose number isn't in the Hub yet are added. Existing posts are never changed or replaced.</p>
      <input type="file" accept=".xlsx" aria-label="Excel file" disabled={busy} onChange={(e) => e.target.files?.[0] && read(e.target.files[0])} className="block w-full text-sm" />
      {error && <p role="alert" className="text-sm text-rose-600">{error}</p>}
      {rows && !report && (
        <div className="space-y-3 rounded-xl border border-line p-3 text-sm">
          <p><b>{fresh.length}</b> new {fresh.length === 1 ? "post" : "posts"} will be added{skipped > 0 && <>, and <b>{skipped}</b> already in the Hub will be skipped</>}.</p>
          {fresh.length > 0 && <p className="text-muted">{fresh.slice(0, 4).map((r) => `${r.post_date} ${r.time_slot}`).join(", ")}{fresh.length > 4 && "…"}{autoNumbered > 0 && ` · ${autoNumbered} will get the next free post numbers automatically`}</p>}
          <button className="btn btn-primary" disabled={busy || !fresh.length} onClick={run}>{busy ? "Adding…" : `Add ${fresh.length} ${fresh.length === 1 ? "post" : "posts"}`}</button>
        </div>
      )}
      {report && (
        <p role="status" className="rounded-xl bg-gold/60 p-3 text-sm">
          Added {report.added} {report.added === 1 ? "post" : "posts"}.{report.failed.length > 0 && <> These couldn't be added: {report.failed.join(", ")}. Try them again, or check their dates.</>}
        </p>
      )}
    </SidePanel>
  );
}
