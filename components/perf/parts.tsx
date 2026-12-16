// Building blocks for the Performance page: cards, fields, sortable lists, charts and the edit panel.
"use client";
import { ReactNode, useMemo, useState } from "react";
import { SidePanel } from "../ui";
import { Num, fmt } from "@/lib/perf";

// ---------- small pieces ----------

export const Card = ({ title, action, children, className = "" }: { title?: string; action?: ReactNode; children: ReactNode; className?: string }) => (
  <section className={`rounded-2xl border border-line bg-card p-4 ${className}`}>
    {(title || action) && (
      <div className="mb-3 flex flex-wrap items-center gap-2">
        {title && <h3 className="mr-auto text-sm font-semibold">{title}</h3>}{action}
      </div>
    )}
    {children}
  </section>
);

export const StatCard = ({ label, value, sub, className = "" }: { label: string; value: ReactNode; sub?: ReactNode; className?: string }) => (
  <div className={`rounded-2xl border border-line bg-card p-4 ${className}`}>
    <p className="text-xs font-medium text-muted">{label}</p>
    <p className="mt-1 text-2xl font-semibold leading-tight">{value}</p>
    {sub && <p className="mt-1 text-xs text-muted">{sub}</p>}
  </div>
);

const TONES = {
  gray: "bg-slate-100 text-slate-700 dark:bg-white/10 dark:text-slate-200",
  green: "bg-emerald-100 text-emerald-800 dark:bg-emerald-400/20 dark:text-emerald-200",
  blue: "bg-blue-100 text-blue-800 dark:bg-blue-400/20 dark:text-blue-200",
  amber: "bg-amber-100 text-amber-900 dark:bg-amber-400/20 dark:text-amber-200",
  red: "bg-rose-100 text-rose-800 dark:bg-rose-400/20 dark:text-rose-200",
};
export const Badge = ({ tone = "gray", children }: { tone?: keyof typeof TONES; children: ReactNode }) => (
  <span className={`inline-block whitespace-nowrap rounded-full px-2 py-0.5 text-xs font-medium ${TONES[tone]}`}>{children}</span>
);

export function Segmented<T extends string>({ value, options, onChange, label }: {
  value: T; options: { value: T; label: string }[]; onChange: (v: T) => void; label: string;
}) {
  return (
    <div role="group" aria-label={label} className="flex rounded-xl border border-line bg-card p-1">
      {options.map((o) => (
        <button key={o.value} type="button" aria-pressed={value === o.value} onClick={() => onChange(o.value)}
          className={`rounded-lg px-3 py-1 text-sm font-medium ${value === o.value ? "bg-[var(--primary)] text-white" : "text-muted"}`}>{o.label}</button>
      ))}
    </div>
  );
}

export const Empty = ({ children }: { children: ReactNode }) => (
  <p className="rounded-xl border border-dashed border-line p-6 text-center text-sm text-muted">{children}</p>
);

// ---------- form fields ----------

const Wrap = ({ label, hint, children }: { label: string; hint?: string; children: ReactNode }) => (
  <label className="block text-xs font-medium text-muted">{label}{children}
    {hint && <span className="mt-1 block font-normal">{hint}</span>}</label>
);

export const TextBox = ({ label, value, onChange, hint, type = "text", required, placeholder }: {
  label: string; value: string; onChange: (v: string) => void; hint?: string; type?: string; required?: boolean; placeholder?: string;
}) => (
  <Wrap label={label} hint={hint}>
    <input className="field mt-1 text-ink" type={type} value={value} required={required} placeholder={placeholder} onChange={(e) => onChange(e.target.value)} />
  </Wrap>
);

export const NumBox = ({ label, value, onChange, hint }: { label: string; value: string; onChange: (v: string) => void; hint?: string }) => (
  <Wrap label={label} hint={hint}>
    <input className="field mt-1 text-ink" inputMode="decimal" autoComplete="off" value={value} onChange={(e) => onChange(e.target.value)} />
  </Wrap>
);

