// Groups tab: Facebook and LinkedIn groups we researched, joined, or must not post in.
"use client";
import { useState } from "react";
import { Area, Badge, Card, Col, Empty, FormPanel, Grid2, NumBox, Pick, RecordTable, TextBox } from "./parts";
import { SectionProps, orNull, readNumbers, txt } from "./form";
import { ACTIVITY, GROUP_PLATFORMS, Group, MEMBERSHIP, PROMO, downloadCsv, fmt, label, niceDate, toCsv } from "@/lib/perf";
import { deleteRow, saveRow } from "@/lib/perf-data";

const NUMS = [
  { key: "member_count", label: "Member count" }, { key: "engagement", label: "Engagement" }, { key: "inquiries_received", label: "Inquiries received" },
];
type Form = Record<string, string>;
const blank = (): Form => ({ name: "", platform: "Facebook", url: "", audience: "", rules: "", promo_allowed: "unknown", membership_status: "researching", activity_status: "unknown", last_post_date: "", notes: "", member_count: "", engagement: "", inquiries_received: "" });
const fromRow = (g: Group): Form => ({
  name: g.name, platform: g.platform, url: txt(g.url), audience: txt(g.audience), rules: txt(g.rules), promo_allowed: g.promo_allowed,
  membership_status: g.membership_status, activity_status: g.activity_status, last_post_date: txt(g.last_post_date), notes: txt(g.notes),
  member_count: txt(g.member_count), engagement: txt(g.engagement), inquiries_received: txt(g.inquiries_received),
});
const TONE = { researching: "gray", requested: "amber", joined: "green", declined: "gray", excluded: "red" } as const;
export const MembershipBadge = ({ status }: { status: string }) => <Badge tone={TONE[status as keyof typeof TONE]}>{label(status)}</Badge>;

