// Content tab: how individual posts, reels, videos, articles and newsletters did.
"use client";
import { useState } from "react";
import { Area, Badge, Card, Col, Empty, FormPanel, Grid2, NumBox, Pick, RecordTable, Segmented, TextBox } from "./parts";
import { SectionProps, orNull, readNumbers, txt } from "./form";
import { CONTENT_TYPES, ContentRow, PLATFORMS, downloadCsv, fmt, inPeriod, label, niceDate, toCsv, today } from "@/lib/perf";
import { deleteRow, saveRow } from "@/lib/perf-data";

const NUMS = [
  { key: "reach", label: "Reach" }, { key: "impressions", label: "Impressions" }, { key: "views", label: "Views" },
  { key: "engagement", label: "Engagement" }, { key: "clicks", label: "Clicks" }, { key: "inquiries", label: "Inquiries or leads" },
];
type Form = Record<string, string>;
const blank = (): Form => ({ title: "", platform: "Facebook", content_type: "post", published_on: today(), notes: "", ...Object.fromEntries(NUMS.map((n) => [n.key, ""])) });
const fromRow = (c: ContentRow): Form => ({ title: c.title, platform: c.platform, content_type: c.content_type, published_on: txt(c.published_on), notes: txt(c.notes), ...Object.fromEntries(NUMS.map((n) => [n.key, txt(c[n.key as keyof ContentRow] as number | null)])) });

export default function ContentSection({ data, canEdit, reload, period }: SectionProps) {
  const [platform, setPlatform] = useState("");
  const [type, setType] = useState("");
  const [q, setQ] = useState("");
  const [scope, setScope] = useState<"all" | "period">("all");
  const [open, setOpen] = useState<{ id: string | null; form: Form } | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  const rows = data.content.filter((c) =>
    (!platform || c.platform === platform) && (!type || c.content_type === type) &&
    (scope === "all" || inPeriod(c.published_on, period)) &&
    (!q || c.title.toLowerCase().includes(q.toLowerCase())));
  const leadCount = (id: string) => data.leads.filter((l) => l.content_id === id).length;

  const cols: Col<ContentRow>[] = [
    { key: "title", label: "Title", cell: (c) => c.title, sort: (c) => c.title.toLowerCase() },
    { key: "platform", label: "Platform", cell: (c) => <>{c.platform} · {label(c.content_type)}</>, sort: (c) => c.platform, mobile: "sub" },
    { key: "published_on", label: "Published", cell: (c) => niceDate(c.published_on) || "—", sort: (c) => c.published_on, mobile: "sub" },
    { key: "engagement", label: "Engagement", cell: (c) => fmt(c.engagement), sort: (c) => c.engagement, right: true, mobile: "show" },
    { key: "reach", label: "Reach", cell: (c) => fmt(c.reach), sort: (c) => c.reach, right: true, mobile: "show" },
    { key: "clicks", label: "Clicks", cell: (c) => fmt(c.clicks), sort: (c) => c.clicks, right: true, mobile: "show" },
    { key: "inquiries", label: "Inquiries", cell: (c) => fmt(c.inquiries), sort: (c) => c.inquiries, right: true, mobile: "show" },
    { key: "impressions", label: "Impressions", cell: (c) => fmt(c.impressions), sort: (c) => c.impressions, right: true },
    { key: "views", label: "Views", cell: (c) => fmt(c.views), sort: (c) => c.views, right: true },
  ];

  const set = (k: string) => (v: string) => setOpen((o) => o && { ...o, form: { ...o.form, [k]: v } });
  const f = open?.form;

  async function save() {
    if (!open || !f) return;
    if (!f.title.trim()) return setError("Please give this a title.");
    const nums = readNumbers(f, NUMS);
    if (nums.error) return setError(nums.error);
    setBusy(true); setError("");
    const msg = await saveRow("content", open.id, { title: f.title.trim(), platform: f.platform, content_type: f.content_type, published_on: orNull(f.published_on), ...nums.values, notes: orNull(f.notes) });
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  async function remove() {
    if (!open?.id || !confirm("Delete this content entry? Leads linked to it will stay, but lose the link.")) return;
    setBusy(true);
    const msg = await deleteRow("content", open.id);
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  const exportCsv = () => downloadCsv("content-performance.csv", toCsv(data.content, [
    { label: "Title", value: (c) => c.title }, { label: "Platform", value: (c) => c.platform }, { label: "Type", value: (c) => c.content_type },
    { label: "Published", value: (c) => c.published_on }, ...NUMS.map((n) => ({ label: n.label, value: (c: ContentRow) => c[n.key as keyof ContentRow] as number | null })), { label: "Notes", value: (c) => c.notes },
  ]));

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center gap-2">
        <input className="field !w-48" placeholder="Search titles" aria-label="Search titles" value={q} onChange={(e) => setQ(e.target.value)} />
        <select className="field !w-auto" aria-label="Platform" value={platform} onChange={(e) => setPlatform(e.target.value)}><option value="">All platforms</option>{PLATFORMS.map((p) => <option key={p}>{p}</option>)}</select>
        <select className="field !w-auto" aria-label="Content type" value={type} onChange={(e) => setType(e.target.value)}><option value="">All types</option>{CONTENT_TYPES.map((t) => <option key={t} value={t}>{label(t)}</option>)}</select>
        <Segmented label="Dates" value={scope} onChange={setScope} options={[{ value: "all", label: "All time" }, { value: "period", label: "Selected period" }]} />
        <span className="mr-auto" />
        <button className="btn" onClick={exportCsv} disabled={!data.content.length}>Export CSV</button>
        {canEdit && <button className="btn btn-primary" onClick={() => { setError(""); setOpen({ id: null, form: blank() }); }}>+ Add content</button>}
      </div>

      <Card>
        <RecordTable rows={rows} cols={cols} initialSort={{ key: "engagement", dir: "desc" }}
          onOpen={(c) => { setError(""); setOpen({ id: c.id, form: fromRow(c) }); }}
          empty={<Empty>{data.content.length ? "Nothing matches these filters." : "No content results entered yet."}{canEdit && !data.content.length ? " Use “+ Add content”." : ""}</Empty>} />
      </Card>

      {open && f && (
        <FormPanel title={open.id ? "Edit content results" : "Add content results"} onClose={() => setOpen(null)} onSubmit={save}
          onDelete={open.id ? remove : undefined} readOnly={!canEdit} busy={busy} error={error}>
          <TextBox label="Title" value={f.title} onChange={set("title")} required />
          <Grid2>
            <Pick label="Platform" value={f.platform} onChange={set("platform")} options={PLATFORMS.map((p) => ({ value: p, label: p }))} />
            <Pick label="Type" value={f.content_type} onChange={set("content_type")} options={CONTENT_TYPES.map((t) => ({ value: t, label: label(t) }))} />
          </Grid2>
          <TextBox label="Publish date" type="date" value={f.published_on} onChange={set("published_on")} />
          <p className="text-xs text-muted">Leave any number blank if you don't have it. Blank is not the same as 0.</p>
          <Grid2>{NUMS.map((n) => <NumBox key={n.key} label={n.label} value={f[n.key]} onChange={set(n.key)} />)}</Grid2>
          {open.id && <p className="text-sm">Leads linked to this: <Badge tone="blue">{leadCount(open.id)}</Badge></p>}
          <Area label="Notes" value={f.notes} onChange={set("notes")} />
        </FormPanel>
      )}
    </div>
  );
}