export const Pick = ({ label, value, onChange, options, blank, hint }: {
  label: string; value: string; onChange: (v: string) => void; options: { value: string; label: string }[]; blank?: string; hint?: string;
}) => (
  <Wrap label={label} hint={hint}>
    <select className="field mt-1 text-ink" value={value} onChange={(e) => onChange(e.target.value)}>
      {blank !== undefined && <option value="">{blank}</option>}
      {options.map((o) => <option key={o.value} value={o.value}>{o.label}</option>)}
    </select>
  </Wrap>
);

export const Area = ({ label, value, onChange, rows = 3, hint }: { label: string; value: string; onChange: (v: string) => void; rows?: number; hint?: string }) => (
  <Wrap label={label} hint={hint}>
    <textarea className="field mt-1 text-ink" rows={rows} value={value} onChange={(e) => onChange(e.target.value)} />
  </Wrap>
);

/** A side panel with Save and Delete. Read-only for people who can only look. */
export function FormPanel({ title, onClose, onSubmit, onDelete, readOnly, busy, error, children }: {
  title: string; onClose: () => void; onSubmit: () => void; onDelete?: () => void; readOnly: boolean; busy: boolean; error: string; children: ReactNode;
}) {
  return (
    <SidePanel title={title} onClose={onClose}
      footer={readOnly
        ? <button type="button" className="btn w-full" onClick={onClose}>Close</button>
        : (
          <div className="flex gap-2">
            <button type="submit" form="perf-form" className="btn btn-primary flex-1" disabled={busy}>{busy ? "Saving…" : "Save"}</button>
            {onDelete && <button type="button" className="btn text-rose-600" onClick={onDelete} disabled={busy}>Delete</button>}
          </div>
        )}>
      <form id="perf-form" onSubmit={(e) => { e.preventDefault(); onSubmit(); }} className="space-y-4">
        {readOnly && <p className="rounded-xl bg-gold/60 p-3 text-sm">You can look at this, but only the person who manages the Content Hub can change it.</p>}
        <fieldset disabled={readOnly || busy} className="min-w-0 space-y-4">{children}</fieldset>
        {error && <p role="alert" className="text-sm text-rose-600">{error}</p>}
      </form>
    </SidePanel>
  );
}
export const Grid2 = ({ children }: { children: ReactNode }) => <div className="grid grid-cols-2 gap-3">{children}</div>;

// ---------- sortable list (table on desktop, cards on phones) ----------

export type Col<T> = {
  key: string; label: string; cell: (r: T) => ReactNode;
  sort?: (r: T) => number | string | null | undefined; right?: boolean;
  mobile?: "sub" | "show"; // leave out to hide on phones
};

