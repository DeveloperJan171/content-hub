// Leads tab: a simple list of inquiries and where each came from. Not a full CRM.
"use client";
import { useState } from "react";
import { Area, Badge, BarChart, Card, Col, Empty, FormPanel, Grid2, Pick, RecordTable, TextBox } from "./parts";
import { SectionProps, orNull, txt } from "./form";
import { LEAD_STATUSES, Lead, SOURCE_PLATFORMS, SOURCE_TYPES, downloadCsv, inPeriod, label, niceDate, toCsv, today, PLATFORM_COLOR } from "@/lib/perf";
import { deleteRow, saveRow } from "@/lib/perf-data";

type Form = Record<string, string>;
const blank = (): Form => ({ contact_name: "", received_on: today(), source_type: "platform", source_platform: "", link_id: "", source_detail: "", service: "", details: "", status: "new", follow_up_on: "", notes: "" });
const fromRow = (l: Lead): Form => ({
  contact_name: l.contact_name, received_on: l.received_on, source_type: l.source_type, source_platform: txt(l.source_platform),
  link_id: l.source_type === "ad" ? txt(l.campaign_id) : l.source_type === "group" ? txt(l.group_id) : l.source_type === "post" ? txt(l.content_id) : "",
  source_detail: txt(l.source_detail), service: txt(l.service), details: txt(l.details), status: l.status, follow_up_on: txt(l.follow_up_on), notes: txt(l.notes),
});
const TONE = { new: "blue", contacted: "gray", follow_up: "amber", converted: "green", not_proceeding: "gray" } as const;

