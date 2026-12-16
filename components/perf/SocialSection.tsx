// Social media tab: follower and reach numbers per platform, week by week or month by month.
"use client";
import { useMemo, useState } from "react";
import { Area, BarChart, Card, Col, FormPanel, Grid2, LineChart, NumBox, Pick, RecordTable, Empty, Segmented } from "./parts";
import { SectionProps, orNull, readNumbers, txt } from "./form";
import { PLATFORMS, PLATFORM_COLOR, STAT_METRICS, Stat, StatKey, downloadCsv, fmt, metricFor, niceDate, periodFor, periodLabel, shiftPeriod, shortLabel, toCsv, today, PeriodType } from "@/lib/perf";
import { deleteRow, saveRow } from "@/lib/perf-data";

const FIELDS = STAT_METRICS.map((m) => ({ key: m.key, label: m.label, negative: m.key === "new_followers" }));
type Form = Record<string, string>;

const blank = (type: PeriodType): Form => ({ platform: "Facebook", period_type: type, date: today(), notes: "", ...Object.fromEntries(FIELDS.map((f) => [f.key, ""])) });
const fromRow = (s: Stat): Form => ({ platform: s.platform, period_type: s.period_type, date: s.period_start, notes: txt(s.notes), ...Object.fromEntries(FIELDS.map((f) => [f.key, txt(s[f.key])])) });