export function RecordTable<T extends { id: string }>({ rows, cols, onOpen, initialSort, rowClass, empty }: {
  rows: T[]; cols: Col<T>[]; onOpen: (r: T) => void; initialSort?: { key: string; dir: "asc" | "desc" };
  rowClass?: (r: T) => string; empty: ReactNode;
}) {
  const [sort, setSort] = useState(initialSort ?? null);
  const sorted = useMemo(() => {
    const col = cols.find((c) => c.key === sort?.key);
    if (!col?.sort || !sort) return rows;
    const get = col.sort;
    const dir = sort.dir === "asc" ? 1 : -1;
    return [...rows].sort((a, b) => {
      const x = get(a), y = get(b);
      if (x == null && y == null) return 0;
      if (x == null) return 1; // blanks always go last
      if (y == null) return -1;
      return (typeof x === "number" && typeof y === "number" ? x - y : String(x).localeCompare(String(y))) * dir;
    });
  }, [rows, cols, sort]);

  if (!rows.length) return <>{empty}</>;
  const sortable = cols.filter((c) => c.sort);
  const click = (key: string) => setSort((s) => (s?.key === key ? { key, dir: s.dir === "asc" ? "desc" : "asc" } : { key, dir: "desc" }));
  const [first, ...rest] = cols;

  return (
    <>
      <div className="mb-2 flex items-center gap-2 text-xs text-muted sm:hidden">
        <label className="flex items-center gap-2">Sort by
          <select className="field !w-auto !py-1 text-ink" value={sort?.key ?? ""} onChange={(e) => e.target.value && setSort({ key: e.target.value, dir: sort?.dir ?? "desc" })}>
            <option value="">Newest added</option>
            {sortable.map((c) => <option key={c.key} value={c.key}>{c.label}</option>)}
          </select>
        </label>
        {sort && <button type="button" className="btn !px-2 !py-1" onClick={() => setSort({ ...sort, dir: sort.dir === "asc" ? "desc" : "asc" })}>{sort.dir === "asc" ? "Low to high" : "High to low"}</button>}
      </div>

      <div className="hidden overflow-x-auto rounded-xl border border-line sm:block">
        <table className="w-full text-sm">
          <thead className="bg-gold/40 text-left text-xs text-muted">
            <tr>{cols.map((c) => (
              <th key={c.key} scope="col" aria-sort={sort?.key === c.key ? (sort.dir === "asc" ? "ascending" : "descending") : undefined}
                className={`whitespace-nowrap px-3 py-2 font-medium ${c.right ? "text-right" : ""}`}>
                {c.sort
                  ? <button type="button" onClick={() => click(c.key)} className="font-medium hover:text-[var(--ink)]">{c.label}{sort?.key === c.key ? (sort.dir === "asc" ? " ▲" : " ▼") : ""}</button>
                  : c.label}
              </th>))}</tr>
          </thead>
          <tbody>
            {sorted.map((r) => (
              <tr key={r.id} onClick={() => onOpen(r)} className={`cursor-pointer border-t border-line hover:bg-gold/30 ${rowClass?.(r) ?? ""}`}>
                <td className="max-w-[16rem] px-3 py-2">
                  <button type="button" className="text-left font-medium underline-offset-2 hover:underline" onClick={(e) => { e.stopPropagation(); onOpen(r); }}>{first.cell(r)}</button>
                </td>
                {rest.map((c) => <td key={c.key} className={`px-3 py-2 ${c.right ? "text-right tabular-nums" : ""}`}>{c.cell(r)}</td>)}
              </tr>))}
          </tbody>
        </table>
      </div>

      <ul className="space-y-2 sm:hidden">
        {sorted.map((r) => (
          <li key={r.id}>
            <button type="button" onClick={() => onOpen(r)} className={`w-full rounded-xl border border-line p-3 text-left ${rowClass?.(r) ?? ""}`}>
              <span className="block font-medium">{first.cell(r)}</span>
              {rest.filter((c) => c.mobile === "sub").map((c) => <span key={c.key} className="mt-1 block text-xs text-muted">{c.cell(r)}</span>)}
              <span className="mt-2 grid grid-cols-2 gap-x-3 gap-y-1 text-xs">
                {rest.filter((c) => c.mobile === "show").map((c) => <span key={c.key}><span className="text-muted">{c.label}: </span>{c.cell(r)}</span>)}
              </span>
            </button>
          </li>))}
      </ul>
    </>
  );
}

// ---------- charts (plain SVG, no extra libraries) ----------

function niceMax(max: number) {
  if (max <= 0) return 1;
  const pow = 10 ** Math.floor(Math.log10(max));
  const n = max / pow;
  return (n <= 1 ? 1 : n <= 2 ? 2 : n <= 5 ? 5 : 10) * pow;
}
const compact = (n: number) => (Math.abs(n) >= 1000 ? `${Math.round(n / 100) / 10}k` : String(n));

export type Series = { name: string; color: string; values: Num[] };

