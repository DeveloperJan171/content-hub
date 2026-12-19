// Import ad campaigns from a CSV file. Adds new campaigns only. Existing ones are never changed.
"use client";
import { useState } from "react";
import { SidePanel } from "@/components/ui";
import { parseCsv } from "@/lib/csv-read";
import { CAMPAIGN_STATUSES, Campaign, DECISIONS, PLATFORMS, label, money, parseNum } from "@/lib/perf";
import { saveRow } from "@/lib/perf-data";

type Row = Record<string, string | number | null>;
const NUM_COLS: { head: string; key: string; decimals?: boolean }[] = [
  { head: "budget", key: "budget", decimals: true }, { head: "spend", key: "spend", decimals: true },
  { head: "reach", key: "reach" }, { head: "impressions", key: "impressions" }, { head: "views", key: "views" },
  { head: "link clicks", key: "link_clicks" }, { head: "messaging conversations", key: "conversations" },
  { head: "inquiries", key: "inquiries" }, { head: "qualified leads", key: "qualified_leads" },
];
const norm = (s: string) => s.trim().toLowerCase().replace(/\s+/g, " ");
const isDay = (s: string) => /^\d{4}-\d{2}-\d{2}$/.test(s) && !Number.isNaN(Date.parse(s));

/** Reads the CSV text into campaigns, or says what is wrong with which line. */
export function readCampaigns(text: string): { rows: Row[]; problems: string[] } {
  const table = parseCsv(text);
  const problems: string[] = [];
  if (table.length < 2) return { rows: [], problems: ["The file has no campaigns in it."] };
  const head = table[0].map(norm);
  const at = (name: string) => head.indexOf(name);
  const nameCol = [at("campaign"), at("name")].find((i) => i >= 0) ?? -1;
  if (nameCol < 0) return { rows: [], problems: ["The first line needs a “Campaign” heading."] };
  const col = { platform: at("platform"), status: at("status"), start: [at("start"), at("start date")].find((i) => i >= 0) ?? -1, end: [at("end"), at("end date")].find((i) => i >= 0) ?? -1, decision: at("decision"), notes: at("notes") };
  const rows: Row[] = [];
  table.slice(1).forEach((cells, i) => {
    const line = i + 2, get = (c: number) => (c >= 0 ? (cells[c] ?? "").trim() : "");
    const bad = (m: string) => problems.push(`Line ${line}: ${m}`);
    const name = get(nameCol);
    if (!name) return bad("the campaign name is empty.");
    const plat = get(col.platform), platform = plat ? PLATFORMS.find((p) => norm(p) === norm(plat)) : "Facebook";
    if (!platform) bad(`“${plat}” isn't a platform the Hub knows.`);
    const st = get(col.status), status = st ? CAMPAIGN_STATUSES.find((s) => norm(s) === norm(st) || norm(label(s)) === norm(st)) : "planned";
    if (!status) bad(`“${st}” isn't a status (use Planned, Active, Completed or Paused).`);
    const dc = get(col.decision), decision = dc ? DECISIONS.find((d) => norm(d) === norm(dc) || norm(label(d)) === norm(dc)) : null;
    if (dc && !decision) bad(`“${dc}” isn't a decision.`);
    const start = get(col.start), end = get(col.end);
    if (start && !isDay(start)) bad(`the start date “${start}” should look like 2026-12-14.`);
    if (end && !isDay(end)) bad(`the end date “${end}” should look like 2026-12-17.`);
    if (isDay(start) && isDay(end) && end < start) bad("the end date is before the start date.");
    const row: Row = { name, platform: platform ?? null, status: status ?? null, decision: decision ?? null, start_date: start || null, end_date: end || null, notes: get(col.notes) || null };
    for (const n of NUM_COLS) {
      const v = parseNum(get(at(n.head)), { decimals: n.decimals });
      if (Number.isNaN(v)) bad(`“${n.head}” must be a ${n.decimals ? "number like 25 or 25.50" : "whole number"} (0 or more). Leave it empty if unknown.`);
      row[n.key] = Number.isNaN(v) ? null : v;
    }
    rows.push(row);
  });
  return { rows, problems };
}