export default function SocialSection({ data, canEdit, reload, period }: SectionProps) {
  const [metric, setMetric] = useState<StatKey>("total_followers");
  const [platform, setPlatform] = useState("");
  const [open, setOpen] = useState<{ id: string | null; form: Form } | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  // Chart: the last 12 weeks or months, ending at the chosen period.
  const periods = useMemo(() => Array.from({ length: 12 }, (_, i) => shiftPeriod(period, i - 11)), [period]);
  const series = PLATFORMS.map((p) => ({ name: p, color: PLATFORM_COLOR[p], values: periods.map((pp) => metricFor(data.stats, p, pp, metric)) }));
  const metricLabel = STAT_METRICS.find((m) => m.key === metric)!.label;

  const rows = data.stats.filter((s) => !platform || s.platform === platform);
  const cols: Col<Stat>[] = [
    { key: "platform", label: "Platform", cell: (s) => s.platform, sort: (s) => s.platform },
    { key: "period", label: "Period", cell: (s) => (s.period_type === "week" ? "Week of " : "") + periodLabel({ type: s.period_type, start: s.period_start, end: s.period_end }), sort: (s) => s.period_start, mobile: "sub" },
    { key: "total_followers", label: "Followers", cell: (s) => fmt(s.total_followers), sort: (s) => s.total_followers, right: true, mobile: "show" },
    { key: "new_followers", label: "New", cell: (s) => fmt(s.new_followers), sort: (s) => s.new_followers, right: true, mobile: "show" },
    { key: "reach", label: "Reach", cell: (s) => fmt(s.reach), sort: (s) => s.reach, right: true, mobile: "show" },
    { key: "impressions", label: "Impressions", cell: (s) => fmt(s.impressions), sort: (s) => s.impressions, right: true },
    { key: "views", label: "Views", cell: (s) => fmt(s.views), sort: (s) => s.views, right: true },
    { key: "engagement", label: "Engagement", cell: (s) => fmt(s.engagement), sort: (s) => s.engagement, right: true, mobile: "show" },
    { key: "link_clicks", label: "Clicks", cell: (s) => fmt(s.link_clicks), sort: (s) => s.link_clicks, right: true },
    { key: "page_visits", label: "Visits", cell: (s) => fmt(s.page_visits), sort: (s) => s.page_visits, right: true },
    { key: "inquiries", label: "Inquiries", cell: (s) => fmt(s.inquiries), sort: (s) => s.inquiries, right: true },
  ];

  const set = (k: string) => (v: string) => setOpen((o) => o && { ...o, form: { ...o.form, [k]: v } });
  const f = open?.form;
  const range = f?.date ? periodFor(f.period_type as PeriodType, f.date) : null;

  async function save() {
    if (!open || !f || !range) return setError("Please choose a date.");
    const nums = readNumbers(f, FIELDS);
    if (nums.error) return setError(nums.error);
    setBusy(true); setError("");
    const msg = await saveRow("stats", open.id, {
      platform: f.platform, period_type: f.period_type, period_start: range.start, period_end: range.end, ...nums.values, notes: orNull(f.notes),
    });
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  async function remove() {
    if (!open?.id || !confirm("Delete this entry? This can't be undone.")) return;
    setBusy(true);
    const msg = await deleteRow("stats", open.id);
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  const exportCsv = () => downloadCsv("social-performance.csv", toCsv(data.stats, [
    { label: "Platform", value: (s) => s.platform }, { label: "Period type", value: (s) => s.period_type },
    { label: "Period start", value: (s) => s.period_start }, { label: "Period end", value: (s) => s.period_end },
    ...STAT_METRICS.map((m) => ({ label: m.label, value: (s: Stat) => s[m.key] })), { label: "Notes", value: (s) => s.notes },
  ]));

  const bars = PLATFORMS.map((p) => ({ label: p, color: PLATFORM_COLOR[p], value: metricFor(data.stats, p, period, metric) }));

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center gap-2">
        <label className="text-sm text-muted">Show <select className="field !w-auto text-ink" value={metric} onChange={(e) => setMetric(e.target.value as StatKey)}>
          {STAT_METRICS.map((m) => <option key={m.key} value={m.key}>{m.label}</option>)}</select></label>
        <span className="mr-auto" />
        <button className="btn" onClick={exportCsv} disabled={!data.stats.length}>Export CSV</button>
        {canEdit && <button className="btn btn-primary" onClick={() => { setError(""); setOpen({ id: null, form: blank(period.type) }); }}>+ Add numbers</button>}
      </div>

      <div className="grid gap-4 lg:grid-cols-2">
        <Card title={`${metricLabel} over the last 12 ${period.type === "week" ? "weeks" : "months"}`}>
          <LineChart labels={periods.map(shortLabel)} series={series} empty="No numbers entered yet for this measure. Gaps in a line mean nothing was entered for that period." />
        </Card>
        <Card title={`${metricLabel}: ${periodLabel(period)}`}>
          <BarChart items={bars} missing="Not entered" />
        </Card>
      </div>

      <Card title="Entries" action={
        <select className="field !w-auto" aria-label="Filter by platform" value={platform} onChange={(e) => setPlatform(e.target.value)}>
          <option value="">All platforms</option>{PLATFORMS.map((p) => <option key={p}>{p}</option>)}</select>}>
        <RecordTable rows={rows} cols={cols} initialSort={{ key: "period", dir: "desc" }}
          onOpen={(s) => { setError(""); setOpen({ id: s.id, form: fromRow(s) }); }}
          empty={<Empty>{data.stats.length ? "No entries for this platform." : "No numbers entered yet."}{canEdit ? " Use “+ Add numbers”." : ""}</Empty>} />
      </Card>

      {open && f && (
        <FormPanel title={open.id ? "Edit social numbers" : "Add social numbers"} onClose={() => setOpen(null)} onSubmit={save}
          onDelete={open.id ? remove : undefined} readOnly={!canEdit} busy={busy} error={error}>
          <Grid2>
            <Pick label="Platform" value={f.platform} onChange={set("platform")} options={PLATFORMS.map((p) => ({ value: p, label: p }))} />
            <Pick label="Reporting period" value={f.period_type} onChange={set("period_type")} options={[{ value: "week", label: "Weekly" }, { value: "month", label: "Monthly" }]} />
          </Grid2>
          <label className="block text-xs font-medium text-muted">Any date in the period
            <input type="date" required className="field mt-1 text-ink" value={f.date} onChange={(e) => set("date")(e.target.value)} />
            {range && <span className="mt-1 block font-normal">Covers {niceDate(range.start)} to {niceDate(range.end)}</span>}
          </label>
          <p className="text-xs text-muted">Leave any box blank if you don't have that number. Blank means “not entered”, which is different from 0.</p>
          <Grid2>
            {STAT_METRICS.map((m) => <NumBox key={m.key} label={m.label} value={f[m.key]} onChange={set(m.key)} hint={m.key === "new_followers" ? "Can be negative" : undefined} />)}
          </Grid2>
          <Area label="Notes" value={f.notes} onChange={set("notes")} />
        </FormPanel>
      )}
    </div>
  );
}