/** Lines over time. A missing number leaves a gap; it is never drawn as zero. */
export function LineChart({ labels, series, empty }: { labels: string[]; series: Series[]; empty: string }) {
  const known = series.flatMap((s) => s.values).filter((v): v is number => typeof v === "number");
  if (!known.length) return <Empty>{empty}</Empty>;
  const W = 640, H = 240, L = 46, R = 12, T = 12, B = 28;
  const lo = Math.min(0, ...known), hi = niceMax(Math.max(...known, 0));
  const span = hi - lo || 1;
  const x = (i: number) => (labels.length === 1 ? (L + W - R) / 2 : L + (i * (W - L - R)) / (labels.length - 1));
  const y = (v: number) => T + (1 - (v - lo) / span) * (H - T - B);
  const ticks = [0, 1, 2, 3, 4].map((i) => lo + (span * i) / 4);
  const every = Math.ceil(labels.length / 7);
  const shown = series.filter((s) => s.values.some((v) => typeof v === "number"));

  return (
    <div>
      <svg viewBox={`0 0 ${W} ${H}`} className="w-full" role="img" aria-label={`Chart of ${shown.map((s) => s.name).join(", ")} over time`}>
        {ticks.map((t) => (
          <g key={t}>
            <line x1={L} x2={W - R} y1={y(t)} y2={y(t)} stroke="var(--line)" />
            <text x={L - 6} y={y(t) + 4} textAnchor="end" fontSize="11" fill="var(--muted)">{compact(Math.round(t))}</text>
          </g>))}
        {labels.map((l, i) => i % every === 0 && <text key={i} x={x(i)} y={H - 8} textAnchor="middle" fontSize="11" fill="var(--muted)">{l}</text>)}
        {shown.map((s) => {
          let d = "", pen = false;
          s.values.forEach((v, i) => { if (typeof v !== "number") { pen = false; return; } d += `${pen ? "L" : "M"}${x(i)} ${y(v)} `; pen = true; });
          return (
            <g key={s.name}>
              <path d={d} fill="none" stroke={s.color} strokeWidth="2.5" strokeLinejoin="round" strokeLinecap="round" />
              {s.values.map((v, i) => typeof v === "number" && (
                <circle key={i} cx={x(i)} cy={y(v)} r="4" fill={s.color} stroke="var(--card)" strokeWidth="1.5"><title>{`${s.name}, ${labels[i]}: ${fmt(v)}`}</title></circle>))}
            </g>);
        })}
      </svg>
      <ul className="mt-2 flex flex-wrap gap-x-4 gap-y-1 text-xs text-muted">
        {shown.map((s) => <li key={s.name} className="flex items-center gap-1.5"><span className="h-2.5 w-2.5 rounded-full" style={{ background: s.color }} />{s.name}</li>)}
      </ul>
    </div>
  );
}

/** One bar per item. Items without a number say so, instead of showing an empty bar. */
export function BarChart({ items, format = fmt, missing = "No data" }: {
  items: { label: string; value: Num; color: string; note?: string }[]; format?: (n: Num) => string; missing?: string;
}) {
  const max = Math.max(0, ...items.map((i) => (typeof i.value === "number" ? i.value : 0)));
  return (
    <ul className="space-y-2">
      {items.map((i) => (
        <li key={i.label} className="grid grid-cols-[6.5rem_1fr_auto] items-center gap-2 text-sm sm:grid-cols-[9rem_1fr_auto]">
          <span className="truncate" title={i.label}>{i.label}</span>
          <span className="h-3 rounded-full bg-gold/60">
            {typeof i.value === "number" && <span className="block h-3 rounded-full" style={{ width: `${max ? Math.max(2, (i.value / max) * 100) : 2}%`, background: i.color }} />}
          </span>
          <span className={`min-w-[4.5rem] text-right tabular-nums ${typeof i.value === "number" ? "" : "text-xs text-muted"}`}>{typeof i.value === "number" ? format(i.value) : missing}</span>
        </li>))}
    </ul>
  );
}