export default function AdsImport({ existing, onClose, onDone }: { existing: Campaign[]; onClose: () => void; onDone: () => Promise<void> }) {
  const [parsed, setParsed] = useState<{ rows: Row[]; problems: string[] } | null>(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const [report, setReport] = useState<{ added: number; failed: string[] } | null>(null);

  const key = (name: unknown, start: unknown) => `${String(name).trim().toLowerCase()}|${start ?? ""}`;
  const have = new Set(existing.map((c) => key(c.name, c.start_date)));
  const seen = new Set<string>();
  const fresh = (parsed?.rows ?? []).filter((r) => { const k = key(r.name, r.start_date); if (have.has(k) || seen.has(k)) return false; seen.add(k); return true; });
  const skipped = (parsed?.rows.length ?? 0) - fresh.length;

  async function read(file: File) {
    setError(""); setParsed(null); setReport(null);
    try { setParsed(readCampaigns(await file.text())); } catch { setError("That file couldn't be read. Please choose a .csv file."); }
  }
  async function run() {
    setBusy(true); setError("");
    const failed: string[] = []; let added = 0;
    for (const r of fresh) {
      const msg = await saveRow("campaigns", null, r);
      if (msg) failed.push(String(r.name)); else added++;
    }
    await onDone();
    setBusy(false); setReport({ added, failed });
  }

  const total = fresh.reduce((s, r) => s + (typeof r.spend === "number" ? r.spend : 0), 0);
  return (
    <SidePanel title="Import campaigns from CSV" onClose={onClose}>
      <p className="text-sm">Choose a .csv file with one campaign per line. Only campaigns that aren't in the Hub yet are added. A campaign with the same name and start date is skipped, and existing ones are never changed.</p>
      <input type="file" accept=".csv,text/csv" aria-label="CSV file" disabled={busy} onChange={(e) => e.target.files?.[0] && read(e.target.files[0])} className="block w-full text-sm" />
      {error && <p role="alert" className="text-sm text-rose-600">{error}</p>}
      {parsed && parsed.problems.length > 0 && (
        <div role="alert" className="space-y-1 rounded-xl border border-rose-300 bg-rose-50 p-3 text-sm text-rose-700">
          <p className="font-medium">Nothing was added. Please fix these in the file and choose it again:</p>
          <ul className="list-disc pl-5">{parsed.problems.slice(0, 8).map((p) => <li key={p}>{p}</li>)}</ul>
          {parsed.problems.length > 8 && <p>…and {parsed.problems.length - 8} more.</p>}
        </div>
      )}
      {parsed && parsed.problems.length === 0 && !report && (
        <div className="space-y-3 rounded-xl border border-line p-3 text-sm">
          <p><b>{fresh.length}</b> new {fresh.length === 1 ? "campaign" : "campaigns"} will be added{skipped > 0 && <>, and <b>{skipped}</b> already in the Hub will be skipped</>}.</p>
          {fresh.length > 0 && <p className="text-muted">Total spend in this file: {money(total)}</p>}
          <button className="btn btn-primary" disabled={busy || !fresh.length} onClick={run}>{busy ? "Adding…" : `Add ${fresh.length} ${fresh.length === 1 ? "campaign" : "campaigns"}`}</button>
        </div>
      )}
      {report && (
        <p role="status" className="rounded-xl bg-gold/60 p-3 text-sm">
          Added {report.added} {report.added === 1 ? "campaign" : "campaigns"}.{report.failed.length > 0 && <> These couldn't be added: {report.failed.join(", ")}. Try them again.</>}
        </p>
      )}
    </SidePanel>
  );
}