export default function GroupsSection({ data, canEdit, reload }: SectionProps) {
  const [platform, setPlatform] = useState("");
  const [status, setStatus] = useState("");
  const [q, setQ] = useState("");
  const [open, setOpen] = useState<{ id: string | null; form: Form } | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  const rows = data.groups.filter((g) => (!platform || g.platform === platform) && (!status || g.membership_status === status) && (!q || g.name.toLowerCase().includes(q.toLowerCase())));
  const excluded = data.groups.filter((g) => g.membership_status === "excluded").length;

  const cols: Col<Group>[] = [
    { key: "name", label: "Group", cell: (g) => g.name, sort: (g) => g.name.toLowerCase() },
    { key: "platform", label: "Platform", cell: (g) => g.platform, sort: (g) => g.platform, mobile: "sub" },
    { key: "membership_status", label: "Status", cell: (g) => <MembershipBadge status={g.membership_status} />, sort: (g) => g.membership_status, mobile: "show" },
    { key: "promo_allowed", label: "Promo allowed", cell: (g) => label(g.promo_allowed), sort: (g) => g.promo_allowed, mobile: "show" },
    { key: "member_count", label: "Members", cell: (g) => fmt(g.member_count), sort: (g) => g.member_count, right: true, mobile: "show" },
    { key: "activity_status", label: "Activity", cell: (g) => label(g.activity_status), sort: (g) => g.activity_status },
    { key: "last_post_date", label: "Last post", cell: (g) => niceDate(g.last_post_date) || "—", sort: (g) => g.last_post_date },
    { key: "inquiries_received", label: "Inquiries", cell: (g) => fmt(g.inquiries_received), sort: (g) => g.inquiries_received, right: true },
  ];

  const set = (k: string) => (v: string) => setOpen((o) => o && { ...o, form: { ...o.form, [k]: v } });
  const f = open?.form;

  async function save() {
    if (!open || !f) return;
    if (!f.name.trim()) return setError("Please give the group a name.");
    const nums = readNumbers(f, NUMS);
    if (nums.error) return setError(nums.error);
    setBusy(true); setError("");
    const msg = await saveRow("groups", open.id, {
      name: f.name.trim(), platform: f.platform, url: orNull(f.url), audience: orNull(f.audience), rules: orNull(f.rules), promo_allowed: f.promo_allowed,
      membership_status: f.membership_status, activity_status: f.activity_status, last_post_date: orNull(f.last_post_date), ...nums.values, notes: orNull(f.notes),
    });
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  async function remove() {
    if (!open?.id || !confirm("Delete this group? Leads linked to it will stay, but lose the link.")) return;
    setBusy(true);
    const msg = await deleteRow("groups", open.id);
    setBusy(false);
    if (msg) return setError(msg);
    await reload(); setOpen(null);
  }
  const exportCsv = () => downloadCsv("groups.csv", toCsv(data.groups, [
    { label: "Group", value: (g) => g.name }, { label: "Platform", value: (g) => g.platform }, { label: "URL", value: (g) => g.url },
    { label: "Audience", value: (g) => g.audience }, { label: "Members", value: (g) => g.member_count }, { label: "Rules", value: (g) => g.rules },
    { label: "Promo allowed", value: (g) => label(g.promo_allowed) }, { label: "Status", value: (g) => label(g.membership_status) },
    { label: "Activity", value: (g) => label(g.activity_status) }, { label: "Last post", value: (g) => g.last_post_date },
    { label: "Engagement", value: (g) => g.engagement }, { label: "Inquiries received", value: (g) => g.inquiries_received }, { label: "Notes", value: (g) => g.notes },
  ]));

  return (
    <div className="space-y-4">
      {excluded > 0 && <p role="status" className="rounded-xl bg-rose-100 p-3 text-sm text-rose-900 dark:bg-rose-400/20 dark:text-rose-100">{excluded} {excluded === 1 ? "group is" : "groups are"} marked <b>Excluded / Do not post</b>. Don't share anything there.</p>}
      <div className="flex flex-wrap items-center gap-2">
        <input className="field !w-48" placeholder="Search groups" aria-label="Search groups" value={q} onChange={(e) => setQ(e.target.value)} />
        <select className="field !w-auto" aria-label="Platform" value={platform} onChange={(e) => setPlatform(e.target.value)}><option value="">All platforms</option>{GROUP_PLATFORMS.map((p) => <option key={p}>{p}</option>)}</select>
        <select className="field !w-auto" aria-label="Status" value={status} onChange={(e) => setStatus(e.target.value)}><option value="">Any status</option>{MEMBERSHIP.map((s) => <option key={s} value={s}>{label(s)}</option>)}</select>
        <span className="mr-auto" />
        <button className="btn" onClick={exportCsv} disabled={!data.groups.length}>Export CSV</button>
        {canEdit && <button className="btn btn-primary" onClick={() => { setError(""); setOpen({ id: null, form: blank() }); }}>+ Add group</button>}
      </div>

      <Card>
        <RecordTable rows={rows} cols={cols} rowClass={(g) => (g.membership_status === "excluded" ? "bg-rose-50 dark:bg-rose-400/10" : "")}
          onOpen={(g) => { setError(""); setOpen({ id: g.id, form: fromRow(g) }); }}
          empty={<Empty>{data.groups.length ? "No groups match these filters." : "No groups tracked yet."}</Empty>} />
      </Card>

      {open && f && (
        <FormPanel title={open.id ? "Edit group" : "Add group"} onClose={() => setOpen(null)} onSubmit={save}
          onDelete={open.id ? remove : undefined} readOnly={!canEdit} busy={busy} error={error}>
          <TextBox label="Group name" value={f.name} onChange={set("name")} required />
          <Grid2>
            <Pick label="Platform" value={f.platform} onChange={set("platform")} options={GROUP_PLATFORMS.map((p) => ({ value: p, label: p }))} />
            <Pick label="Membership" value={f.membership_status} onChange={set("membership_status")} options={MEMBERSHIP.map((s) => ({ value: s, label: label(s) }))} />
          </Grid2>
          {f.membership_status === "excluded" && <p className="rounded-xl bg-rose-100 p-3 text-sm text-rose-900 dark:bg-rose-400/20 dark:text-rose-100">Do not post in this group.</p>}
          <TextBox label="Group link" type="url" value={f.url} onChange={set("url")} placeholder="https://" />
          <TextBox label="Audience" value={f.audience} onChange={set("audience")} />
          <Grid2>
            <Pick label="Promo allowed?" value={f.promo_allowed} onChange={set("promo_allowed")} options={PROMO.map((s) => ({ value: s, label: label(s) }))} />
            <Pick label="Activity" value={f.activity_status} onChange={set("activity_status")} options={ACTIVITY.map((s) => ({ value: s, label: label(s) }))} />
          </Grid2>
          <Area label="Group rules" value={f.rules} onChange={set("rules")} />
          <TextBox label="Last post date" type="date" value={f.last_post_date} onChange={set("last_post_date")} />
          <p className="text-xs text-muted">Leave numbers blank if you don't know them. Blank is not the same as 0.</p>
          <Grid2>{NUMS.map((n) => <NumBox key={n.key} label={n.label} value={f[n.key]} onChange={set(n.key)} />)}</Grid2>
          <Area label="Notes" value={f.notes} onChange={set("notes")} />
        </FormPanel>
      )}
    </div>
  );
}
