// Ads tab: campaigns, what they cost per result, and what was decided afterwards.
"use client";
import { useState } from "react";
import { Area, Badge, BarChart, Card, Col, Empty, FormPanel, Grid2, NumBox, Pick, RecordTable, Segmented, TextBox } from "./parts";
import { SectionProps, orNull, readNumbers, txt } from "./form";
import { CAMPAIGN_STATUSES, Campaign, DECISIONS, PLATFORMS, PLATFORM_COLOR, costs, downloadCsv, fmt, label, money, niceDate, parseNum, ratio, toCsv } from "@/lib/perf";
import { deleteRow, saveRow } from "@/lib/perf-data";
import AdsImport from "./AdsImport";

const MONEY = [{ key: "budget", label: "Budget", decimals: true }, { key: "spend", label: "Spend", decimals: true }];
const NUMS = [
  { key: "reach", label: "Reach" }, { key: "impressions", label: "Impressions" }, { key: "views", label: "Views" },
  { key: "link_clicks", label: "Link clicks" }, { key: "conversations", label: "Messaging conversations" },
  { key: "inquiries", label: "Inquiries" }, { key: "qualified_leads", label: "Qualified leads" },
];
type Form = Record<string, string>;
const blank = (): Form => ({ name: "", platform: "Facebook", start_date: "", end_date: "", status: "planned", decision: "", notes: "", ...Object.fromEntries([...MONEY, ...NUMS].map((n) => [n.key, ""])) });
const fromRow = (c: Campaign): Form => ({
  name: c.name, platform: c.platform, start_date: txt(c.start_date), end_date: txt(c.end_date), status: c.status, decision: txt(c.decision), notes: txt(c.notes),
  ...Object.fromEntries([...MONEY, ...NUMS].map((n) => [n.key, txt(c[n.key as keyof Campaign] as number | null)])),
});
const TONE = { planned: "gray", active: "green", completed: "blue", paused: "amber" } as const;
const DECISION_TONE = { rerun: "green", revise: "amber", test_again: "blue", do_not_rerun: "red" } as const;