export default function LeadsSection({ data, canEdit, reload, period }: SectionProps) {
  const [status, setStatus] = useState("");
  const [source, setSource] = useState("");
  const [scope, setScope] = useState(false);
  const [q, setQ] = useState("");
  const [open, setOpen] = useState<{ id: string | null; form: Form } | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const t = today();

  const sourceName = (l: Lead) => {
    const linked = l.source_type === "ad" ? data.campaigns.find((c) => c.id === l.campaign_id)?.name
      : l.source_type === "group" ? data.groups.find((g) => g.id === l.group_id)?.name
      : l.source_type === "post" ? data.content.find((c) => c.id === l.content_id)?.title : null;
    return [label(l.source_type), linked || l.source_platform, l.source_detail].filter(Boolean).join(" · ");
  };
  const overdue = (l: Lead) => !!l.follow_up_on && l.follow_up_on < t && !["converted", "not_proceeding"].includes(l.status);

  const rows = data.leads.filter((l) =>
    (!status || l.status === status) && (!source || l.source_type === source) && (!scope || inPeriod(l.received_on, period)) &&
    (!q || `${l.contact_name} ${l.service ?? ""}`.toLowerCase().includes(q.toLowerCase())));

  const cols: Col<Lead>[] = [
    { key: "contact_name", label: "Contact", cell: (l) => l.contact_name, sort: (l) => l.contact_name.toLowerCase() },
    { key: "received_on", label: "Received", cell: (l) => niceDate(l.received_on), sort: (l) => l.received_on, mobile: "sub" },
    { key: "source", label: "Source", cell: sourceName, sort: sourceName, mobile: "sub" },
    { key: "service", label: "Service or topic", cell: (l) => l.service || "—", sort: (l) => l.service, mobile: "show" },
    { key: "status", label: "Status", cell: (l) => <Badge tone={TONE[l.status as keyof typeof TONE]}>{label(l.status)}</Badge>, sort: (l) => l.status, mobile: "show" },
    { key: "follow_up_on", label: "Follow up", cell: (l) => <>{niceDate(l.follow_up_on) || "—"} {overdue(l) && <Badge tone="red">Overdue</Badge>}</>, sort: (l) => l.follow_up_on, mobile: "show" },
  ];

  // Where leads come from (all leads in the current filter).
  const counts = SOURCE_TYPES.map((s) => ({ label: label(s), value: rows.filter((l) => l.source_type === s).length as number | null, color: "var(--primary)" }));

  const set = (k: string) => (v: string) => setOpen((o) => o && { ...o, form: { ...o.form, [k]: v, ...(k === "source_type" ? { link_id: "" } : {}) } });
  const f = open?.form;
  const linkOptions = !f ? [] : f.source_type === "ad" ? data.campaigns.map((c) => ({ value: c.id, label: c.name }))
    : f.source_type === "group" ? data.groups.map((g) => ({ value: g.id, label: `${g.name} (${g.platform})` }))
    : f.source_type === "post" ? data.content.map((c) => ({ value: c.id, label: c.title })) : [];

  async function save() {
    if (!open || !f) return;
    if (!f.contact_name.trim()) return setError("Please enter a contact name.");
    if (!f.received_on) return setError("Please enter the date received.");
    setBusy(true); setError("");
    const link = (type: string) => (f.source_type === type ? orNull(f.link_id) : null);
    const msg = await saveRow("leads", open.id, {
      contact_name: f.contact_name.trim(), received_on: f.received_on, source_type: f.source_type, source_platform: orNull(f.source_platform),
      campaign_id: link("ad"), group_id: link("group"), content_id: link("post"), source_detail: orNull(f.source_detail),
      service: orNull(f.service), details: orNull(f.details), status: f.status, follow_up_on: orNull(f.follow_up_on), notes: orNull(f.notes),
    });
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  async function remove() {
    if (!open?.id || !confirm("Delete this lead? This can't be undone.")) return;
    setBusy(true);
    const msg = await deleteRow("leads", open.id);
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  const exportCsv = () => downloadCsv("leads.csv", toCsv(data.leads, [
    { label: "Contact", value: (l) => l.contact_name }, { label: "Received", value: (l) => l.received_on }, { label: "Source", value: sourceName },
    { label: "Service or topic", value: (l) => l.service }, { label: "Details", value: (l) => l.details }, { label: "Status", value: (l) => label(l.status) },
    { label: "Follow-up date", value: (l) => l.follow_up_on }, { label: "Notes", value: (l) => l.notes },
  ]));

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center gap-2">
        <input className="field !w-48" placeholder="Search name or topic" aria-label="Search leads" value={q} onChange={(e) => setQ(e.target.value)} />
        <select className="field !w-auto" aria-label="Status" value={status} onChange={(e) => setStatus(e.target.value)}><option value="">Any status</option>{LEAD_STATUSES.map((s) => <option key={s} value={s}>{label(s)}</option>)}</select>
        <select className="field !w-auto" aria-label="Source" value={source} onChange={(e) => setSource(e.target.value)}><option value="">Any source</option>{SOURCE_TYPES.map((s) => <option key={s} value={s}>{label(s)}</option>)}</select>
        <label className="flex items-center gap-2 text-sm"><input type="checkbox" checked={scope} onChange={(e) => setScope(e.target.checked)} /> Only the selected period</label>
        <span className="mr-auto" />
        <button className="btn" onClick={exportCsv} disabled={!data.leads.length}>Export CSV</button>
        {canEdit && <button className="btn btn-primary" onClick={() => { setError(""); setOpen({ id: null, form: blank() }); }}>+ Add lead</button>}
      </div>

      {rows.length > 0 && <Card title="Where these leads come from"><BarChart items={counts} format={(n) => String(n)} /></Card>}

      <Card>
        <RecordTable rows={rows} cols={cols} initialSort={{ key: "received_on", dir: "desc" }}
          onOpen={(l) => { setError(""); setOpen({ id: l.id, form: fromRow(l) }); }}
          empty={<Empty>{data.leads.length ? "No leads match these filters." : "No leads recorded yet."}</Empty>} />
      </Card>

      {open && f && (
        <FormPanel title={open.id ? "Edit lead" : "Add lead"} onClose={() => setOpen(null)} onSubmit={save}
          onDelete={open.id ? remove : undefined} readOnly={!canEdit} busy={busy} error={error}>
          <TextBox label="Contact name" value={f.contact_name} onChange={set("contact_name")} required />
          <Grid2>
            <TextBox label="Date received" type="date" value={f.received_on} onChange={set("received_on")} required />
            <Pick label="Status" value={f.status} onChange={set("status")} options={LEAD_STATUSES.map((s) => ({ value: s, label: label(s) }))} />
          </Grid2>
          <Pick label="Where did it come from?" value={f.source_type} onChange={set("source_type")} options={SOURCE_TYPES.map((s) => ({ value: s, label: label(s) }))} />
          {linkOptions.length > 0 && <Pick label={f.source_type === "ad" ? "Which campaign?" : f.source_type === "group" ? "Which group?" : "Which post?"} value={f.link_id} onChange={set("link_id")} blank="Not sure" options={linkOptions} />}
          <Pick label="Platform" value={f.source_platform} onChange={set("source_platform")} blank="Not sure" options={SOURCE_PLATFORMS.map((p) => ({ value: p, label: p }))} />
          <TextBox label="More about the source" value={f.source_detail} onChange={set("source_detail")} hint="e.g. a comment on the Dec 12 reel" />
          <TextBox label="Service or topic" value={f.service} onChange={set("service")} />
          <Area label="Details" value={f.details} onChange={set("details")} />
          <TextBox label="Follow-up date" type="date" value={f.follow_up_on} onChange={set("follow_up_on")} />
          <Area label="Notes" value={f.notes} onChange={set("notes")} />
        </FormPanel>
      )}
    </div>
  );
}