export default function AdsSection({ data, canEdit, reload }: SectionProps) {
  // (canEdit decides whether the forms can be saved)
  const [mode, setMode] = useState<"all" | "compare">("all");
  const [status, setStatus] = useState("");
  const [open, setOpen] = useState<{ id: string | null; form: Form } | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const [importing, setImporting] = useState(false);

  const leadCount = (id: string) => data.leads.filter((l) => l.campaign_id === id).length;
  const completed = data.campaigns.filter((c) => c.status === "completed");
  const rows = mode === "compare" ? completed : data.campaigns.filter((c) => !status || c.status === status);
  const cpl = (c: Campaign) => costs(c).perLead;
  const best = completed.map(cpl).filter((n): n is number => n != null);
  const lowest = best.length ? Math.min(...best) : null;

  const cols: Col<Campaign>[] = [
    { key: "name", label: "Campaign", cell: (c) => c.name, sort: (c) => c.name.toLowerCase() },
    { key: "platform", label: "Platform", cell: (c) => <>{c.platform} · <Badge tone={TONE[c.status as keyof typeof TONE]}>{label(c.status)}</Badge></>, sort: (c) => c.platform, mobile: "sub" },
    { key: "spend", label: "Spend", cell: (c) => money(c.spend), sort: (c) => c.spend, right: true, mobile: "show" },
    { key: "reach", label: "Reach", cell: (c) => fmt(c.reach), sort: (c) => c.reach, right: true },
    { key: "inquiries", label: "Inquiries", cell: (c) => fmt(c.inquiries), sort: (c) => c.inquiries, right: true, mobile: "show" },
    { key: "qualified_leads", label: "Qualified leads", cell: (c) => fmt(c.qualified_leads), sort: (c) => c.qualified_leads, right: true, mobile: "show" },
    { key: "cpc", label: "Cost / conversation", cell: (c) => money(costs(c).perConversation), sort: (c) => costs(c).perConversation, right: true },
    { key: "cpl", label: "Cost / lead", cell: (c) => <span className={lowest != null && c.status === "completed" && cpl(c) === lowest ? "font-semibold text-[var(--st-posted)]" : ""}>{money(cpl(c))}</span>, sort: cpl, right: true, mobile: "show" },
    { key: "decision", label: "Decision", cell: (c) => (c.decision ? <Badge tone={DECISION_TONE[c.decision as keyof typeof DECISION_TONE]}>{label(c.decision)}</Badge> : <span className="text-muted">—</span>), sort: (c) => c.decision },
  ];

  const set = (k: string) => (v: string) => setOpen((o) => o && { ...o, form: { ...o.form, [k]: v } });
  const f = open?.form;
  const live = f ? costs({ spend: parseNum(f.spend, { decimals: true }), conversations: parseNum(f.conversations), inquiries: parseNum(f.inquiries), qualified_leads: parseNum(f.qualified_leads) } as Campaign) : null;
  const clean = (n: number | null) => (Number.isNaN(n) ? null : n);

  async function save() {
    if (!open || !f) return;
    if (!f.name.trim()) return setError("Please give the campaign a name.");
    if (f.start_date && f.end_date && f.end_date < f.start_date) return setError("The end date can't be before the start date.");
    const nums = readNumbers(f, [...MONEY, ...NUMS]);
    if (nums.error) return setError(nums.error);
    setBusy(true); setError("");
    const msg = await saveRow("campaigns", open.id, { name: f.name.trim(), platform: f.platform, start_date: orNull(f.start_date), end_date: orNull(f.end_date), status: f.status, decision: orNull(f.decision), ...nums.values, notes: orNull(f.notes) });
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  async function remove() {
    if (!open?.id || !confirm("Delete this campaign? Leads linked to it will stay, but lose the link.")) return;
    setBusy(true);
    const msg = await deleteRow("campaigns", open.id);
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  const exportCsv = () => downloadCsv("ad-campaigns.csv", toCsv(data.campaigns, [
    { label: "Campaign", value: (c) => c.name }, { label: "Platform", value: (c) => c.platform }, { label: "Status", value: (c) => label(c.status) },
    { label: "Start", value: (c) => c.start_date }, { label: "End", value: (c) => c.end_date },
    ...[...MONEY, ...NUMS].map((n) => ({ label: n.label, value: (c: Campaign) => c[n.key as keyof Campaign] as number | null })),
    { label: "Cost per conversation", value: (c) => costs(c).perConversation?.toFixed(2) }, { label: "Cost per lead", value: (c) => costs(c).perLead?.toFixed(2) },
    { label: "Decision", value: (c) => label(c.decision) }, { label: "Notes", value: (c) => c.notes },
  ]));

  return (
    <div className="space-y-4">
      <p className="rounded-xl bg-gold/60 p-3 text-sm">Views and impressions show attention, not results. Judge a campaign by its inquiries, qualified leads and cost per lead, shown next to them below.</p>
      <div className="flex flex-wrap items-center gap-2">
        <Segmented label="View" value={mode} onChange={setMode} className="w-full sm:w-auto" options={[{ value: "all", label: "All campaigns" }, { value: "compare", label: "Compare completed" }]} />
        {mode === "all" && <select className="field min-w-0 flex-1 sm:!w-auto sm:flex-none" aria-label="Status" value={status} onChange={(e) => setStatus(e.target.value)}><option value="">Any status</option>{CAMPAIGN_STATUSES.map((s) => <option key={s} value={s}>{label(s)}</option>)}</select>}
        <span className="mr-auto hidden sm:block" />
        <div className="flex w-full gap-2 sm:w-auto [&>button]:flex-1 [&>button]:whitespace-nowrap [&>.btn-primary]:flex-none sm:[&>button]:flex-none">
          {canEdit && <button className="btn" onClick={() => setImporting(true)}>Import CSV</button>}
          <button className="btn" onClick={exportCsv} disabled={!data.campaigns.length}>Export CSV</button>
          {canEdit && <button className="btn btn-primary" onClick={() => { setError(""); setOpen({ id: null, form: blank() }); }}>+ Add campaign</button>}
        </div>
      </div>

      {mode === "compare" && (
        <Card title="Cost per qualified lead (lower is better)">
          {completed.length < 1 ? <Empty>No completed campaigns yet.</Empty> : (
            <BarChart items={completed.map((c) => ({ label: c.name, value: cpl(c), color: PLATFORM_COLOR[c.platform] }))} format={money} missing="Can't work out" />)}
          {completed.length > 0 && <p className="mt-3 text-xs text-muted">“Can't work out” means spend or qualified leads weren't entered, or there were no leads. It is not a free result.</p>}
        </Card>
      )}

      <Card>
        <RecordTable rows={rows} cols={cols} initialSort={mode === "compare" ? { key: "cpl", dir: "asc" } : undefined}
          onOpen={(c) => { setError(""); setOpen({ id: c.id, form: fromRow(c) }); }}
          empty={<Empty>{mode === "compare" ? "No completed campaigns to compare yet." : data.campaigns.length ? "No campaigns match this filter." : "No campaigns entered yet."}</Empty>} />
      </Card>

      {importing && <AdsImport existing={data.campaigns} onClose={() => setImporting(false)} onDone={reload} />}

      {open && f && (
        <FormPanel title={open.id ? "Edit campaign" : "Add campaign"} onClose={() => setOpen(null)} onSubmit={save}
          onDelete={open.id ? remove : undefined} readOnly={!canEdit} busy={busy} error={error}>
          <TextBox label="Campaign name" value={f.name} onChange={set("name")} required />
          <Grid2>
            <Pick label="Platform" value={f.platform} onChange={set("platform")} options={PLATFORMS.map((p) => ({ value: p, label: p }))} />
            <Pick label="Status" value={f.status} onChange={set("status")} options={CAMPAIGN_STATUSES.map((s) => ({ value: s, label: label(s) }))} />
            <TextBox label="Start date" type="date" value={f.start_date} onChange={set("start_date")} />
            <TextBox label="End date" type="date" value={f.end_date} onChange={set("end_date")} />
          </Grid2>
          <p className="text-xs text-muted">Leave any number blank if you don't have it. Blank is not the same as 0. Amounts are in US dollars.</p>
          <Grid2>{[...MONEY, ...NUMS].map((n) => <NumBox key={n.key} label={n.label} value={f[n.key]} onChange={set(n.key)} hint={MONEY.some((m) => m.key === n.key) ? "e.g. 250 or 250.50" : undefined} />)}</Grid2>
          {live && (
            <div className="rounded-xl border border-line p-3 text-sm">
              <p className="mb-1 text-xs font-medium text-muted">Worked out for you</p>
              <p>Cost per conversation: <b>{money(clean(live.perConversation))}</b></p>
              <p>Cost per inquiry: <b>{money(clean(live.perInquiry))}</b></p>
              <p>Cost per qualified lead: <b>{money(clean(live.perLead))}</b></p>
              <p className="mt-1 text-xs text-muted">Shows “—” until both the spend and the result have been entered.</p>
            </div>)}
          <Pick label="Decision for next time" value={f.decision} onChange={set("decision")} blank="Not decided yet" options={DECISIONS.map((d) => ({ value: d, label: label(d) }))}
            hint="Decide from inquiries, leads and cost, not from views or impressions alone." />
          {open.id && <p className="text-sm">Leads linked to this: <Badge tone="blue">{leadCount(open.id)}</Badge></p>}
          <Area label="Notes" value={f.notes} onChange={set("notes")} />
        </FormPanel>
      )}
    </div>
  );
}
